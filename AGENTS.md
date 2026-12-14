# AGENTS.md

Personal portfolio site for albinomn.dev. Gleam (JavaScript target) + Lustre 5 + Tailwind CSS v4, deployed as static files to GitHub Pages. There is no Node/JS toolchain to manage; Bun/Tailwind are invoked by `lustre_dev_tools`.

## Commands

```sh
gleam run -m lustre/dev start                    # dev server, rebuilds JS + CSS on change
gleam run -m lustre/dev build --minify --no-html # production bundle into dist/
gleam test                                       # gleeunit (route tests in test/personal_test.gleam)
gleam format --check src test                    # CI gate; use `gleam format src test` to fix
```

- `--no-html` keeps the hand-written HTML entrypoints. Deploy copies `index.html` and `log/index.html` into `dist/`, plus `CNAME` and `static/`; replicate those copies if you want to preview a production build locally.
- If the Bun/Tailwind binaries are missing from `.lustre/bin`, run `gleam run -m lustre/dev add` first.
- CI (`.github/workflows/test.yml`) runs `gleam test` then the format check. Deploy (`.github/workflows/deploy.yml`) runs only on pushes to `main`.
- The README is default Gleam template boilerplate; ignore its `gleam run`/`gleam add personal` instructions.

## Structure

- `src/personal.gleam` is the app entrypoint: it owns the only state (`Model`: page, dark mode, mobile menu) and composes the page in `view`. `page_for_path` selects `Home` or `Log` from `window.location.pathname`; navigation is full-page, not client-side. New sections must be wired in there; sections themselves are stateless `view` functions.
- `src/components/timeline.gleam` contains the career content (edit entries there); `career.gleam` renders a single entry, `container.gleam` is the shared card shell.
- `src/components/log.gleam` contains the `/log` entries. Add a new `Post` at the top of `posts()` (newest first); separate paragraphs with a blank line (`\n\n`).
- `src/personal.css` is the Tailwind v4 CSS-first config — there is no `tailwind.config.js`. Palette colors and neumorphic shadows are `@theme` tokens (`bg-mist`/`dark:bg-forest`, `text-leaf-deep`, `shadow-neu`, `shadow-dark-neu`); use them instead of default Tailwind colors. Dark mode is class-based (`@custom-variant dark`), toggled by adding `.dark` to the root wrapper.
- `index.html` and `log/index.html` reference absolute `/personal.js` and `/personal.css`, names derived from the `personal` package in `gleam.toml`. Renaming the package or output requires updating both files.
- JS interop files must sit next to their Gleam module (`src/components/about_ffi.mjs`, declared with `@external(javascript, ...)`); they are not imported normally.
- `about_ffi.mjs` loads the profile photo from `https://albinomn.github.io/site/static/eu.webp` on localhost because the dev server serves an `assets/` directory, not this repo's `static/`. Don't "simplify" it to a relative path without testing the dev server.

## Avoid

- Don't edit generated output in `build/`, `dist/`, or `.lustre/`; they are gitignored and overwritten by builds.
- Don't add sections by only editing a component: they won't appear unless referenced from `personal.gleam`'s `view`.
