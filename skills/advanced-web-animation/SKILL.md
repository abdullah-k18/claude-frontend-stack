---
name: advanced-web-animation
description: Advanced web animation orchestration for modern React and Next.js interfaces. Choose the right animation technology for the interaction instead of blindly using one library.
---

# Advanced Web Animation

Animation should communicate, guide, provide feedback, establish hierarchy, or create intentional storytelling. Do not animate everything.

## Escalation ladder

1. CSS transitions/keyframes
2. Motion
3. Motion Primitives or Aceternity UI
4. GSAP + ScrollTrigger
5. Three.js / React Three Fiber / WebGL

Use the simplest suitable layer.

## Design resources

Use ui-ux-pro-max for design intelligence and design systems.
Use design-taste-frontend, if installed, to avoid generic/template visual design.
Use DesignPrompts.dev as a visual-aesthetic reference.
Use Aceternity UI and Motion Primitives when an existing component genuinely fits.
Use Watermelon UI when its MCP/component resources are available.
Use hairline-create for new isometric line figures that react to the pointer, and hairline-adopt to turn an existing SVG into one.
Use the 21st MCP to search for ready-made React/Tailwind components and animations.
Use Animmaster Lib as an animation-pattern reference.
Use img2threejs for specialized image-to-Three.js reconstruction.

Do not blindly copy references. Adapt them to the actual brand and content.

## Which design skill leads

These overlap and can disagree. Pick one to set the direction.

- New page or site: hallmark, if the user wants a distinctive look; otherwise design-taste-frontend if installed, or ui-ux-pro-max.
- Existing UI that looks AI-generated: unslop. Use hallmark on existing designs only when the user names it.
- Project that uses Astryx (`@astryxdesign/*`), or the user asks for it: astryx, and keep its components and tokens.
- Palettes, type pairings, UX rules: ui-ux-pro-max, as reference.

The project's existing design system wins over any of them.

## Before coding

1. Inspect package.json and existing dependencies.
2. Identify the framework and package manager.
3. Check for an existing animation system.
4. Decide the visual mood.
5. Classify the interaction: micro, component, page transition, scroll storytelling, or 3D/WebGL.
6. Choose the simplest appropriate technology.

## Motion

Use Motion for enter/exit, layout, gestures, hover/tap, springs, and simple scroll-linked effects.

Prefer transforms and opacity when possible.

## Aceternity / Motion Primitives

Use existing components when they closely match the requested behavior. Adapt them to the project's design instead of forcing a library aesthetic.

## GSAP + ScrollTrigger

Use for complex timelines, pinned sections, precise scroll choreography, SVG/canvas sequencing, or multi-stage storytelling.

Never hijack normal scrolling. Provide mobile and reduced-motion behavior.

## Three.js / R3F / WebGL

Use for real 3D, cameras, lighting, particles, shaders, and spatial interactions. Do not use WebGL where DOM/CSS/Motion is sufficient.

Lazy-load heavy scenes when practical and provide a sensible fallback.

## Accessibility and performance

Respect prefers-reduced-motion.

Prefer transform/opacity animations. Avoid layout thrashing, unnecessary React renders, oversized WebGL scenes, and animation that hurts usability.

## Quality check

Before finishing:
- animation has a purpose
- mobile works
- scrolling remains natural
- reduced motion is usable
- no obvious layout shifts
- heavy 3D is justified
- timing/easing feel intentional
- unnecessary motion is removed
