# libs/

Drop the following jar here, then build, nothing else is needed.

1. **Volcanic's own jar**, built once from the Volcanic project (or downloaded from github, curseforge or Modrinth (in the future)):
   Copy the result, `Volcanic/build/libs/Volcanic-<version>.jar`, into this folder.
   This plugin only ever calls Volcanic's public `net.vulkanmod.*` render-pipeline

Both jars are compile-time only, it means that `build.sh` puts them on javac's classpath but
never bundles them into `build/VolcanicDebugPipeline.jar`