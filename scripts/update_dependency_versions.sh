#!/bin/bash
set -e

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
PROJECT_DIR="${SCRIPTPATH}/.."

cleanup_file() {
  local file="$1"
  local verbose=${2:-1}

  if [ ${verbose} -eq 1 ]; then
    echo "Cleaning file: ${file}"
  fi

  git checkout "${file}" 2>/dev/null # be sure there is no mods
}

declare -A PROCESSED_PACKAGE_VERSIONS

process_package_json() {
  local file="$1"

  echo "Processing file: ${file}"

  cleanup_file "${file}" 0 # be sure there is no mods

  local package_name=$(jq -r '.name' ${file})
  local path=".dependencies.\"${package_name}\""
  echo "Built path: ${path}"
  local specifier=$(jq -r "${path}" "${file}")
  
  echo "Querying for latest version of package: ${package_name}@${specifier}"
  local available_version=$(pnpm view --json "${package_name}@${specifier}" version)
  echo "Available version: ${available_version}"

  PROCESSED_PACKAGE_VERSIONS["${package_name}"]=${available_version}

  jq ".version = ${available_version}" "${file}" > "${file}.tmp"
  mv "${file}.tmp" "${file}"
}

adjust_overrides() {
  local file="$1"
  local package_name="$2"
  local package_version="$3"

  jq "if .overrides.\"${package_name}\"? then .overrides.\"${package_name}\" = ${package_version} else . end | if .pnpm.overrides.\"${package_name}\"? then .pnpm.overrides.\"${package_name}\" = ${package_version} else . end" "${file}" > "${file}.tmp"
  mv "${file}.tmp" "${file}"
}

DO_CLEANUP=${1:-0}

if [ ${DO_CLEANUP} -eq 0 ]; then
  for f in $(find ./packages/ -type f -name package.json)
  do
    process_package_json "${f}"
  done

  #cleanup_file "${PROJECT_DIR}/package.json" # be sure there is no mods

  for p in "${!PROCESSED_PACKAGE_VERSIONS[@]}"
  do
    version="${PROCESSED_PACKAGE_VERSIONS[${p}]}"
    echo "Version collected for: ${p} is: ${version}"
    #adjust_overrides "${PROJECT_DIR}/package.json" "${p}" "${version}"
  done

  pnpm install --lockfile-only
  pnpm install --frozen-lockfile
else

  cleanup_file "${PROJECT_DIR}/package.json"
  cleanup_file "${PROJECT_DIR}/pnpm-lock.yaml"

  for f in $(find ./packages/ -type f -name package.json)
  do
    cleanup_file "${f}"
  done
fi
