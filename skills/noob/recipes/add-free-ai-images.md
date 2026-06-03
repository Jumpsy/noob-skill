# Add free AI images

## What it does (plain words)
Generates real photo-style images for your site using a free, open-source image generator —
no account, no API key. Claude saves the pictures straight into your project.

## Code (exactly what will run — nothing hidden)
```bash
# 1) Make a folder for images
mkdir -p public/img

# 2) Generate an image from a description (URL-encode the words).
#    Free + keyless via Pollinations (FLUX). Saves a real file into your project.
curl -fL "https://image.pollinations.ai/prompt/a%20warm%20modern%20coffee%20shop%20interior%2C%20soft%20light?width=1200&height=630&model=flux&seed=1&nologo=true" \
  -o public/img/hero.png

# 3) (optional) convert to WebP if a converter is available
#    npx @squoosh/cli --webp auto public/img/hero.png -d public/img 2>/dev/null || true
```

## Needs
Nothing — no key, no signup. Just an internet connection.

## Why / notes
- Claude should **verify the endpoint responds first**; if it ever needs a key or is down, fall
  back to Claude-authored SVG art or free stock (see `references/images.md`).
- The prompt text is sent to a free third-party service — don't include anything private.
- Add alt text to every image; serve WebP where possible.

<!--
RULES (Noob enforces automatically):
- Headline above is the <=5-word summary, shown first.
- The code stays visible; Noob explains it (4 plain bullets) and waits for "go".
- Files are saved into the project so the finished site doesn't depend on the service.
-->
