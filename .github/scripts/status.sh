#!/usr/bin/env bash
# Sets an issue's status: status.sh ISSUE in-development|blocked|on-dev|done
#
# The label is the real status. If a project board is configured (PROJECT_TOKEN
# and PROJECT_NUMBER), the issue's card follows it; a board problem only warns.
# Needs GH_TOKEN and GH_REPO. See docs/automation.md.
set -euo pipefail

issue=$1
status=$2
case "$status" in
  in-development) column="In development" ;;
  blocked) column="Blocked" ;;
  on-dev) column="On dev" ;;
  done) column="Done" ;;
  *) echo "Unknown status: $status" >&2; exit 1 ;;
esac

current=$(gh issue view "$issue" --json labels --jq '.labels[].name')
for label in in-development blocked on-dev; do
  if [ "$label" = "$status" ]; then
    grep -qxF "$label" <<< "$current" || gh issue edit "$issue" --add-label "$label"
  elif grep -qxF "$label" <<< "$current"; then
    gh issue edit "$issue" --remove-label "$label"
  fi
done

move_card() {
  local owner=${GH_REPO%%/*} url project option item
  url=$(gh issue view "$issue" --json url --jq .url) || return 1
  export GH_TOKEN=$PROJECT_TOKEN
  project=$(gh api graphql -f owner="$owner" -F number="$PROJECT_NUMBER" -f query='
    query($owner: String!, $number: Int!) {
      user(login: $owner) { projectV2(number: $number) {
        id
        field(name: "Status") { ... on ProjectV2SingleSelectField { id options { id name } } }
      } }
    }' --jq .data.user.projectV2) || return 1
  option=$(jq -er --arg c "$column" '.field.options[] | select(.name == $c) | .id' <<< "$project") ||
    { echo "The board has no \"$column\" status"; return 1; }
  # Adding an issue that is already on the board returns its existing card.
  item=$(gh project item-add "$PROJECT_NUMBER" --owner "$owner" --url "$url" --format json --jq .id) || return 1
  gh project item-edit --id "$item" --project-id "$(jq -r .id <<< "$project")" \
    --field-id "$(jq -r .field.id <<< "$project")" --single-select-option-id "$option"
}

if [ -n "${PROJECT_TOKEN:-}" ] && [ -n "${PROJECT_NUMBER:-}" ]; then
  move_card || echo "::warning::Could not move the board card for issue $issue to \"$column\"."
fi
