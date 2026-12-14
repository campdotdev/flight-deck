#!/usr/bin/env bash
# Tests for bin/flight-github. Each test runs the script against a local bare
# repo, with a stub `gh` first on PATH that records its arguments.
#
#   bash test/flight-github.sh

set -u

ROOT=$(cd "$(dirname "$0")/.." && pwd)
SCRIPT="$ROOT/bin/flight-github"
FAILED=0
PASSED=0

setup() {
	TMP=$(mktemp -d)
	git init -q --bare -b main "$TMP/origin.git"
	git clone -q "$TMP/origin.git" "$TMP/work" 2>/dev/null
	cd "$TMP/work" || exit 1
	git config user.email test@example.com
	git config user.name Test
	git commit -q --allow-empty -m base
	git push -q origin main

	mkdir "$TMP/stub"
	cat >"$TMP/stub/gh" <<-'STUB'
		#!/usr/bin/env bash
		printf '%s\n' "$*" >>"$GH_LOG"
		if [ "$1 $2" = "pr create" ]; then
			echo "https://github.com/example/repo/pull/7"
		fi
		# pr list prints the lines in $GH_PRS/<head branch, / as _>, the way
		# flight-github's --jq shapes them.
		if [ "$1 $2" = "pr list" ]; then
			while [ $# -gt 0 ]; do
				[ "$1" = --head ] && head=$2
				shift
			done
			file="$GH_PRS/$(printf '%s' "$head" | tr / _)"
			[ ! -f "$file" ] || cat "$file"
		fi
		# pr view prints the pull request's node id, and a graphql query for a
		# node prints the id of the pull request that the review thread is on.
		if [ "$1 $2" = "pr view" ]; then
			echo "$GH_PR_ID"
		fi
		if [ "$1 $2" = "api graphql" ]; then
			case "$*" in
				*"node(id:"*) echo "$GH_THREAD_PR" ;;
				*mutation*) echo "https://github.com/example/repo/pull/7#discussion_r1" ;;
			esac
		fi
	STUB
	chmod +x "$TMP/stub/gh"
	export GH_LOG="$TMP/gh.log"
	: >"$GH_LOG"
	export GH_PRS="$TMP/prs"
	mkdir "$GH_PRS"
	export GH_PR_ID=PR_issue
	export GH_THREAD_PR=PR_issue
	export PATH="$TMP/stub:$PATH"
}

teardown() {
	cd "$ROOT" || exit 1
	rm -rf "$TMP"
}

# run <args...>: runs the script, keeping its output in $OUT and status in $STATUS.
run() {
	OUT=$("$SCRIPT" "$@" 2>&1)
	STATUS=$?
}

# refused: the run failed and said why, rather than failing for another reason.
refused() {
	[ "$STATUS" -ne 0 ] || return 1
	case "$OUT" in *"flight-github: refused:"*) return 0 ;; esac
	return 1
}

fail() {
	echo "  $1"
	echo "  output: $OUT"
	return 1
}

remote_sha() {
	git --git-dir="$TMP/origin.git" rev-parse --verify --quiet "refs/heads/$1"
}

on_issue_branch_with_a_commit() {
	git switch -q -c "flight-deck/$1"
	echo fix >fix.txt
	git add fix.txt
	git commit -q -m fix
}

test_push_sends_the_issue_branch_to_origin() {
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	[ "$(remote_sha flight-deck/SHA-12)" = "$(git rev-parse HEAD)" ] || fail "origin lacks the branch" || return 1
}

test_push_refuses_on_the_default_branch() {
	echo change >change.txt
	git add change.txt
	git commit -q -m change
	before=$(remote_sha main)
	run push SHA-12
	refused || fail "push on main succeeded" || return 1
	[ "$(remote_sha main)" = "$before" ] || fail "main moved on origin" || return 1
	[ -z "$(remote_sha flight-deck/SHA-12)" ] || fail "pushed a branch from main" || return 1
}

test_push_refuses_when_the_issue_branch_is_the_default_branch() {
	git --git-dir="$TMP/origin.git" branch flight-deck/SHA-12 main
	git --git-dir="$TMP/origin.git" symbolic-ref HEAD refs/heads/flight-deck/SHA-12
	on_issue_branch_with_a_commit SHA-12
	before=$(remote_sha flight-deck/SHA-12)
	run push SHA-12
	refused || fail "pushed to the default branch" || return 1
	[ "$(remote_sha flight-deck/SHA-12)" = "$before" ] || fail "default branch moved" || return 1
}

test_push_refuses_when_origins_default_branch_is_unreadable() {
	git --git-dir="$TMP/origin.git" symbolic-ref HEAD refs/heads/missing
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	refused || fail "pushed without knowing the default branch" || return 1
	[ -z "$(remote_sha flight-deck/SHA-12)" ] || fail "origin has the branch" || return 1
}

test_push_refuses_another_issues_branch() {
	on_issue_branch_with_a_commit SHA-12
	run push SHA-13
	refused || fail "pushed while on another issue's branch" || return 1
	[ -z "$(remote_sha flight-deck/SHA-13)" ] || fail "origin has SHA-13" || return 1
	[ -z "$(remote_sha flight-deck/SHA-12)" ] || fail "origin has SHA-12" || return 1
}

test_push_never_rewrites_a_pushed_commit() {
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	pushed=$(remote_sha flight-deck/SHA-12)
	[ -n "$pushed" ] || fail "the first push failed" || return 1
	git commit -q --amend -m rewritten
	run push SHA-12
	[ "$STATUS" -ne 0 ] || fail "a rewritten branch was pushed" || return 1
	[ "$(remote_sha flight-deck/SHA-12)" = "$pushed" ] || fail "origin's commit was replaced" || return 1
}

test_push_adds_commits_to_a_pushed_branch() {
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	[ -n "$(remote_sha flight-deck/SHA-12)" ] || fail "the first push failed" || return 1
	echo answer >answer.txt
	git add answer.txt
	git commit -q -m answer
	run push SHA-12
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	[ "$(remote_sha flight-deck/SHA-12)" = "$(git rev-parse HEAD)" ] || fail "origin lacks the new commit" || return 1
}

test_push_sends_no_tags_under_follow_tags() {
	on_issue_branch_with_a_commit SHA-12
	git tag -a v9 -m unreleased
	git config push.followTags true
	run push SHA-12
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	[ -z "$(git --git-dir="$TMP/origin.git" tag)" ] || fail "origin got tags: $(git --git-dir="$TMP/origin.git" tag)" || return 1
}

test_push_refuses_a_push_url_unlike_the_fetch_url() {
	git init -q --bare -b flight-deck/SHA-12 "$TMP/other.git"
	git config remote.origin.pushurl "$TMP/other.git"
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	refused || fail "pushed to a repository read_base never checked" || return 1
	[ -z "$(git --git-dir="$TMP/other.git" rev-parse --verify --quiet refs/heads/flight-deck/SHA-12)" ] || fail "the push URL got the branch" || return 1
}

test_push_refuses_a_malformed_identifier() {
	git switch -q -c "flight-deck/main"
	run push main
	refused || fail "accepted 'main' as an issue" || return 1
}

test_open_makes_a_draft_pull_request_into_the_default_branch() {
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	echo "The body." >"$TMP/body.md"
	run open SHA-12 --title "Fix the thing" --body-file "$TMP/body.md"
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	case "$OUT" in *"/pull/7"*) ;; *) fail "no pull request URL printed" || return 1 ;; esac
	expected="pr create --repo $TMP/origin.git --draft --base main --head flight-deck/SHA-12 --title Fix the thing --body-file $TMP/body.md"
	[ "$(cat "$GH_LOG")" = "$expected" ] || fail "gh got: $(cat "$GH_LOG")" || return 1
}

test_open_refuses_a_branch_origin_lacks() {
	on_issue_branch_with_a_commit SHA-12
	echo "The body." >"$TMP/body.md"
	run open SHA-12 --title "Fix the thing" --body-file "$TMP/body.md"
	refused || fail "opened a pull request for an unpushed branch" || return 1
	[ ! -s "$GH_LOG" ] || fail "gh was called: $(cat "$GH_LOG")" || return 1
}

test_open_needs_a_title_and_a_body() {
	on_issue_branch_with_a_commit SHA-12
	run push SHA-12
	run open SHA-12 --title "Fix the thing"
	refused || fail "opened without a body" || return 1
	[ ! -s "$GH_LOG" ] || fail "gh was called: $(cat "$GH_LOG")" || return 1
}

test_ready_marks_the_issue_branchs_pull_request_ready() {
	run ready SHA-12
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	[ "$(cat "$GH_LOG")" = "pr ready --repo $TMP/origin.git flight-deck/SHA-12" ] || fail "gh got: $(cat "$GH_LOG")" || return 1
}

test_draft_returns_the_issue_branchs_pull_request_to_draft() {
	run draft SHA-12
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	[ "$(cat "$GH_LOG")" = "pr ready --undo --repo $TMP/origin.git flight-deck/SHA-12" ] || fail "gh got: $(cat "$GH_LOG")" || return 1
}

# mutated: the log holds a graphql mutation, which is a write to GitHub.
mutated() {
	grep -q mutation "$GH_LOG"
}

test_reply_posts_in_a_thread_on_the_issues_pull_request() {
	printf 'Fixed in abc1234: the guard now covers both cases.\n' >"$TMP/reply.md"
	run reply SHA-12 --thread PRRT_abc --body-file "$TMP/reply.md"
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	grep -q addPullRequestReviewThreadReply "$GH_LOG" || fail "no reply mutation: $(cat "$GH_LOG")" || return 1
	grep -q "thread=PRRT_abc" "$GH_LOG" || fail "replied in another thread: $(cat "$GH_LOG")" || return 1
	grep -q "body=Fixed in abc1234: the guard now covers both cases." "$GH_LOG" || fail "the body didn't come from the file: $(cat "$GH_LOG")" || return 1
}

test_reply_refuses_a_thread_on_another_pull_request() {
	export GH_THREAD_PR=PR_other
	echo "Not applying this." >"$TMP/reply.md"
	run reply SHA-12 --thread PRRT_abc --body-file "$TMP/reply.md"
	refused || fail "replied on another pull request" || return 1
	! mutated || fail "gh got a mutation: $(cat "$GH_LOG")" || return 1
}

test_reply_needs_a_thread_and_a_body() {
	echo "Not applying this." >"$TMP/reply.md"
	run reply SHA-12 --body-file "$TMP/reply.md"
	refused || fail "replied without a thread" || return 1
	run reply SHA-12 --thread PRRT_abc
	refused || fail "replied without a body" || return 1
	run reply SHA-12 --thread 'PRRT_abc) { x }' --body-file "$TMP/reply.md"
	refused || fail "accepted a malformed thread id" || return 1
	[ ! -s "$GH_LOG" ] || fail "gh was called: $(cat "$GH_LOG")" || return 1
}

test_resolve_resolves_a_thread_on_the_issues_pull_request() {
	run resolve SHA-12 --thread PRRT_abc
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	grep -q resolveReviewThread "$GH_LOG" || fail "no resolve mutation: $(cat "$GH_LOG")" || return 1
	grep -q "thread=PRRT_abc" "$GH_LOG" || fail "resolved another thread: $(cat "$GH_LOG")" || return 1
}

test_resolve_refuses_a_thread_on_another_pull_request() {
	export GH_THREAD_PR=PR_other
	run resolve SHA-12 --thread PRRT_abc
	refused || fail "resolved a thread on another pull request" || return 1
	! mutated || fail "gh got a mutation: $(cat "$GH_LOG")" || return 1
}

test_an_unknown_action_is_refused() {
	run merge SHA-12
	refused || fail "accepted 'merge'" || return 1
	[ ! -s "$GH_LOG" ] || fail "gh was called: $(cat "$GH_LOG")" || return 1
}

# worktree_with_a_commit <issue>: adds the issue's worktree where build puts it,
# on a new branch with one commit.
worktree_with_a_commit() {
	WT="$TMP/work/.worktrees/flight-deck-$1"
	git worktree add -q -b "flight-deck/$1" "$WT" main
	echo fix >"$WT/fix.txt"
	git -C "$WT" add fix.txt
	git -C "$WT" commit -q -m fix
}

# pull_request <issue> <number> <state> [head]: gh lists this pull request for
# the issue's branch, newest first. A merged one keeps its head on origin at
# refs/pull/<number>/head, as GitHub does.
pull_request() {
	local file="$GH_PRS/flight-deck_$1" head=${4-}
	printf '%s\t%s\t%s\n' "$2" "$3" "$head" | cat - "$file" 2>/dev/null >"$file.new"
	mv "$file.new" "$file"
	[ -z "$head" ] || git push -q origin "$head:refs/pull/$2/head"
}

# removed: the worktree and its branch are gone.
removed() {
	[ ! -e "$WT" ] || return 1
	! git rev-parse --verify --quiet "refs/heads/$1" >/dev/null
}

# kept: the worktree and its branch are still there.
kept() {
	[ -f "$WT/fix.txt" ] || return 1
	git rev-parse --verify --quiet "refs/heads/$1" >/dev/null
}

test_clean_removes_the_worktree_and_branch_of_a_merged_pull_request() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	removed flight-deck/SHA-12 || fail "the worktree or branch is left" || return 1
	case "$OUT" in *"removed "*"flight-deck-SHA-12 and flight-deck/SHA-12: pull request #7 merged"*) ;; *) fail "no removal reported" || return 1 ;; esac
	[ "$(cat "$GH_LOG")" = "pr list --repo $TMP/origin.git --head flight-deck/SHA-12 --state all --limit 100 --json number,state,headRefOid --jq .[] | [.number, .state, .headRefOid] | @tsv" ] || fail "gh got: $(cat "$GH_LOG")" || return 1
}

test_clean_removes_a_branch_whose_commits_merged_as_rebased_copies() {
	worktree_with_a_commit SHA-12
	git push -q origin flight-deck/SHA-12
	# Another clone moves main, then rebases the branch onto it. This checkout
	# never sees the rebased commit until clean fetches it.
	git clone -q "$TMP/origin.git" "$TMP/other" 2>/dev/null
	(
		cd "$TMP/other" || exit 1
		git config user.email test@example.com
		git config user.name Test
		echo other >other.txt
		git add other.txt
		git commit -q -m other
		git push -q origin main
		git switch -q --detach main
		git cherry-pick origin/flight-deck/SHA-12 >/dev/null
		git push -q origin HEAD:refs/pull/8/head
		git push -q origin --delete flight-deck/SHA-12
	)
	rebased=$(git --git-dir="$TMP/origin.git" rev-parse refs/pull/8/head)
	! git cat-file -e "$rebased" 2>/dev/null || fail "this checkout already has the rebased commit" || return 1
	printf '8\tMERGED\t%s\n' "$rebased" >"$GH_PRS/flight-deck_SHA-12"
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	removed flight-deck/SHA-12 || fail "the worktree or branch is left" || return 1
}

test_clean_preserves_unpublished_merge_changes() {
	worktree_with_a_commit SHA-12
	local tip tree merge
	tip=$(git rev-parse flight-deck/SHA-12)
	pull_request SHA-12 7 MERGED "$tip"
	# Both parents are in the PR, but the merge records an extra file.
	echo unpublished >"$WT/unpublished.txt"
	git -C "$WT" add unpublished.txt
	tree=$(git -C "$WT" write-tree)
	merge=$(printf 'local merge\n' | git commit-tree "$tree" -p "$tip" -p "$tip^")
	git -C "$WT" reset -q --hard "$merge"
	[ -z "$(git cherry "$tip" flight-deck/SHA-12)" ] || fail "fixture has non-merge changes" || return 1
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "the worktree or branch is gone" || return 1
	[ -f "$WT/unpublished.txt" ] || fail "the unpublished file is gone" || return 1
}

# Exercise ignored children on issue branches, unrelated branches, and detached HEAD.
check_nested_worktree() {
	local mode=$1 child
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	printf '.worktrees/\n' >>"$TMP/work/.git/info/exclude"
	child="$WT/.worktrees/child"
	case "$mode" in
		detached) git worktree add -q --detach "$child" main ;;
		*) git worktree add -q -b "$mode" "$child" main ;;
	esac
	echo draft >"$child/draft.txt"
	[ -z "$(git -C "$WT" status --porcelain)" ] || fail "parent is dirty" || return 1
	if [ "$mode" = detached ]; then cd "$child" || return 1; fi
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "parent was removed" || return 1
	[ "$(cat "$child/draft.txt")" = draft ] || fail "child's draft was lost" || return 1
	case "$OUT" in *"contains another worktree"*) ;; *) fail "no reason reported" || return 1 ;; esac
}

test_clean_preserves_nested_issue_worktrees() {
	check_nested_worktree flight-deck/SHA-13
}

test_clean_preserves_nested_unrelated_worktrees() {
	check_nested_worktree feature
}

test_clean_preserves_the_parent_of_the_current_detached_worktree() {
	check_nested_worktree detached
}

test_clean_preserves_worktrees_when_a_path_is_quoted() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	printf '.worktrees/\n' >>"$TMP/work/.git/info/exclude"
	git worktree add -q --detach "$WT/.worktrees/child with \"quotes\"" main
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "parent was removed" || return 1
}

test_clean_preserves_a_newer_closed_pull_request() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	pull_request SHA-12 9 CLOSED
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "newer closed PR's worktree was removed" || return 1
}

test_clean_leaves_a_worktree_with_uncommitted_changes() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	echo draft >"$WT/draft.txt"
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "the worktree or branch is gone" || return 1
	[ -f "$WT/draft.txt" ] || fail "the uncommitted file is gone" || return 1
	case "$OUT" in *"left "*"flight-deck-SHA-12: it has uncommitted changes"*) ;; *) fail "the reason isn't given" || return 1 ;; esac
}

test_clean_leaves_a_branch_with_commits_the_merged_head_lacks() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	git -C "$WT" commit -q --allow-empty -m later
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "the worktree or branch is gone" || return 1
	case "$OUT" in *"left "*"flight-deck-SHA-12: merged pull request #7 lacks 1 of its commits"*) ;; *) fail "the reason isn't given" || return 1 ;; esac
}

test_clean_leaves_the_worktree_of_an_open_pull_request() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 MERGED "$(git rev-parse flight-deck/SHA-12)"
	pull_request SHA-12 9 OPEN
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "the worktree or branch is gone" || return 1
	[ -z "$OUT" ] || fail "reported an open pull request" || return 1
}

test_clean_leaves_a_worktree_with_no_pull_request() {
	worktree_with_a_commit SHA-12
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "the worktree or branch is gone" || return 1
	[ -z "$OUT" ] || fail "reported a branch with no pull request" || return 1
}

test_clean_leaves_a_pull_request_closed_without_merging() {
	worktree_with_a_commit SHA-12
	pull_request SHA-12 7 CLOSED
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	kept flight-deck/SHA-12 || fail "the worktree or branch is gone" || return 1
	[ -z "$OUT" ] || fail "reported a closed pull request" || return 1
}

test_clean_skips_worktrees_on_other_branches() {
	git worktree add -q -b feature "$TMP/work/.worktrees/feature" main
	run clean
	[ "$STATUS" -eq 0 ] || fail "exit $STATUS" || return 1
	[ -d "$TMP/work/.worktrees/feature" ] || fail "removed a worktree on another branch" || return 1
	[ ! -s "$GH_LOG" ] || fail "gh was called: $(cat "$GH_LOG")" || return 1
}

for test in $(declare -F | awk '{print $3}' | grep '^test_'); do
	if [ $# -gt 0 ] && [ "$test" != "$1" ]; then continue; fi
	setup
	if "$test"; then
		PASSED=$((PASSED + 1))
		echo "ok   $test"
	else
		FAILED=$((FAILED + 1))
		echo "FAIL $test"
	fi
	teardown
done

echo "$PASSED passed, $FAILED failed"
[ "$FAILED" -eq 0 ]
