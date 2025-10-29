# Bar und Café Alfima - Image Management

## Quick Start

### Download All Images (When You Have All 11 URLs)

```bash
cd "/Users/m./berlinwebsites/335_Bar und Caf'e Alfima bar_und_caf_alfima/images"
./download_all_images.sh
```

### Optimize All Downloaded Images

```bash
cd "/Users/m./berlinwebsites/335_Bar und Caf'e Alfima bar_und_caf_alfima/images"
./optimize_images.sh
```

## Folder Structure

```
images/
├── source/         → Original downloaded images (keep as backup)
├── optimized/      → Hero (1920x1080) and Gallery (1200x800) images
├── thumbnails/     → Small previews (400x300)
└── scripts/        → Automation tools
```

## Image Types Generated

| Type | Size | Quality | Purpose |
|------|------|---------|---------|
| Hero | 1920x1080 | 90% | Main banner/header images |
| Gallery | 1200x800 | 85% | Photo gallery, lightbox |
| Thumbnail | 400x300 | 80% | Grid previews, mobile |

## Current Status

- **Downloaded:** 2 of 11 images
- **Hero Images:** 1 (hero-1.jpg)
- **Gallery Images:** 2 (gallery-01.jpg, gallery-02.jpg)
- **Thumbnails:** 2 (thumb-01.jpg, thumb-02.jpg)

## Best Image for Hero

**hero-1.jpg** - 1920x1080, 279 KB
- High quality source (1440x1080)
- Perfect 16:9 aspect ratio
- Optimized for web performance

## Adding More Images

1. Edit `download_all_images.sh`
2. Add your image URLs in the format:
   ```bash
   curl -L -o "source-03.jpg" "YOUR_URL_HERE"
   ```
3. Make sure URLs use `w1920-h1080` for best quality
4. Run the download script
5. Run the optimization script

## Need Help?

See full documentation in: `IMAGE_OPTIMIZATION_REPORT.md`
