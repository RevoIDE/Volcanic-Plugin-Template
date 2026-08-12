#!/usr/bin/env bash
#
# Volcanic plugin project, onetime setup.
# Generates the Minecraft + NeoForge compile stub in libs/ (see libs/README.md).
# Nothing else to configure, build.sh only needs javac and the jars in libs/.

# ----------------------------- CONFIG ---------------------------------------
export NEOFORGE_VERSION=21.1.248
# -----------------------------------------------------------------------------

set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
libs_dir="$here/libs"

bold=$(tput bold 2>/dev/null || true)
dim=$(tput dim 2>/dev/null || true)
green=$(tput setaf 2 2>/dev/null || true)
red=$(tput setaf 1 2>/dev/null || true)
reset=$(tput sgr0 2>/dev/null || true)

echo ""
echo "${bold}Volcanic, project configure${reset}"
echo "${dim}NeoForge ${NEOFORGE_VERSION}${reset}"
echo ""

if "$libs_dir/fetch-mc-stub.sh"; then
    echo ""
    echo "${green}${bold}+ Configured.${reset} Reload the IntelliJ project to pick up the new libs."
else
    status=$?
    echo ""
    echo "${red}${bold}✗ Configure failed${reset} (see output above)." >&2
    exit "$status"
fi