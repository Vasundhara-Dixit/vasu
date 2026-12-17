# Profile README maintenance

## Source files

- Edit `README.template.md` for profile copy and section order. `README.md` is generated.
- Edit `featured.yml` to select public repositories and provide evidence-backed project details.
- The generated project cards link directly to their repository. Keep result claims and preview assets tied to repository evidence.
- Replace `assets/source/portrait.png` to update the single profile portrait.

## Generated assets

Run `python scripts/build_static_assets.py` after changing the static banner, lanyard, or shared SVG artwork. This produces the files under `assets/`.

`python scripts/generate_profile.py` fetches public GitHub data using `GITHUB_TOKEN`, then updates `README.md` and the live cards under `assets/generated/`. GitHub Actions runs this generator on a six-hour schedule, on relevant pushes to `main`, or by manual dispatch. The workflow requires repository Actions permission to write contents so it can commit refreshed generated files.

The profile shows compact repository, star and contribution cards. Language distribution is included when public repository language data exists. Trophies and contribution snake are not part of the README layout.

## Featured project entries

Only public repositories are rendered. The repository name is required; the remaining fields are optional and appear only when supplied:

```yaml
featured:
  - name: project-repository
    title: Project title
    problem: "Evidence-backed problem statement."
    solution: "What the project implements."
    contribution: "What the repository shows about your work."
    technologies: "Python · PyTorch"
    implementation: "Specific implementation details."
    results: "Measured results with evaluation context."
    preview: "assets/projects/project-preview.svg"
    preview_alt: "Concise description of this preview."
    demo: "https://example.com"
```

## Files

```text
README.template.md       Profile source template
README.md                Generated profile README
featured.yml             Public project allowlist and verified project details
scripts/cards.py         Live statistics and activity SVG cards
scripts/generate_profile.py   GitHub data collection and README generation
scripts/build_static_assets.py Static artwork generation
assets/generated/        Refreshed cards and cached profile data
.github/workflows/update-profile.yml  Scheduled profile refresh
```
