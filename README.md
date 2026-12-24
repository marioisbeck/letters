# Typst Letters with Line Art Generation

This repository is set up for writing `.typ` letters and converting images into elegant line art illustrations that you can embed in your letters.

## Directory Structure

- `letters/`: Store your `.typ` letter files here.
  - `letters/mieke/`: Letters for Mieke.
  - `letters/felien/`: Letters for Felien.
    - `letters/felien/scrapbook/website/`: An Astro-based digital scrapbook for viewing the letters interactively.
- `raw_images/`: Place your original photos here.
- `line_art_images/`: The generated line art illustrations will be saved here.
- `templates/`: Contains the `template.typ` base Typst template for formatting your letters.
- `scripts/`: Contains utility scripts like `add_line_art.py`.

## How to use the Image Conversion

All image tools use the same [one-line portrait prompt](prompts/line-art.txt). You can also paste it into another image tool with a photo. Add a short note about any details the drawing needs to preserve, such as a child's expression or the shape of a clipped hat.

1. Drop your photos into the `raw_images` folder.
2. In the Cursor chat, simply type `/convert-line-art` (or ask the AI to "convert my images").
3. Check the faces, hands and outer contours against the original. The finished PNGs go in `line_art_images` with the same filename stems as the photos.

## Writing Letters

You can use the provided `templates/template.typ` to write your letters. To compile a letter to PDF, you need [Typst](https://typst.app/) installed on your system. 

*Note: It is recommended to compile from the project root so that absolute paths to templates and images work correctly.*

```bash
typst compile letters/felien/your_letter.typ --root .
```

## Adding Line Art to Letters

You can easily add generated line art images to the bottom right corner of your letters. The system will automatically:
1. Make the image background transparent.
2. Calculate the correct aspect ratio and set the image size (default width is 12cm).
3. Make the text flow elegantly *around* the image block.
4. Keep the image slightly transparent so it blends beautifully with the page.

If your letter has multiple pages, you can provide multiple images, and it will cycle through them (one per page).

Use the included Python script to automatically process the images and update your letter file:

```bash
# Add one image to a letter
python scripts/add_line_art.py letters/felien/your_letter.typ line_art_images/sample1.png

# Add multiple images (one for each page)
python scripts/add_line_art.py letters/felien/your_letter.typ line_art_images/sample1.png line_art_images/sample2.png

# Customize the watermark opacity (default is 15%)
python scripts/add_line_art.py letters/felien/your_letter.typ line_art_images/sample1.png --opacity 20%

# Customize the image width (default is 12cm)
python scripts/add_line_art.py letters/felien/your_letter.typ line_art_images/sample1.png --size 14cm
```

After running the script, compile your letter as usual:
```bash
typst compile letters/felien/your_letter.typ --root .
```

## Digital Scrapbook

This repository also includes a digital scrapbook built with [Astro](https://astro.build/). It serves as a beautiful, interactive timeline for the letters.

The scrapbook is located at `letters/felien/scrapbook/website/`.

To run the scrapbook locally:

```bash
cd letters/felien/scrapbook/website
npm install
npm run dev
```

The scrapbook will be available at `http://localhost:4321`.

### Media Status Dashboard

The scrapbook includes a hidden dashboard for managing media files (images and videos) that appear in the timeline. This is useful for reviewing the media and marking items that should be archived or need fixing.

To access the dashboard:
1. Run the scrapbook locally in development mode (`npm run dev`).
2. Navigate to `http://localhost:4321/media-status`.

In the dashboard, you can click the status icon on any media item to toggle its state:
- **Keep** (default): The media will be displayed normally.
- **Fix** (yellow): The media needs to be fixed (e.g., rotated, cropped).
- **Archive** (red): The media should be removed from the public timeline.

The statuses are saved in your browser's `localStorage`. You can view the raw JSON data at the bottom of the dashboard, which can be copied and provided to the AI to automatically update the timeline data files.
