#!/usr/bin/env bash
set -e
bump=${1:-patch}
ver=$(git describe --tags --abbrev=0 2>/dev/null || echo "0.0.0")
ver=${ver#v}
IFS='.' read -r MA MI PA <<< "$ver"
case $bump in
  major) MA=$((MA+1)); MI=0; PA=0;;
  minor) MI=$((MI+1)); PA=0;;
  patch) PA=$((PA+1));;
esac
new="${MA}.${MI}.${PA}"
git tag -a "v${new}" -m "release ${new}"
echo "${new}"
