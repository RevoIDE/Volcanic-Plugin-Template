package net.vdebugpipeline;

import net.vulkanmod.render.framegraph.FrameGraphImpl;
import net.vulkanmod.render.plugin.RenderPipelinePlugin;
import net.vulkanmod.vulkan.shader.PipelineManager;

/** Entry point discovered via {@code META-INF/services/net.vulkanmod.render.plugin.RenderPipelinePlugin}. */
public final class DebugPipelinePlugin implements RenderPipelinePlugin {
    @Override
    public String id() {
        return "vdebug"; // shader ID that will be used by Volcanic as a unique shader identifier
    }

    @Override
    public String name() {
        return "Debug Overlay"; // The display name of the shader that will appear in the shader selection menu
    }

    @Override
    public PipelineManager createPipelineManager() {
        return new DebugPipelineManager(); // PipelineManager reference. It will be used to discover and register the shader pipelines
    }

    @Override
    public FrameGraphImpl createFrameGraph() {
        return new DebugFrameGraph(); // The creation of the frame graph, Volcanic will compile the framegraph and use it to render.
    }
}
