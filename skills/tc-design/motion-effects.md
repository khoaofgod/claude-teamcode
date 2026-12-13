# Animation and effects

Motion makes a page feel alive and cared for. It must also stay elegant, which means every movement has a job: it guides the eye, answers a touch, or adds one moment of delight. Movement without a job is noise.

Data has its own heartbeat: see charts.md.

## Rules
- Animate only `transform` and `opacity` (and `clip-path` for reveals). Never width, height, top, left or margin: they make the page stutter.
- Small distances: 8-24 px. Slow, confident curves. No bounce and no elastic, unless the brand is playful.
- Elements enter with an ease-out curve and leave with ease-in. Leaving is faster than entering.
- Stagger groups by 60-100 ms per item, for 6 items at most. After that, show the rest together.
- Each thing animates once. Don't replay an entrance every time it scrolls back into view.
- Never make people wait for an animation before they can act.

## Tokens
```css
:root {
  --ease-out: cubic-bezier(.16, 1, .3, 1);
  --ease-in-out: cubic-bezier(.65, 0, .35, 1);
  --dur-1: 150ms;   /* hover, press, small feedback */
  --dur-2: 250ms;   /* menus, tabs, toasts */
  --dur-3: 500ms;   /* section entrances */
  --dur-4: 900ms;   /* hero, charts, count-up */
}
```

## The catalog
Page load
- Hero headline: lines rise 16-24 px and fade in, one after another.
- Hero image: fades in while it scales from 1.08 to 1.
- Navigation: fades down, last.

Scroll
- Reveal: a section's heading, then its items, fade up 16 px when 20% visible.
- Parallax: the hero image moves up to 40 px slower than the page. One parallax per page.
- A thin progress bar for long reading pages.
- One scroll-linked story at most: a pinned section whose content changes as you scroll.

Hover (only on devices that hover) and press
- Button: the color deepens, it lifts 1 px, and an arrow slides 4 px. Pressed: scale 0.98.
- Card: lifts 4 px, the shadow grows, and the image inside zooms to 1.04.
- Link: an underline grows from the left.
- Focus: the focus ring fades in. Never remove it.

Numbers and charts
- Key numbers count up when they come into view (600-1200 ms, ease-out).
- Lines draw from left to right, bars grow from the baseline one after another, rings sweep around.

Navigation
- The header gets smaller and gains a soft shadow after the first scroll.
- The tab underline slides to the chosen tab.
- The phone menu slides in, and its items follow one by one.
- Page changes: a 250-400 ms cross-fade, or a shared image that grows into the next page (the View Transitions API, with a plain fallback).

Feedback
- A button shows a spinner, then turns into a check mark.
- A toast slides in from the edge and slides out.
- A field with an error shakes 6 px, twice. Use it rarely.
- Skeletons shimmer softly while content loads.

Quiet, always-on movement
- Decorative shapes float 6-10 px over 6-10 s.
- A row of logos or quotes scrolls slowly, and pauses on hover.

Wow effects (one per page at most)
- A headline revealed line by line from behind a mask.
- An image revealed with a `clip-path` wipe.
- A card that tilts a few degrees toward the pointer.
- A before-and-after slider.
- A spotlight that follows the pointer across the hero (desktop only).

## Code to start from
```css
.js .reveal { opacity: 0; transform: translateY(16px);
  transition: opacity var(--dur-3) var(--ease-out), transform var(--dur-3) var(--ease-out);
  transition-delay: calc(var(--i, 0) * 80ms); }
.js .reveal.in { opacity: 1; transform: none; }

@media (hover: hover) {
  .card { transition: transform var(--dur-2) var(--ease-out), box-shadow var(--dur-2) var(--ease-out); }
  .card:hover { transform: translateY(-4px); box-shadow: var(--shadow-2); }
  .card .media { overflow: hidden; }
  .card .media img { transition: transform var(--dur-3) var(--ease-out); }
  .card:hover .media img { transform: scale(1.04); }
}

@media (prefers-reduced-motion: reduce) {
  .js .reveal { transform: none; transition-duration: 150ms; transition-delay: 0ms; }
  * { animation-duration: .01ms !important; animation-iteration-count: 1 !important; scroll-behavior: auto !important; }
}
```
```js
document.documentElement.classList.add("js");
const io = new IntersectionObserver((entries) => {
  for (const e of entries) if (e.isIntersecting) { e.target.classList.add("in"); io.unobserve(e.target); }
}, { threshold: 0.2 });
document.querySelectorAll(".reveal").forEach((el) => io.observe(el));
```
The hidden state applies only when the `js` class is set, so content is never invisible if the script fails. Set `--i` on each item for the stagger.

## Libraries
- Plain CSS and IntersectionObserver cover most of this, at no cost in page weight.
- Use the animation library the project already has. If it has none and you need timelines or scroll stories: Motion for React projects, GSAP for anything else. One library, not three.

## Speed
- Aim for 60 frames per second on a mid-range phone. Test there, not only on a fast laptop.
- Don't animate large blurs or shadows. Don't take over the scroll.
- Start heavy effects only when they come into view.

## Reduced motion
Some people get sick from movement. When `prefers-reduced-motion` is set: keep short fades, and turn off parallax, zoom, floating, auto-play and big movement.
