# Typography, layout and components

## Fonts
- Two families: a display font with character for headings, and a clean text font for body and interface. Add a mono font only for code or figures.
- Free fonts that work well:
  - Display serif: Fraunces, Playfair Display, Cormorant Garamond, Instrument Serif, Newsreader, DM Serif Display.
  - Display sans: Bricolage Grotesque, Sora, Outfit, Epilogue, Archivo, Plus Jakarta Sans.
  - Text: Inter, IBM Plex Sans, Source Sans 3, DM Sans, Public Sans, Figtree, Be Vietnam Pro.
  - Mono: JetBrains Mono, IBM Plex Mono.
- A serif display with a sans text font is the safest elegant pairing. One default sans for everything is the AI look.
- Check that both fonts cover every language the product supports (accents, Vietnamese marks, Cyrillic and so on).
- Host the fonts in the project as woff2, prefer variable fonts, load at most 4 weights, use `font-display: swap`, and preload the hero font.

## Type scale
- Use a fixed scale as tokens. App screens: each step 1.25 times the last. Public pages: 1.333.
- Make the big sizes fluid: `font-size: clamp(2.5rem, 6vw, 5rem)` for a hero headline.
- Body text 16-18 px, never under 16 px on a phone.
- Line height: 1.1-1.2 for headings, 1.5-1.7 for body.
- Letter spacing: about -0.02em on large headings, about +0.06em on small upper-case labels.
- Lines of 60-75 characters at most.
- Numbers in tables and key figures use `font-variant-numeric: tabular-nums`, so they line up.
- Hierarchy comes from size, weight and space, not from more colors.

## Spacing
- One scale, based on 4 px: 4, 8, 12, 16, 24, 32, 48, 64, 96, 128.
- Sections: 96-128 px top and bottom on desktop, 56-72 px on a phone.
- More space between groups than inside them. When in doubt, add space.

## Grid and layout
- 12 columns on desktop with a content width of 1200-1280 px, 4 columns on a phone. Gutters 24 px and 16 px.
- Break the template look with the grid, not against it:
  - Uneven splits: 7 and 5 columns, or 8 and 4.
  - Let an image run off the edge of the screen, or overlap the next section.
  - Alternate the side of text and image, and alternate narrow and full-width sections.
  - Vary section backgrounds between the base, a surface tone and one dark band.
- One main action per screen, in the accent or primary color. Other actions are quiet.
- Page patterns:
  - Public page: hero, proof (real numbers, real names), 3-5 sections that each make one point, one closing call to action, footer.
  - App page: a compact header band (title, key actions), then the content. Filters stay visible.
  - Admin page: a compact header band, key numbers, the main chart, breakdowns, then the table (see charts.md).
  - Form: one column, grouped fields, the main button at the end, errors next to their field.
  - Login and sign-up: a split screen with a strong image on one side.

## Shape language
- Pick one corner scale (for example 6, 10 and 16 px) that fits the brand: sharper feels serious and editorial, softer feels friendly. Use it everywhere.
- Borders: 1 px in `--border`. Prefer a border and a hint of shadow over a heavy shadow.
- Shadows: 2 or 3 levels as tokens, soft and low, tinted with the neutral hue.
- Icons: one set (Lucide, Phosphor, Heroicons or Tabler), one line weight, sizes 16, 20 and 24.

## Components, done properly
- Button: heights 40 and 48 px. States: hover, pressed, focus, disabled, loading. The label is a verb ("Save changes").
- Input: the label above, help text below, the error text below in the danger color, 48 px high on a phone. Never a placeholder as the only label.
- Card: use cards for things you can pick or compare. Don't wrap every block in a card.
- Table: sticky header, row hover, numbers right-aligned. On a phone, turn rows into cards or scroll sideways with the first column fixed.
- Navigation: the current page is clearly marked. On a phone, a bottom bar for 3-5 main places, or a drawer.
- Modal: one purpose, a clear title, the main action on the right, closes with Escape, and focus stays inside.
- Toast: short, says what happened, and offers Undo when possible.
- Empty state: a picture or icon, one friendly line, one action.
- Loading: skeletons in the shape of the content, not spinners, for anything longer than a moment.
- Error: says what went wrong in plain words, and what to do next.
