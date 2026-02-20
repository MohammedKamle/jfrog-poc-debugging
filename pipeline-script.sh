#!/bin/bash
set -e

# --- Configuration ---
BUILD_NAME="demo-app"
BUILD_NUMBER="$(date +%s)"   # unique number per run (epoch seconds)
VERSION="1.0.${BUILD_NUMBER}"

echo "=== Build: ${BUILD_NAME}#${BUILD_NUMBER} (v${VERSION}) ==="

# 1. Verify JFrog CLI connection
echo "--- Verifying JFrog connection ---"
jf c show
jf rt ping

# 2. Configure npm repos (resolver = virtual, deployer = local)
echo "--- Configuring npm repos ---"
jf npmc --repo-resolve demo-npm --repo-deploy demo-npm-local

# 3. Install dependencies (collected into build info for SCA)
#    JFrog CLI merges the system npm "prefix" into .npmrc; npm 11+ rejects
#    prefix in project configs. Backup, run, then strip prefix & restore.
echo "--- Installing dependencies ---"
cp .npmrc .npmrc.bak
jf npm install --build-name="${BUILD_NAME}" --build-number="${BUILD_NUMBER}"
cp .npmrc.bak .npmrc



# 5. Bump version
echo "--- Setting version to ${VERSION} ---"
npm version "${VERSION}" --no-git-tag-version --allow-same-version

# 6. Publish package to Artifactory
echo "--- Publishing package ---"
jf npm publish --build-name="${BUILD_NAME}" --build-number="${BUILD_NUMBER}"

# 7. Collect environment info (OS, node version, etc.)
echo "--- Collecting environment info ---"
jf rt build-collect-env "${BUILD_NAME}" "${BUILD_NUMBER}"

# 8. Add git info (commit, branch, URL)
echo "--- Collecting git info ---"
jf rt build-add-git "${BUILD_NAME}" "${BUILD_NUMBER}"

# 9. Publish build info to Artifactory
echo "--- Publishing build info ---"
jf rt build-publish "${BUILD_NAME}" "${BUILD_NUMBER}"

echo ""
echo "=== Done! ==="
echo "View build info: JFrog UI → Builds → ${BUILD_NAME} → ${BUILD_NUMBER}"
echo "Xray will scan the build automatically for SCA (vulnerabilities, licenses, SBOM)."