package net.vdebugpipeline;

import net.vdebugpipeline.pass.DebugOverlayPass;
import net.vulkanmod.render.framegraph.FrameGraph;
import net.vulkanmod.render.framegraph.FrameGraphImpl;

/** Mirrors {@code RadianceGraph}: builds its single pass once and caches it. */
public final class DebugFrameGraph implements FrameGraphImpl {
    private static FrameGraph graph;

    /**
     * Builds the frame graph (if it's not) once and caches it.
     * @return the cached frame graph
     */
    @Override
    public FrameGraph get() {
        if (graph == null) {
            graph = FrameGraph.fromPasses("vdebug", DebugOverlayPass.class);
        }
        return graph;
    }

    /**
     * Disposes the frame graph and releases its GPU resources.
     */
    @Override
    public void dispose() {
        if (graph != null) {
            graph.dispose();
            graph = null;
        }
    }
}
