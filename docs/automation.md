# Issue to production

| Step | Who |
|---|---|
| Open an issue | Anyone |
| Review it and add the `in-development` label | Owner |
| Plan, develop, run the checks, open a PR into `dev`, merge it, deploy to dev | Automated |
| If the issue becomes `blocked`: reply on it, then add `in-development` again | Owner |
| Keep a "Release dev to production" PR open from `dev` to `main` | Automated |
| Approve and merge the release PR (use a merge commit) | Owner |
| Approve the waiting live deploy in GitHub Actions | Owner |
| Close the released issues | Automated |

The workflows are `.github/workflows/issue-to-dev.yml` and `ci-cd.yml`.

## Labels

- `in-development`: added by the owner to approve an issue and start work.
- `blocked`: Claude needs an answer, a review or a retry. The comment on the issue says which.
- `on-dev`: merged to `dev`. A comment follows when the deploy finishes. For more changes, comment and add `in-development` again.

Setting one of these removes the others.

## Project board (optional)

The labels are the status; the card on the board follows them. Dragging a card does not start anything, because GitHub Actions can't be triggered by a personal project board. To connect a board:

1. Give its Status field these options: `Todo`, `In development`, `Blocked`, `On dev`, `Done`.
2. Set the repository variable `PROJECT_NUMBER` to the number in the board's URL.
3. Add the secret `PROJECT_TOKEN`: a classic personal access token with only the `project` scope. Fine-grained tokens can't reach personal boards.
4. In the board's own workflow settings, turn on "Auto-add to project" so that new issues appear in `Todo`.

Without this, everything else still works.

## Limits

- Only the owner's label starts work. Claude gets the issue text as it was at that moment, and only the owner's comments.
- Claude asks first about unclear requests, missing personal content, anything with a cost, and security or privacy.
- PRs that change dependencies, Firebase settings or agent instructions are left for the owner to merge.
- Changes under `.github/` are refused. Make those by hand.

## Repository settings this relies on

- Default branch `dev`. GitHub only runs issue workflows from the default branch.
- Secret `CLAUDE_CODE_OAUTH_TOKEN`, created with `claude setup-token`. It uses the owner's Claude plan and must be renewed when it expires.
- Rulesets: `dev` requires a PR and the "Analyze and test" check; `main` also requires the owner's approval. Neither allows direct or force pushes.
- Environment `production`: owner approval, `main` only. Environment `dev`: `dev` only.
- Actions may create pull requests (Settings > Actions > General).
