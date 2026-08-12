package net.vdebugpipeline;

import net.vdebugpipeline.pipeline.DebugOverlayPipeline;
import net.vulkanmod.render.chunk.build.thread.ThreadBuilderPack;
import net.vulkanmod.render.vertex.CustomVertexFormat;
import net.vulkanmod.vulkan.shader.PipelineManager;
import net.vulkanmod.vulkan.shader.pipeline.PipelineRegistry;

/**
 * This plugin only contributes a post-process pass (see {@link DebugFrameGraph}); it never
 * becomes the active terrain/shadow {@link PipelineManager}. {@link #init()} still runs once
 * (triggered the first time the overlay is selected) purely to compile and register
 * {@link DebugOverlayPipeline} into the shared {@code PipelineRegistry}.
 */
public final class DebugPipelineManager extends PipelineManager {
    @Override
    public void init() {
        PipelineRegistry.register(DebugOverlayPipeline.class);
        ThreadBuilderPack.defaultTerrainBuilderConstructor();

        setTerrainVertexFormat(CustomVertexFormat.COMPRESSED_TERRAIN);
    }

    /**
     * Provide a default shader as a terrain pipeline.
     */
    @Override
    public void setDefaultShader() {}
}
