# Profile README — setup, operation and recovery

The README is **generated**. Edit `README.template.md` and `featured.yml`, never `README.md` alone
(the next refresh would overwrite it).

## What is static, what is live
| | Files | Rebuilt by |
|---|---|---|
| Static art | `assets/banner*.svg`, `assets/lanyard*.svg` | `python scripts/build_static_assets.py` (only when the design or photo changes) |
| Live data | `assets/generated/*`, `README.md`, Selected work, snake | GitHub Actions (below) |
| Native text | About, Focus & toolkit, interests, contact, quote | `README.template.md` |

Headings, fields, toolkit, buttons and footer are now plain Markdown. Their old SVGs are kept in
`assets/archive/v1/` for rollback and are not referenced.

## One-time GitHub setup
1. Repository must be public and named exactly `Vasundhara-Dixit/Vasundhara-Dixit`.
2. **Settings → Actions → General → Workflow permissions → Read and write permissions → Save.**
3. If the repo restricts which actions may run, allow `Platane/snk/*` and `crazy-max/ghaction-github-pages`.
4. **Actions tab → "Generate contribution snake" → Run workflow.** Wait for green. This creates the `output` branch.
5. **Actions tab → "Update profile" → Run workflow.** It regenerates the cards and README, and picks up the snake.
6. Pin the two projects on your profile (Profile → Customize your pins).

Until step 4 succeeds the README shows a plain "contribution graph" link instead of the snake — never a broken image.

## Things only you can confirm (nothing is invented)
- **LinkedIn:** set `linkedin:` in `featured.yml` when you want it public.
- **Project wording:** the two sentences in `featured.yml` are factual but short — edit them.
- **Evidence links / metrics:** add `evidence:` links in `featured.yml` once you have checked them.
  The LAYA README reports F1 89.45% / accuracy 89.50%; they are deliberately **not** shown until you confirm dataset scope and reproducibility.
- **RAG-Document-Application README** currently repeats the profile text. Replace it with a project-specific README.

## Changing the design later
Tokens live in `scripts/common.py` (`THEMES`). Layout: `banner.py` (hero), `lanyard.py` (identity card),
`cards.py` (data cards), `README.template.md` (page). Then run `pip install -r requirements-static.txt`
and `python scripts/build_static_assets.py`, then `python scripts/generate_profile.py`.

## Local preview / preflight

Before committing, run:

```
python scripts/preview_profile.py --open
```

This builds an isolated preview from `assets/generated/data.json`, shows it in your browser, and prints
preflight issues and notes in the terminal. It does not call GitHub or overwrite `README.md` or the
generated cards. The browser uses GitHub Markdown styling and a Markdown renderer from public CDNs, so
those two presentation details need an internet connection. `assets/generated/data.json` keeps the
preview content itself local. Stop the server with Ctrl+C.

To run only the checks and exit with a nonzero status when an issue is found:

```
python scripts/preview_profile.py --check
```

To refresh the saved GitHub data, then inspect the result, run the generator first (requires network):

```
python scripts/generate_profile.py
python scripts/preview_profile.py --open
```

Rendering only from the saved data remains available:

```
python scripts/generate_profile.py --data-file assets/generated/data.json   # no network needed for the cards
```
Missing assets, unresolved tokens or API failures abort **without touching any file**.

## Rollback
`git revert` the redesign commit, or restore `assets/archive/v1/*` and the old template, then re-run
"Update profile". Last-good `assets/generated/featured.json` keeps Selected work alive if GitHub is unreachable.

## Files at a glance
```
README.template.md        page source (edit this)          featured.yml   projects + settings
scripts/common.py         design tokens                    scripts/banner.py     hero
scripts/lanyard.py        identity card + QR               scripts/cards.py      data cards
scripts/generate_profile.py  data -> cards + README        scripts/build_static_assets.py  static art
.github/workflows/update-profile.yml   refresh every 6 h   .github/workflows/snake.yml    daily snake
```
