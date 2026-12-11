# Hero sections and backgrounds

## What a hero must do
In 3 seconds it tells the visitor what this is, makes them feel something, and shows the next step.
- A headline of 8 words or fewer that states the value in plain words.
- One supporting sentence.
- One main action, and at most one quiet second action.
- One strong visual.
- Optional proof: a real number, a real name, a real logo. Never fake ones.

Size: 80-100% of the screen height on public pages (use `svh` units so phones measure it right). On app and admin pages, a compact band of 160-240 px, so the content stays near the top.

## Hero patterns
Pick the one that fits the design direction, and vary the pattern between pages.
1. Full-screen photo. The photo fills the hero, with a dark same-hue overlay on the text side. Text sits left or at the bottom. The photo zooms in very slowly.
2. Editorial split. Text on 5 columns, image on 7, and the image runs off the edge. A small card or a key number overlaps the image.
3. Big type. A very large headline in the display font, on a textured background, with one small image or none. For confident brands.
4. Product in context. A real screenshot or device on a tinted surface with a soft shadow, with 2 or 3 detail cards that drift a few pixels as you scroll.
5. Collage. Three photos in frames of different shapes, slightly offset, appearing one after another.
6. Quiet video. A short, silent loop behind the text, with a poster image, under 3 MB, paused for people who prefer reduced motion.
7. App or admin band. The page title, the date range, and 3 or 4 key numbers that count up. A soft pattern, or a cropped photo at low opacity, on the right.

## Text on images
- Put the text over the calm part of the photo, and set the focus point with `object-position`.
- Add an overlay in the deep primary color, never plain black:
```css
.hero { position: relative; min-height: 90svh; display: grid; align-items: end; }
.hero img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
.hero::after { content: ""; position: absolute; inset: 0;
  background: linear-gradient(90deg, color-mix(in oklab, var(--primary) 78%, transparent) 0%, transparent 72%); }
.hero > .content { position: relative; z-index: 1; }
```
- On a phone, the overlay runs from the bottom up, and the text sits at the bottom.
- The hero image loads first: `fetchpriority="high"`, never lazy-loaded.

## A slow zoom that brings a photo to life
```css
@keyframes slow-zoom { from { transform: scale(1); } to { transform: scale(1.06); } }
.hero img { animation: slow-zoom 14s ease-out both; }
@media (prefers-reduced-motion: reduce) { .hero img { animation: none; } }
```

## Backgrounds
A page that is flat white from top to bottom looks unfinished. A page of glowing color blobs looks AI-made. Aim between them: quiet depth.
- Base: the tinted neutral from the palette, never pure white.
- Rhythm: change the tone from section to section (base, surface, a 3-5% tint of the primary, one dark band in the deep primary).
- Texture, very light, to add warmth:
```css
/* film grain */
.grain::after { content: ""; position: absolute; inset: 0; pointer-events: none; opacity: .05; mix-blend-mode: multiply;
  background-image: url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='200'><filter id='n'><feTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' stitchTiles='stitch'/></filter><rect width='100%' height='100%' filter='url(%23n)'/></svg>"); }
/* fine dot grid */
.dots { background-image: radial-gradient(var(--border) 1px, transparent 1px); background-size: 24px 24px; }
```
- Shapes: one or two large soft shapes in a single brand tint at 5-10% opacity, tied to a corner. Not several colors, and not in the middle.
- Patterns that fit the theme: fine lines, a map-like contour, a woven or paper feel. Keep them under 10% opacity.
- Photos as section backgrounds: tint them with the primary color, so text stays readable and the page stays in one palette.
- Edges: let an image or card overlap the line between two sections. Use an angled or curved edge at most once per page.
- Light: a soft glow of the surface color behind a product shot gives depth without a gradient look.
- Moving backgrounds: only very slow (20-40 s loops), and only if this is the page's wow moment. Always with a still fallback.

## Check
- Would the hero still work with the image removed? Then the image is decoration. Choose one that says something.
- Is the headline readable over every part of the image, on a phone too?
- Does the next section peek in at the bottom of the screen, so people know to scroll?
