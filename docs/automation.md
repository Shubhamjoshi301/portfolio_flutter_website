# Issue to production

| Step | Who |
|---|---|
| Create an issue, review it, add the `start-dev` label | Owner |
| Plan, develop, run the checks, open a PR into `dev`, merge it, deploy to dev | Automated |
| Answer questions when the issue is labelled `needs-input` | Owner |
| Keep a "Release dev to production" PR open from `dev` to `main` | Automated |
| Approve and merge the release PR (use a merge commit) | Owner |
| Approve the waiting live deploy in GitHub Actions | Owner |

The workflows are `.github/workflows/issue-to-dev.yml` and `ci-cd.yml`.

## Labels

- `start-dev`: set by the owner to approve an issue. A GitHub Projects status can't start a workflow, so a label is used.
- `in-progress`: Claude is working on it.
- `needs-input`: waiting for the owner. Any reply from the owner on the issue continues the work.
- `on-dev`: deployed to the dev site. The issue is closed; reopen it and add `start-dev` again if it needs more work.

## Limits

- Only issues opened by the repository owner run, and only the owner's labels and comments count.
- Claude asks first about unclear requests, missing personal content, anything with a cost, and security or privacy.
- PRs that change dependencies, Firebase settings or agent instructions are left for the owner to merge.
- Changes under `.github/` are refused. Make those by hand.

## Repository settings this relies on

- Default branch `dev`. GitHub only runs issue workflows from the default branch.
- Secret `CLAUDE_CODE_OAUTH_TOKEN`, created with `claude setup-token`. It uses the owner's Claude plan and must be renewed when it expires.
- Rulesets: `dev` requires a PR and the "Analyze and test" check; `main` also requires the owner's approval. Neither allows direct or force pushes.
- Environment `production`: owner approval, `main` only. Environment `dev`: `dev` only.
- Actions may create pull requests (Settings > Actions > General).
