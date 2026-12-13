---
name: tc-design
description: UI/UX design rules for every screen the Manager designs or builds - design direction, professional theme-correct colors, typography, layout, hero sections, backgrounds, images, animation and effects, charts and phone-first quality. Load before any UI work, including small UI changes, new pages, admin dashboards and landing pages.
---

# UI/UX design

Workers never design. The bar is the work of a top design studio: professional, elegant, welcoming and trustworthy. A first-time visitor should think "wow" within 3 seconds, and nobody should think "an AI made this".

That last point matters most. AI-made pages all look alike: the same purple gradient, the same three cards, the same empty slogans. People notice, and they trust the product less. Every rule here exists to make the product look like a team with taste built it for this exact audience.

## Meaning first
Every page has a job, and the visitor sees it right away.
- Before you design, finish this sentence: "On this page, <who> sees <what> so they can <do what>." If you can't, the page shouldn't exist, or it belongs inside another page.
- The top of the screen answers three things: where am I, what matters now, what do I do next.
- Keep the workflow easy: the fewest steps, the common path first, the next step always visible.
- Cut whatever doesn't help the visitor understand or act.

## Who designs
The strongest model designs: Opus or Fable. Never a cheaper Worker. If you are the Manager on one of those, you must design and build every screen yourself: never hand design to a sub-agent or Worker. Only if you are on a weaker model, hand the screen to a design agent on `opus` or `fable`, with this skill, the page's sentence and `docs/design.md`. If neither is available, design it yourself and say so in your report.

## Think past the usual
Consistent comes first: the same tokens, components and behavior on every page. Inside that, look for the better idea on every page: before building, consider one answer the user wouldn't expect (a live visual in place of a table, a timeline in place of a form, a shortcut that removes a step). Build it when it makes the job clearer or faster and the visitor says "wow". Never when it only looks clever.

## The order of work
1. Direction, once per project. Read `docs/design.md`. If it doesn't exist, write it first (12 lines at most): the audience and what they should feel; 3 mood words; the palette; the two fonts; the shape language (corners, borders, shadows); the image style; the motion style. Every page follows it, so the product looks like one product.
2. Design system, once per project. Tokens and core components, before any page. See color-theme.md and type-layout.md.
3. The page. Decide four things before you write code: the one main action, the one wow moment, the hero, and the order of the sections. Then build it from the components.
4. Check. Look at screenshots at 375 px and 1440 px, and go through the checklist at the end.

## Reference files
Read each one the first time you need it in a session:
- [color-theme.md](color-theme.md): before you choose or change colors.
- [type-layout.md](type-layout.md): before you choose fonts, or build layouts and components.
- [hero-backgrounds.md](hero-backgrounds.md): before you build a hero section or a page background.
- [motion-effects.md](motion-effects.md): before you add animation or effects.
- [charts.md](charts.md): before any admin page, and any page with numbers, stats or records.

## Never the AI look
Don't use:
- Color gradients on backgrounds, buttons, cards, borders or text. Color is solid.
- Gradient text in headings, neon glows, or blurry multi-color blobs as a background.
- Glass cards everywhere.
- Emoji as icons.
- The template page: a centered hero, three equal feature cards, a centered call to action.
- Everything centered, and every section with the same shape.
- One default font for everything.
- The same big rounded corners and soft shadow on every box.
- Filler lines: "Unlock the power of", "Seamless", "Elevate", "Supercharge", "Revolutionize".
- Fake logos, fake reviews, placeholder text.
- Generic 3D shapes and stock illustrations that could sit on any site.

Use instead:
- A palette taken from the product's own world (color-theme.md).
- A display font with character, paired with a clean text font.
- Editorial layouts: a clear grid, some asymmetry, overlap, and a different rhythm from section to section.
- Real photos of real-looking people and places, in one consistent style.
- One icon set, one corner style, one shadow style.
- Text that says something specific about this product, in plain words.

## Wow, and still elegant
Wow comes from one strong idea done with care, not from many effects. Give each page exactly one wow moment, and keep everything else calm, so the moment stands out. Examples:
- A full-screen photo that slowly comes alive, with the headline rising in line by line.
- A very large headline in a beautiful font, with one small perfect image.
- A key number that counts up while its chart draws itself.
- A product shot with depth, where detail cards move gently as you scroll.
Trust is part of the design: honest numbers with their period and last-updated time, clear confirmation of what happened, an easy undo, and no tricks that push the visitor.
Elegant means restraint: few colors, few fonts, generous space, slow confident motion. Welcoming means warmth: soft off-white backgrounds, friendly words, photos of people, and an obvious next step.

## Every page has
- A hero section with a strong image. Full height on public pages; a compact band on app and admin pages, so the content and charts stay near the top.
- Images in every section that gains from one.
- Motion: an entrance, hover and press feedback, and at least one moment of delight.
- Charts and animated visuals wherever there are numbers, stats or records, on every page, with a heartbeat that shows the data is alive (charts.md).
- On every admin page with data: search, filters, charts, a summary in words, edit, and soft delete with restore (charts.md).
- All four states: loading, empty, error and success.
- A phone layout designed first, not shrunk from the desktop. No page ships without one.

## Images
- You decide where each image goes and what it shows: one line per image in the ticket's Images section (tc-task). You never search the web for images. A Worker does that.
- If an image-generation tool, MCP or agent is available, make the images with it, the best you can: natural and photo-real, no text inside the picture, no AI look (check hands, faces and odd details; redo it if needed), one style per page. Save each at its path and mark its line `source: generated`. A Worker then only resizes it.
- With none of those, mark the line `source: find`, and a Worker finds a free image online.
- In the UI: several sizes with `srcset`, lazy-load everything below the hero, set width and height so nothing jumps, and use the "shows" text as the alt text.

## Build rules
- All colors, sizes, fonts, shadows and timings are tokens (CSS variables or the theme config). Never hard-code them in a page.
- Components first: button, input, select, card, table, modal, toast, tabs, navigation, hero, chart frame, empty state, skeleton. Pages only arrange components. This also saves your tokens, because you never write the same markup twice.
- Semantic HTML, a label on every input, visible focus, full keyboard use, WCAG AA contrast.
- If the project has several languages, all text goes through its translation system, and layouts leave room for longer words.

## Checklist (look at the screenshots)
- 3-second test: is it clear what this is, who it's for and what to do next? Is there a wow moment?
- Trust: would a careful person give this page their data or money?
- Data: does every number, stat or record set have a visual and a heartbeat? Can an admin search, filter, edit, delete and restore?
- AI test: is anything from the "don't use" list on the page?
- Theme: do the colors and photos feel like this product's world, and like one family?
- Hierarchy: one main action, one clear headline, and nothing else shouting.
- Space and alignment: generous, even, on the grid. Nothing crowded, nothing floating.
- Text: short, specific, friendly. No filler.
- Phone at 375 px: no sideways scroll, the main action within thumb reach, touch targets at least 44 px, text at least 16 px.
- States: loading, empty, error and success all designed.
- Motion: smooth, quick, and it respects reduced motion.
- Charts: a title, labels, units, readable on a phone.
Fix anything that looks generic, crowded or misaligned before a Worker gets the ticket.
