# Color and theme

Professional color is quiet, limited and tied to the product's world. Most of the page is calm neutral space. One brand color carries the identity. One accent, used rarely, pulls the eye to what matters.

## Start from the theme, not from a trend
Ask what the product's world looks like, and take the colors from there: its materials, places, light and feeling. Then pull one or two colors straight from the hero photo, so the photos and the interface belong together.

Starting points (adjust them to the brand; never copy them unchanged):

| Product world | Background | Text | Primary | Accent | Feeling |
|---|---|---|---|---|---|
| Faith, community | `#FAF7F2` parchment | `#1F1B16` | `#1F3A5F` deep ink blue | `#B8893B` muted gold | warm, calm, timeless |
| Finance, legal | `#F6F7F4` | `#14201B` | `#0F3D2E` deep green | `#B08D3C` brass | steady, trusted |
| Health, care | `#F5F9F8` | `#12262B` | `#0E6B6B` teal | `#E07A5F` soft coral | clean, kind |
| Enterprise, government | `#F5F7FA` | `#0F1B2D` | `#1D4E89` navy | `#C2410C` burnt orange | clear, serious |
| Education | `#FFFBF3` | `#22223B` | `#2F4B8F` | `#F2A541` warm yellow | bright, friendly |
| Shops, lifestyle | `#FBF9F6` | `#1A1A1A` | `#1A1A1A` black | `#B5532A` terracotta | refined, simple |
| Events, entertainment | `#0E0E10` | `#F5F2EC` | `#F5F2EC` warm white | `#FF4D2E` vermilion | bold, alive |

## The palette
- Neutrals (about 60% of the page): never pure white, pure black or plain gray. Tint them toward the brand color: a warm off-white or a cool one, and a near-black with a hint of the same hue. Make about 10 steps from background to text.
- Primary (about 30%): one hue, in a scale of about 9 steps. Used for headings, main buttons, key surfaces and dark sections.
- Accent (about 10% or less): one hue that contrasts with the primary. Used for the main call to action, a key number, a highlight. If the accent is everywhere, it stops working.
- Status colors: success, warning, danger, info. Tune them to the palette (same strength and warmth), not the browser's default red and green.
- That's all. A fourth brand color is almost always a mistake.

## Build the scales properly
- Use OKLCH, so the steps look even: keep the hue, change lightness in even steps (for example 97, 93, 86, 76, 65, 55, 46, 38, 30, 22 percent), and keep the color strength moderate.
- Professional palettes are less saturated than the defaults. Save strong color for the accent only.
- Example: `--primary-500: oklch(46% 0.09 255);`

## Gradients
Allowed, when you can barely see them:
- Between two neighbors of the same hue (a surface that gets slightly deeper).
- A dark-to-clear overlay on a photo, so text is readable.
- A soft same-hue fade under a chart line.
Not allowed: gradients between different hues (purple to blue, pink to orange, teal to green) on backgrounds, buttons, cards or text. That is the mark of AI design.

## Tokens
Components use meaning, not raw colors:
```css
:root {
  --bg: #FAF7F2;        --surface: #FFFFFF;     --surface-2: #F3EEE6;
  --text: #1F1B16;      --text-muted: #6B6258;  --border: #E7E0D5;
  --primary: #1F3A5F;   --primary-contrast: #FFFFFF;
  --accent: #B8893B;    --accent-contrast: #1F1B16;
  --success: #2F7D5B;   --warning: #B7791F;     --danger: #B4423A;   --info: #2F6690;
  --focus: #1F3A5F;
}
```
A page never contains a hex value. A theme change is then one file.

## Contrast
- Body text at least 4.5 to 1 against its background. Large text and icons at least 3 to 1. Input borders at least 3 to 1.
- Light accents (gold, yellow, coral) are for fills, lines and large type. For small text, use a darker step.
- Never put text straight onto a busy photo: add an overlay or a solid panel.

## Dark sections and dark mode
- For a dark band (a call to action, a footer), use the deepest primary step, not black.
- Dark mode, only if the project needs it: dark tinted surfaces (not `#000`), raised surfaces slightly lighter, text off-white, colors a little lighter and less saturated. Define it as a second set of the same tokens.

## Check the theme
Put the palette next to the hero photo and the fonts. Do they look like one world? Would a person from this audience feel at home? If the palette could belong to any startup, go back to the product's world and choose again.
