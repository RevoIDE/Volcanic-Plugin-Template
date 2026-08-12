#!/usr/bin/env bash

# Compiles and packages the plugin jar against the jars in libs/.
# See libs/readme.md

set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
libs_dir="$here/libs"

shopt -s nullglob
jars=("$libs_dir"/*.jar)
shopt -u nullglob

jars=("${jars[@]/*-sources.jar}")
compile_jars=()
for jar in "${jars[@]}"; do
    [ -n "$jar" ] && compile_jars+=("$jar")
done
jars=("${compile_jars[@]}")

if [ ${#jars[@]} -eq 0 ]; then
    echo "No jars found in $libs_dir, see libs/README.md for what to put there." >&2
    exit 1
fi

cp=$(IFS=:; echo "${jars[*]}")

out="$here/build"
classes="$out/classes"
rm -rf "$classes"
mkdir -p "$classes"

mapfile -d '' sources < <(
    find "$here/src/main/java" -name '*.java' -print0
)

if [ ${#sources[@]} -eq 0 ]; then
    echo "No Java source files found in $here/src/main/java" >&2
    exit 1
fi

javac \
    -encoding UTF-8 \
    --release 21 \
    -cp "$cp" \
    -d "$classes" \
    "${sources[@]}"

jar_file="$out/VolcanicDebugPipeline.jar"
rm -f "$jar_file"

jar --create \
    --file "$jar_file" \
    -C "$classes" . \
    -C "$here/src/main/resources" .

echo "Built $jar_file"