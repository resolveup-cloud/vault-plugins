---
name: babysit
description: Use when asked to babysit, monitor, or keep checking a pull request, reviews, CI, or comments until issues are resolved.
user-invocable: true
---
<!-- Managed by vault-go -->

# Babysit a pull request

Stay with the PR until checks, reviews and comments are actually clean. Vault Go has no background PR daemon; this session runs the loop.

## Workflow

1. Identify the PR number, branch and base.
2. Confirm it is not draft. Inspect mergeability, checks, review decision, comments and review threads.
3. Watch pending checks until they finish. Poll every 30–60 seconds unless the user asks for another cadence.
4. Read new comments and unresolved review threads. Verify bot summaries against the code.
5. Fix real issues only when the current user request asks for edits. Run relevant tests, push, and return to step 2.
6. Resolve stale threads only after the code or generated artifact addresses the comment.
7. Stop only when checks pass or are intentionally skipped, the review decision is acceptable, and no actionable comments remain.

## GitHub CLI

```bash
gh pr view <number> --json number,state,isDraft,mergeable,mergeStateStatus,reviewDecision,headRefOid,statusCheckRollup,url
```

Paginate GraphQL `reviewThreads` and keep unresolved threads (`isResolved==false`). Include `pageInfo` and continue while `hasNextPage` is true.

```bash
gh api graphql -f query='query($owner:String!,$repo:String!,$number:Int!,$cursor:String){repository(owner:$owner,name:$repo){pullRequest(number:$number){reviewThreads(first:100,after:$cursor){pageInfo{hasNextPage endCursor}nodes{id,isResolved,isOutdated,path,line,comments(last:1){nodes{author{login},body,createdAt,url}}}}}}}' -f owner="$owner" -f repo="$repo" -F number=<number>
```

Report concrete evidence: latest SHA, check names, unresolved thread count, tests run, and any dirty local files left untouched.
