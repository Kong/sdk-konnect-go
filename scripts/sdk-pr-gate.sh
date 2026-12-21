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
if [ -z "${pr_number}" ] && [ -n "${WORKFLOW_RUN_HEAD_SHA:-}" ]; then
  pr_number=$(gh api "repos/${REPO}/commits/${WORKFLOW_RUN_HEAD_SHA}/pulls" --jq '.[0].number // empty')
fi
if [ -z "${pr_number}" ]; then
  echo "No pull request found for this run."
  exit 0
fi

pr=$(gh api "repos/${REPO}/pulls/${pr_number}")
head_sha=$(jq -r '.head.sha' <<<"${pr}")

changed_files=$(gh api --paginate "repos/${REPO}/pulls/${pr_number}/files?per_page=100" --jq '.[].filename')

openapi_changed=false
generation_inputs_changed=false
only_openapi_and_speakeasy=true
while IFS= read -r file; do
  [ -z "${file}" ] && continue
  case "${file}" in
    openapi.yaml)
      openapi_changed=true
      generation_inputs_changed=true
      ;;
    .speakeasy/gen.yaml)
      generation_inputs_changed=true
      ;;
    .speakeasy/*)
      ;;
    *)
      only_openapi_and_speakeasy=false
      ;;
  esac
done <<<"${changed_files}"

if [ "${openapi_changed}" = "true" ] && [ "${only_openapi_and_speakeasy}" = "true" ]; then
  if ! grep -q -v -e '^openapi\.yaml$' <<<"${changed_files}"; then
    fail "This PR only changes openapi.yaml. Run SDK generation so the generated SDK matches the OAS."
  fi
  fail "This PR only changes openapi.yaml and files in .speakeasy/. The OAS changes did not change the generated SDK."
fi

if [ "${generation_inputs_changed}" = "true" ]; then
  run=$(gh api "repos/${REPO}/actions/workflows/generate_on_pr.yaml/runs?head_sha=${head_sha}&per_page=20" \
    --jq '.workflow_runs | sort_by(.created_at) | reverse | .[0] | [.id, .status, (.conclusion // "none")] | @tsv')
  IFS=$'\t' read -r run_id run_status run_conclusion <<<"${run}"
  run_state="${run_status}/${run_conclusion}"
  if [ "${run_state}" != "completed/success" ]; then
    fail "This PR changes SDK generation inputs, so the Generate SDK workflow must succeed for commit ${head_sha}. Current run state: ${run_state}."
  fi

  generate_state=$(gh api "repos/${REPO}/actions/runs/${run_id}/jobs?filter=latest&per_page=100" \
    --jq '.jobs | map(select(.name == "generate")) | if length == 1 then .[0].conclusion else "missing" end')
  if [ "${generate_state}" != "success" ]; then
    fail "The Generate SDK generation job must succeed for commit ${head_sha}. Current job state: ${generate_state}."
  fi
fi

echo "SDK PR gate passed."
