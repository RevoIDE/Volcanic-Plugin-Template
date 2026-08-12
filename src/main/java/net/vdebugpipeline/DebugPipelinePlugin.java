package net.vdebugpipeline;

import net.vulkanmod.config.plugin.PluginTargetType;
import net.vulkanmod.plugin.RenderPipelinePlugin;
import net.vulkanmod.render.framegraph.FrameGraphImpl;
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
    public String description() {
        return "Basic debug overlay for Volcanic";
    }

    @Override
    public String version() {
        return "0.1-test";
    }

    @Override
    public String byline() {
        return "";
    }

    // Please provide a relative resource path (it will be used in the new Volcanic menu)
    @Override
    public String icon() {
        return "";
    }

    // Please provide a relative resource path (it will be used in the new Volcanic menu)
    @Override
    public String banner() {
        return "";
    }

    @Override
    public String[] tags() {
        return new String[] { "debug", "overlay" };
    }

    @Override
    public String[] authors() {
        return new String[] { "RevoJava"};
    }

    // The is two types of plugins:
    // - SHADERS: The plugin will be used to provide shader pipelines to Volcanic,
    //      the shader is UNIQUE, that means you cannot enable two shaders at the same time
    // - CUSTOM_PIPELINES: The plugin can add rendering pipelines but is cumulative with other plugins
    @Override
    public PluginTargetType type() {
        return PluginTargetType.SHADERS;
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
