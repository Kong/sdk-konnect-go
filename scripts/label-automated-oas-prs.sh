#!/usr/bin/env bash
set -euo pipefail

REPO="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}"
BLOCKED_MARKER="<!-- automated-oas-label-blocked -->"

# TODO: parameterize these labels later. For now every automated OAS update PR gets both.
LABELS=("minor" "release-in-progress")

# Only these accounts can change an automated OAS update PR. web-flow is the
# committer that GitHub uses for commits created by the Kong app.
is_trusted() {
  case "$1" in
    "app/kong"|"kong[bot]"|"kong-k8s-team[bot]"|"github-actions[bot]"|"web-flow")
      return 0
      ;;
  esac
  return 1
}

pr_numbers="$(gh api --paginate "repos/${REPO}/pulls?state=open&per_page=100" \
  --jq '.[] | select(.user.login == "app/kong" and .base.ref == "main" and .title == "feat(sdk): automated oas update") | .number')"

while IFS= read -r pr; do
  [[ -z "${pr}" ]] && continue

  labels="$(gh api "repos/${REPO}/pulls/${pr}" --jq '[.labels[].name] | join(" ")')"
  missing_label=false
  for label in "${LABELS[@]}"; do
    if [[ " ${labels} " != *" ${label} "* ]]; then
      missing_label=true
    fi
  done
  [[ "${missing_label}" == "false" ]] && continue

  offenders=()

  while IFS=$'\t' read -r event actor label; do
    [[ -z "${event}" ]] && continue
    if is_trusted "${actor}"; then
      continue
    fi
    case "${event}" in
      edited)
        offenders+=("edited the pull request (@${actor})")
        ;;
      labeled)
        offenders+=("added label \`${label}\` (@${actor})")
        ;;
      unlabeled)
        offenders+=("removed label \`${label}\` (@${actor})")
        ;;
      head_ref_force_pushed)
        offenders+=("force-pushed the branch (@${actor})")
        ;;
    esac
  done <<< "$(gh api --paginate "repos/${REPO}/issues/${pr}/timeline?per_page=100" \
    --jq '.[] | select(.event == "edited" or .event == "labeled" or .event == "unlabeled" or .event == "head_ref_force_pushed") | [.event, (.actor.login // "unknown"), (.label.name // "")] | @tsv')"

  while IFS=$'\t' read -r sha author committer; do
    [[ -z "${sha}" ]] && continue
    if ! is_trusted "${author}" || ! is_trusted "${committer}"; then
      offenders+=("pushed commit ${sha:0:7} (author @${author}, committer @${committer})")
    fi
  done <<< "$(gh api --paginate "repos/${REPO}/pulls/${pr}/commits?per_page=100" \
    --jq '.[] | [.sha, (.author.login // "unknown"), (.committer.login // "unknown")] | @tsv')"

  if (( ${#offenders[@]} > 0 )); then
    existing_comment="$(gh api --paginate "repos/${REPO}/issues/${pr}/comments?per_page=100" \
      --jq '.[] | select(.body | contains("<!-- automated-oas-label-blocked -->")) | .id')"
    if [[ -z "${existing_comment}" ]]; then
      body="${BLOCKED_MARKER}
The automated labeling workflow wanted to add the release labels to this pull request, but it has been edited, pushed to, or labeled by someone other than the Kong app or GitHub Actions bots. It did not add labels.

Detected activity:
$(printf -- '- %s\n' "${offenders[@]}")"
      gh api -X POST "repos/${REPO}/issues/${pr}/comments" -f body="${body}" >/dev/null
    fi
    echo "Skipped PR #${pr}: found activity from an untrusted account."
    continue
  fi

  label_fields=()
  for label in "${LABELS[@]}"; do
    label_fields+=(-f "labels[]=${label}")
  done
  gh api -X POST "repos/${REPO}/issues/${pr}/labels" "${label_fields[@]}" >/dev/null
  echo "Added labels ${LABELS[*]} to PR #${pr}."
done <<< "${pr_numbers}"
