---
name: frontend-design
description: Guidance for distinctive, intentional visual design when building UI. Enforces authentic product identity, typography hierarchy, and purposeful layout to eliminate generic "AI-generated" tropes and cliché templates.
---

# Frontend Design & Craft Guide

This skill provides guidelines to build distinctive, intentional, and production-grade interfaces that look handcrafted by human designers rather than generic "AI-generated" templates.

## The Problem: AI Clichés to Avoid
- **The Empty Black/Dark Void**: A vast empty dark screen with a lonely card or generic centered text.
- **Emoji-Based Navigation**: Relying on random emojis (`👾`, `📐`, `🧊`, `⚡`) as navigation icons instead of crisp, purposeful SVG icons or clean typographic labels.
- **Generic Rounded Pills & Buttons**: Default high-radius buttons with generic labels like `Zoom +` or `Click here`.
- **Purple/Indigo Gradient Overload**: Relying on glow effects or neon gradients to simulate modern design.
- **Flat Visual Hierarchy**: Everything having the same visual weight, lacking clear metadata, tools, and inspectors.

---

## The 4 Principles of Craft

### 1. Ground Design in the Subject Matter
Identify what the tool actually is:
- If it's a **GameDev Asset Inspector**: It should feel like a specialized, tactile development environment (inspired by tools like *Aseprite, Blender, Godot Inspector, Linear, VS Code*).
- Features dense, useful information: canvas rulers, zoom percentage pills (`100%`, `200%`, `400%`), file dimensions (`64×64 px`), format badges (`PNG`, `RGBA32`), color palette extractors, and checkered transparency grids.

### 2. Intentional Typography & Hierarchy
- Pair technical fonts (`monospace` / `system-ui`) for labels, stats, dimensions, and hex codes.
- Use distinct contrast levels: primary text (#E6E8EB), secondary metadata (#8B949E), subtle borders (#30363D), and active accents.
- Uppercase micro-labels with `letter-spacing: 0.05em; font-size: 0.75rem; font-weight: 600;` for technical headers and inspectors.

### 3. Purposeful Spatial Composition
- **Sidebar**: Compact, structured into sections (e.g., `2D & SPRITES`, `AUDIO ENGINE`, `3D & SHADERS`), using minimal, crisp SVG icons.
- **Viewport Canvas**: Centered work area with an explicit frame, checkered background for alpha transparency, bounding box, and dimensions overlay.
- **Inspector / Property Shelf**: Sidebar or floating shelf showing technical details of the active asset (size, frame count, audio bitrate, texture channels).
- **Tactile Toolbars**: Segmented controls (e.g., scale selector `[ 1x | 2x | 4x | 8x ]`), toggles (`[Grid]`, `[Checker]`, `[Animate]`), and crisp buttons.

### 4. Interactive States & Micro-Details
- Clean hover, active, and focus-visible outlines.
- Fast, instantaneous feedback without sluggish or unnecessary animations.
- Clear empty states that provide instructions or drag-and-drop zones rather than a vague placeholder.

