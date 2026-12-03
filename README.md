# nafis-me-app

Source code for my personal website and interactive terminal portfolio, live at **[hello.nafis-app.com](https://hello.nafis-app.com)**.

## Design & Interface

Built as an arcade-flavoured neo-brutalist terminal shell (light theme): thin dark outlines, hard offset shadows with no blur, flat colors, centered portfolio views (`Home`, `Projects`, `CV`), and multi-tab `Terminal` sessions with slash commands and live AI chat.

- **Body typography:** IBM Plex Mono
- **Display & controls:** Comfortaa
- **Palette:** Ink teal, cream background, arcade yellow, cornflower blue
- **Languages:** Bahasa Indonesia (`/`) and English (`/en/`)

## Tech Stack

- **[Astro](https://astro.build)** — static site generation and self-hosted fonts
- **Vanilla CSS & JS** — custom properties, zero UI framework overhead
- **Hermes AI Agent** — powers the interactive terminal chat session
- **Docker & Nginx** — containerized static delivery via GitHub Actions CI/CD

## Repository Structure

```text
src/
├── components/   Terminal shell, tab manager, Home/Projects/CV views, and UI primitives
├── data/         Bilingual (ID/EN) portfolio content and terminal strings
├── layouts/      Base document frame, fonts, and SEO/Open Graph metadata
├── pages/        Locale entry routes (/ and /en/)
├── scripts/      Slash-command runner, terminal renderer, and AI chat client
└── styles/       Design tokens and global styles
public/           Favicons, robots.txt, and sitemap.xml
```

