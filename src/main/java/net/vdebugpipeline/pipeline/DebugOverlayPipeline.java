package net.vdebugpipeline.pipeline;

import net.vdebugpipeline.pass.DebugOverlayPass;
import net.vulkanmod.vulkan.shader.pipeline.GfxPipeline;
import net.vulkanmod.vulkan.shader.pipeline.PipelineDefinition;
import net.vulkanmod.vulkan.shader.pipeline.Sampler;
import net.vulkanmod.vulkan.shader.pipeline.Stage;
import net.vulkanmod.vulkan.shader.pipeline.Ubo;
import net.vulkanmod.vulkan.shader.pipeline.VertexFormatRef;
import org.joml.Vector2f;

/**
 * Compiled from {@code assets/vulkanmod/shaders/basic/vdebug_overlay/vdebug_overlay.vsh|.fsh},
 * bundled in this jar, {@code PipelineFactory} resolves them through this class's own
 * classloader, so nothing needs to be installed into Volcanic itself.
 * <p>
 * {@code Sampler0..Sampler4} are positional, they line up with {@link DebugOverlayPass}'s
 */
@GfxPipeline(basePath = "vdebug_overlay", vertex = "vdebug_overlay", fragment = "vdebug_overlay", vertexFormat = VertexFormatRef.NONE)
public final class DebugOverlayPipeline implements PipelineDefinition {
    @Ubo(stage = Stage.FRAGMENT, binding = 0)
    static class FragUbo {
        Vector2f ScreenSize;
    }

    // Positional samplers
    @Sampler(binding = 1) int Sampler0; // scene
    @Sampler(binding = 2) int Sampler1; // depthtex
    @Sampler(binding = 3) int Sampler2; // shadowtex0
    @Sampler(binding = 4) int Sampler3; // shadowtex1
    @Sampler(binding = 5) int Sampler4; // shadowtex2
}
