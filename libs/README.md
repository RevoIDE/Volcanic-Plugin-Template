# libs/

Drop exactly two jars here, then build, nothing else is needed.

1. **Volcanic's own jar**, built once from the Volcanic project (or downloaded from github, curseforge or Modrinth (in the future)):
   Copy the result, `Volcanic/build/libs/Volcanic-<version>.jar`, into this folder.
   This plugin only ever calls Volcanic's public `net.vulkanmod.*` render-pipeline

2. **JOML**, grab it once from Maven Central:
   ```
   https://repo1.maven.org/maven2/org/joml/joml/1.10.5/joml-1.10.5.jar
   ```

Both jars are compile-time only, it means that `build.sh` puts them on javac's classpath but
never bundles them into `build/VolcanicDebugPipeline.jar`