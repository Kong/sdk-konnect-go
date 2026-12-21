#!/usr/bin/env bash
set -euo pipefail

# Gate for SDK pull requests. It runs on every PR so that it can be a
# required check, and it blocks PRs that would leave the generated SDK
# out of sync with the OAS.

REPO="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}"

fail() {
  echo "::error::$1"
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
    {
      echo "## SDK PR gate failed"
      echo
      echo "$1"
    } >>"${GITHUB_STEP_SUMMARY}"
  fi
  exit 1
}

pr_number="${PR_NUMBER:-}"
if [ -z "${pr_number}" ]; then
  echo "No pull request found for this run."
  exit 0
fi

changed_files=$(gh api --paginate "repos/${REPO}/pulls/${pr_number}/files?per_page=100" --jq '.[].filename')

generation_inputs_changed=false
generated_files_changed=false
while IFS= read -r file; do
  [ -z "${file}" ] && continue
  case "${file}" in
    openapi.yaml|.speakeasy/gen.yaml)
      generation_inputs_changed=true
      ;;
    models/*|docs/*|test/mocks/*)
      generated_files_changed=true
      ;;
    */*)
      ;;
    *.go)
      generated_files_changed=true
      ;;
  esac
done <<<"${changed_files}"

if [ "${generation_inputs_changed}" = "true" ] && [ "${generated_files_changed}" != "true" ]; then
  fail "This PR changes SDK generation inputs but not the generated SDK. Run SDK generation so the generated SDK matches the OAS."
fi

echo "SDK PR gate passed."
