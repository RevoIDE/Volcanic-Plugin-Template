#!/usr/bin/env bash
#
# Onetime setup, uses NeoForm Runtime (NFRT) the
# same headless tool NeoGradle/ModDevGradle use internally to produce:
#
#   libs/volcanic-mc-<version>.jar           compiled, Mojmap-named classes
#                                             (Minecraft, Camera, Level,
#                                             VertexFormat, ...) + NeoForge
#   libs/volcanic-mc-<version>-sources.jar   matching sources, for IntelliJ
#
# No Gradle, no NeoForge MDK. NFRT talks directly to Mojang's official
# launcher manifest to fetch the vanilla client jar and to NeoForge's maven
# for mappings/patches, nothing precompiled is bundled with Volcanic or
# committed to git (that would violate Mojang's EULA). Every contributor
# runs this once locally, results are cached in .nfrt-cache/.
#
set -euo pipefail

NEOFORGE_VERSION="${NEOFORGE_VERSION:?Set NEOFORGE_VERSION, e.g. NEOFORGE_VERSION=21.1.248 ./fetch-mc-stub.sh}"

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
nfrt_home="$here/.nfrt-cache"
nfrt_jar_dir="$nfrt_home/nfrt"

mkdir -p "$nfrt_home"

# Resolve the latest NeoForm Runtime release the same way Gradle would
if [ -z "${NFRT_VERSION:-}" ]; then
    echo "Resolving latest NeoForm Runtime version..."
    NFRT_VERSION="$(curl -fsSL https://maven.neoforged.net/releases/net/neoforged/neoform-runtime/maven-metadata.xml \
        | grep -oE '<release>[^<]+</release>' | head -n1 | sed -E 's#</?release>##g')"
    if [ -z "$NFRT_VERSION" ]; then
        echo "Could not resolve the latest neoform-runtime version automatically." >&2
        echo "Check https://maven.neoforged.net/releases/net/neoforged/neoform-runtime/ and set NFRT_VERSION=x.y.z manually." >&2
        exit 1
    fi
    echo "Using NeoForm Runtime ${NFRT_VERSION}."
fi

nfrt_jar="$nfrt_jar_dir/neoform-runtime-${NFRT_VERSION}-all.jar"
mkdir -p "$nfrt_jar_dir"

if [ ! -f "$nfrt_jar" ]; then
    echo "Downloading NeoForm Runtime ${NFRT_VERSION}..."
    curl -fL -o "$nfrt_jar" \
        "https://maven.neoforged.net/releases/net/neoforged/neoform-runtime/${NFRT_VERSION}/neoform-runtime-${NFRT_VERSION}-all.jar"
fi

nfrt() { java -jar "$nfrt_jar" --home-dir "$nfrt_home" "$@"; }

echo "Listing available NFRT results for NeoForge ${NEOFORGE_VERSION}..."
listing="$(nfrt run --dist joined --neoforge "net.neoforged:neoforge:${NEOFORGE_VERSION}:userdev" 2>&1 || true)"
echo "$listing"

compiled_id="$(grep -oE '[A-Za-z]*WithNeoForge' <<<"$listing" | grep -vi source | head -n1 || true)"
sources_id="$(grep -oE '[A-Za-z]*WithNeoForge' <<<"$listing" | grep -i source | head -n1 || true)"

if [ -z "$compiled_id" ] || [ -z "$sources_id" ]; then
    echo "" >&2
    echo "Could not auto-detect the result ids from the listing above." >&2
    echo "Pick the compiled+NeoForge and sources+NeoForge entries manually and re-run with:" >&2
    echo "  nfrt run --dist joined --neoforge net.neoforged:neoforge:${NEOFORGE_VERSION}:userdev \\" >&2
    echo "    --write-result=<compiledId>:libs/volcanic-mc-${NEOFORGE_VERSION}.jar \\" >&2
    echo "    --write-result=<sourcesId>:libs/volcanic-mc-${NEOFORGE_VERSION}-sources.jar" >&2
    exit 1
fi

echo "Using compiled result '$compiled_id' and sources result '$sources_id'."

run_log="$(mktemp)"
trap 'rm -f "$run_log"' EXIT

nfrt run --dist joined --neoforge "net.neoforged:neoforge:${NEOFORGE_VERSION}:userdev" \
    --write-result="${compiled_id}:${here}/volcanic-mc-${NEOFORGE_VERSION}.jar" \
    --write-result="${sources_id}:${here}/volcanic-mc-${NEOFORGE_VERSION}-sources.jar" \
    2>&1 | tee "$run_log"

echo ""
echo "Fetching compile-time library dependencies into libs/..."

exclude_pattern='AutoRenamingTool|installertools|binarypatcher|vineflower|neoforged/DiffPatch|eclipse/jdt|info/picocli|neoforged/neoform-runtime|neoforged/jst|neoforged/srgutils|neoforged/MappingToy'

grep -oE 'https://[^ ]+\.jar' "$run_log" \
    | grep -E '^https://(libraries\.minecraft\.net|maven\.neoforged\.net|repo1\.maven\.org)/' \
    | grep -Ev "$exclude_pattern" \
    | grep -Ev -- '-natives-[a-z]+\.jar$' \
    | sort -u \
    | while read -r url; do
        dest="$here/$(basename "$url")"
        if [ -f "$dest" ]; then
            continue
        fi
        echo "  ${dest##*/}"
        curl -fsSL -o "$dest" "$url"
    done

echo ""
echo "Done:"
echo "  ${here}/volcanic-mc-${NEOFORGE_VERSION}.jar"
echo "  ${here}/volcanic-mc-${NEOFORGE_VERSION}-sources.jar"
echo "  + compile-time dependency jars (Guava, Gson, LWJGL, ...) fetched alongside them"
echo "Leave everything in libs/ next to Volcanic-<version>.jar and joml.jar, then reload the IntelliJ project."