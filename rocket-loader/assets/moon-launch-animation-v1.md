# Moon launch illustrated preview

Copyright © 2026 Fang.Ventures. Austin, TX, USA. All rights reserved.

Created December 11, 2026 at the owner's request for a rocket-launch GIF in the Rocket Loader landing page's “Make every launch count” card. This is AI-illustrated promotional animation, not captured gameplay. The unchanged original Android capture remains at `moon-launch.png` and is linked beside the preview.

## Assets and provenance

- `moon-launch-background-v1.png`: built-in image generation; original 1024×1536 output, copied unchanged.
- `moon-launch-rocket-v1.png`: built-in image generation; original 1024×1536 RGBA output with transparency, copied unchanged.
- `moon-launch-render-v1.swift`: deterministic Core Graphics animation of those layers. Fixed camera, ignition, upward acceleration, outward lunar dust, and a navy fade between loops. No reverse launch.
- `moon-launch-loop-v1.gif`: 384×576, 144 frames, 20 fps, 7.2 seconds, infinite loop, 128-color optimized palette. Silent.
- `moon-launch-poster-v1.jpg`: rendered frame 20, used before loading, when paused, without JavaScript, and for reduced motion.

Reference: `moon-launch.png`, the actual Android Moon completion capture already documented in `MEDIA_CREDITS.txt`. The generated rover, gantry, domes, palette, and rocket are interpretations of that reference. Built-in generation was used; no image CLI fallback or Runway generation was used.

## Background prompt

Use case: stylized-concept. Create the BACKGROUND PLATE for a looping promotional animation of Rocket Loader's Moon launch. The attached screenshot is the visual reference, not a UI to reproduce. Preserve its charming low-poly toy-like 3D aesthetic, deep midnight navy sky, icy slate-blue lunar platform, small lilac cargo rover on the left, white research domes and tiny astronaut crew on the right, black launch gantry with gold rungs and circular teal-and-gold launchpad in the foreground. Remove ALL phone chrome, text, logos, app UI, buttons, and banners. Crucially DO NOT include the main rocket, fire, smoke, airborne dust, or exhaust. The empty circular launchpad should be clearly centered at x=50%, y=80% of the canvas with the center of the pad at 80% vertical height; the gantry beside it should rise from 80% to 50% of the canvas. Compose as one full-bleed portrait 2:3 image. Upper half mostly spacious dark navy starfield for an upward rocket flight, with a small distant Earth near upper-right. Keep the distant Earth tiny. Fixed three-quarter view, muted environment, carefully modeled bevels and soft directional lighting, premium polished casual 3D game artwork. The foreground pad and base must be crisply readable even at 280px wide. No words, no letterforms, no watermark. This will be paired with a separately animated rocket.

## Rocket prompt

Use case: background-extraction / stylized-concept. Create a single isolated rocket sprite on a genuinely transparent background for a Rocket Loader launch GIF. Image 1 provides the rocket design. Image 2 provides the exact toy-like polished low-poly 3D render style and light direction. Extract/recreate ONLY the central upright rocket from image 1: pointed ivory nose, white central cylinder, dark navy rings, a thin gold band, one round pale-cyan window with navy rim, two slim white side boosters with gold conical tops and gold support fins, dark engine bells at the bottom. Match the three-quarter elevated camera angle in image 2, slightly visible top surfaces, subtle faceted materials, consistent light from upper left. Straight vertical axis, no tilted flight pose. Keep an easily readable friendly toy silhouette. The complete rocket occupies 90% of height of a narrow portrait canvas, fully visible from nose tip to lowest engine nozzle; modest empty padding around edges. Do not include scenery, platform, dust, smoke, flame, shadows outside the rocket, text, labels, stars, UI, or other objects. Alpha background must be truly transparent, no gray checkerboard baked into pixels.

## Rebuild

Requires macOS Swift/Core Graphics and FFmpeg 7.1 or compatible. From this directory:

```sh
swift -module-cache-path /tmp/rocket-swift-cache moon-launch-render-v1.swift . /tmp/rocket-launch-frames
ffmpeg -y -framerate 20 -i /tmp/rocket-launch-frames/frame-%03d.png \
  -filter_complex '[0:v]split[a][b];[a]palettegen=max_colors=128:stats_mode=diff[p];[b][p]paletteuse=dither=bayer:bayer_scale=3:diff_mode=rectangle' \
  -loop 0 moon-launch-loop-v1.gif
```

`../launch-preview.js` loads the GIF only while visible, pauses offscreen/background, respects system reduced motion, permits explicit Play, and provides a Pause button. Pausing shows the still poster; Play restarts the loop. No animation service or network API is needed at runtime.
