---
description: Draw one-line ink portraits from photos for Typst letters
tags: [image, convert, line-art, typst]
---

# Convert photos to line art

1. Use the photos the user selected. For a batch conversion without a selection, check `raw_images/` for photos missing a matching PNG in `line_art_images/`. Preserve previous drawings unless the user asks for replacements.
2. Look at each source photo in its intended orientation. Identify the people, their expressions, where they touch and any cropped edges of hats or clothing.
3. For each image, read [the shared prompt](../../../prompts/line-art.txt) at `prompts/line-art.txt` from the repository root. Use its full text verbatim with the original photo as the first image. Append a short description of the specific pose, distinctive features and any contours to complete. For a series, use an approved drawing as an optional style reference after the source photo.
4. Ask for a transparent PNG. Check the people count, likeness, expressions, hands, line weight and clear margins against the photo and any companion drawings. Regenerate if a head, hat, sleeve or coat ends abruptly, or if props, background or shading remain.
5. Save each finished drawing as `line_art_images/<photo-stem>.png`. If asked to illustrate a letter, run `scripts/add_line_art.py` with the letter followed by the drawings in page order. Compile from the repository root and inspect each rendered page.
