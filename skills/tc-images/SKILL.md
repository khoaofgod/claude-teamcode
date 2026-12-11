---
name: tc-images
description: How to find, pick, crop and save free images for a ticket's Images section - license check, quality rules, sizes, formats and the credits file. Every Worker follows it on IMAGES jobs.
---

# Images for a ticket

The Manager decided where each image goes and what it shows. You find the best real picture for each line, or prepare a picture the Manager already made. A good image looks like it was shot for this product. A bad one looks like stock, and it drags the whole design down.

You must be able to see pictures for this job. If you can't view image files, stop and report blocked, so the Manager can give the job to another Worker.

## The Images line
`path · where it's used · shape · shows: <what it shows> · mood: <feeling> · source: find | generated`

## source: generated
The Manager already saved the picture at the path. Don't change what it shows. Only crop it to the shape and make the sizes and formats (see "Save").

## source: find
1. Search free sites that allow commercial use: Unsplash, Pexels, Pixabay. Search with 2-4 plain words from "shows" and "mood". Try 2 or 3 different searches.
2. Open the image's own page and check the license there. Skip paid or sponsored results (for example "Unsplash+", or stock-site ads shown in the results).
3. Download 3-5 candidates to /tmp, never into the project. Get a large version: at least 2400 px wide for a hero, 1600 px for others.
4. Look at each candidate (open the file with Read) and pick the best one with the checklist.

## Checklist for the pick
- It shows what the line says, and it fits the mood.
- It looks real: natural light, natural poses, real places. No AI-made pictures (check hands, faces, text and odd details). No cheesy stock (forced smiles, handshakes, people pointing at screens).
- It is sharp, well lit, and has one clear subject.
- It has calm space where text will sit, if the line says the image is behind text.
- It fits the other images on the same page: similar light, color warmth and style.
- No logos, brand names, watermarks or readable text. No recognizable private people in sensitive situations.
- It still works after the crop to the shape.

## Save
- Crop to the shape, keeping the subject in frame.
- Save at the exact path in the ticket, as WebP (and AVIF if the project uses it).
- Sizes: use the list in `tickets/project-rules.md`. If there is none, save widths 640, 1024, 1600 and 2400 as `<name>-<width>.webp`, plus the plain path at 1600.
- File size: a hero under 300 KB, others under 150 KB. Lower the quality step by step (80, 72, 65) until it fits and still looks clean.
- Tools: use the project's image script if it has one, else a tool that's already installed:
  - `cwebp -q 80 -resize 1600 0 in.jpg -o out.webp`
  - `magick in.jpg -resize 1600x -quality 80 out.webp`
  - `npx sharp-cli` only if the project already uses sharp.
  None installed? Ask the Manager.

## Credits
Add one line per image to the credits file named in project-rules.md (default `public/images/CREDITS.md`):
`<file> · <link to the image's page, or "generated"> · <author> · <license>`

## Report
In NOTES, give one line per image: the path and what it shows. If no good image exists for a line, say so and give your best 2 links. Never save a weak one just to finish.
