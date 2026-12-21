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

is_generated_commit() {
  gh api "repos/${REPO}/commits/$1" \
    --jq '.commit.author.name == "github-actions" and .commit.author.email == "41898282+github-actions[bot]@users.noreply.github.com" and .commit.message == "Update provider based on openapi.yaml changes"'
}

latest_generate_state() {
  local run run_id run_status run_conclusion state deadline=$((SECONDS + 1800))
  while :; do
    run=$(gh api "repos/${REPO}/actions/workflows/generate_on_pr.yaml/runs?head_sha=$1&per_page=20" \
      --jq '.workflow_runs | sort_by(.created_at) | reverse | .[0] | [.id // "", .status // "missing", (.conclusion // "none")] | @tsv')
    IFS=$'\t' read -r run_id run_status run_conclusion <<<"${run}"
    if [ "${run_status}" = "completed" ]; then
      break
    fi
    if [ "${SECONDS}" -ge "${deadline}" ]; then
      echo "timeout/${run_status}"
      return
    fi
    sleep 10
  done
  state="${run_status}/${run_conclusion}"
  if [ "${state}" != "completed/success" ]; then
    echo "${state}"
    return
  fi
  gh api "repos/${REPO}/actions/runs/${run_id}/jobs?filter=latest&per_page=100" \
    --jq '.jobs | map(select(.name == "generate")) | if length == 1 then .[0].conclusion else "missing" end'
}

pr_number="${PR_NUMBER:-}"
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
  checked_sha="${head_sha}"
  generate_state=$(latest_generate_state "${checked_sha}")
  if [ "${generate_state}" = "skipped" ] && [ "$(is_generated_commit "${head_sha}")" = "true" ]; then
    run_actor=$(gh api "repos/${REPO}/actions/workflows/generate_on_pr.yaml/runs?head_sha=${head_sha}&per_page=20" \
      --jq '.workflow_runs | sort_by(.created_at) | reverse | .[0].actor.login')
    if [ "${run_actor}" = "kong-k8s-team[bot]" ]; then
      parent_sha=$(gh api "repos/${REPO}/commits/${head_sha}" --jq '.parents[0].sha')
      checked_sha="${parent_sha}"
      generate_state=$(latest_generate_state "${checked_sha}")
    fi
  fi
  if [ "${generate_state}" != "success" ]; then
    fail "The Generate SDK workflow must succeed for commit ${checked_sha}. Current state: ${generate_state}."
  fi
fi

echo "SDK PR gate passed."
