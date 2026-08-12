package net.vdebugpipeline.pass;

import net.vdebugpipeline.pipeline.DebugOverlayPipeline;
import net.vulkanmod.render.framegraph.Input;
import net.vulkanmod.render.framegraph.Output;
import net.vulkanmod.render.framegraph.Pass;
import net.vulkanmod.render.framegraph.Texture;

/**
 * Single full-screen pass straight to the swapchain, order has to match with the sampler
 * slot each input is bound to (0=scene, 1=depthtex...), matching
 * {@link DebugOverlayPipeline}'s {@code SamplerN} fields by position.
 *
 * This class is a descriptor for the debug overlay pass
 */
@Pass(name = "debug_overlay", pipeline = DebugOverlayPipeline.class)
public final class DebugOverlayPass {
    @Input("scene")      Texture scene;
    @Input("depthtex")   Texture depth;
    @Input("shadowtex0") Texture shadow0;
    @Input("shadowtex1") Texture shadow1;
    @Input("shadowtex2") Texture shadow2;

    @Output("swapchain") Texture out; // "swapchain" is the final output of the pass to be displayed on screen
}
