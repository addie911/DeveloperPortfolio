# DeveloperPortfolio — Aditya Devgan

**Beginner Developer Ecosystem Portfolio** built for **CSE103** at **K.R. Mangalam University**. This repository collects the Linux, shell-scripting, API and professional-development work completed during the semester.

| | |
|---|---|
| **Student** | Aditya Devgan |
| **Roll No.** | 2601060021 |
| **Course** | CSE103 — Foundations of Computer Science |
| **Section** | C |
| **Batch** | 2026–2029 |
| **University** | K.R. Mangalam University, Gurugram |
| **GitHub** | [@addie911](https://github.com/addie911) |
| **LinkedIn** | [linkedin.com/in/aditya-devgan-538104431](https://www.linkedin.com/in/aditya-devgan-538104431) |
| **Live portfolio** | [addie911.github.io/DeveloperPortfolio](https://addie911.github.io/DeveloperPortfolio/) |

---

## Overview

This portfolio is a single, reproducible record of the developer skills covered in CSE103:

* documenting a Linux workstation and understanding binary representation;
* automating real tasks with Bash (`sysinfo.sh`, `backup.sh`);
* consuming REST APIs with `curl`, `jq` and Python;
* presenting a professional profile through a resume, a learning roadmap, GitHub/LinkedIn, and a static portfolio website.

Every folder below maps to one question of the capstone.

---

## Repository structure

```text
DeveloperPortfolio/
├── Linux/                  # Q1 — CO1: system profile and Linux command outputs
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/           # Q2 — CO2: Bash automation scripts
│   ├── sysinfo.sh
│   ├── backup.sh
│   └── sysinfo_output.txt
├── API/                    # Q3 — CO3: API responses, Python helper and summary
│   ├── github_profile.json
│   ├── github_profile_summary.json
│   ├── sample_posts.json
│   ├── github_api.py
│   └── api_summary.md
├── Portfolio/              # Q4 — CO4: resume, roadmap and profile artefacts
│   ├── resume.pdf
│   ├── learning_roadmap.md
│   ├── github_profile.md
│   └── linkedin_profile.md
├── Screenshots/            # Supporting evidence referenced below
│   ├── backup_demo.png
│   ├── github_profile.png
│   └── linkedin_profile.png
├── index.html              # GitHub Pages portfolio site
├── .gitignore
└── README.md
```

---

## Q1 — Linux commands & system documentation

**Folder:** [`Linux/`](Linux/)

* [`system_profile.md`](Linux/system_profile.md) records the workstation's CPU, RAM, storage, OS and kernel in a two-column table, then works through the binary conversions of `75` and `110101`.
* [`commands_output.txt`](Linux/commands_output.txt) contains the verbatim output of `ls -la ~`, `ps aux | head -10`, `df -h` and `free -h`.

## Q2 — Shell scripting & automation

**Folder:** [`ShellScripts/`](ShellScripts/)

| Script | Purpose | Usage |
|---|---|---|
| [`sysinfo.sh`](ShellScripts/sysinfo.sh) | Prints a formatted system report (CPU, memory, top 3 processes). | `./ShellScripts/sysinfo.sh` |
| [`backup.sh`](ShellScripts/backup.sh) | Creates a timestamped `.tar.gz` backup and appends to a log. | `./ShellScripts/backup.sh <folder>` |

Both scripts have a shebang, an author header, defensive argument checks and are marked executable (`chmod +x`). A sample report is saved in [`sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

## Q3 — GitHub repository & API interaction

**Folder:** [`API/`](API/)

* [`github_profile.json`](API/github_profile.json) — live response from `https://api.github.com/users/addie911`.
* [`sample_posts.json`](API/sample_posts.json) — 100 posts from JSONPlaceholder.
* [`github_api.py`](API/github_api.py) — dependency-free Python client that fetches both resources, prints a field summary and writes the JSON files.
* [`api_summary.md`](API/api_summary.md) — REST API explanation, HTTP status codes and a line-by-line explanation of the `jq` filter.

```bash
curl https://api.github.com/users/addie911 > API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
jq length API/sample_posts.json
python API/github_api.py
```

## Q4 — Developer portfolio & career roadmap

**Folder:** [`Portfolio/`](Portfolio/)

* [`resume.pdf`](Portfolio/resume.pdf) — one-page, ATS-friendly technical resume with education, skills, the DeveloperPortfolio project and LinkedIn/GitHub links.
* [`learning_roadmap.md`](Portfolio/learning_roadmap.md) — semester-wise plan from foundations to a chosen full-stack specialisation, with a certification schedule.
* [`github_profile.md`](Portfolio/github_profile.md) — GitHub profile evidence: the profile README, public repositories and the canonical account fields.
* [`linkedin_profile.md`](Portfolio/linkedin_profile.md) — the exact headline, About text, education, skills and featured-project copy used on the LinkedIn profile, plus its URL.

The public-facing layer is [`index.html`](index.html), deployed with GitHub Pages at
**<https://addie911.github.io/DeveloperPortfolio/>**.

---

## Screenshots

| Evidence | Preview |
|---|---|
| Backup script success (`backup.sh`) | ![Backup demo](Screenshots/backup_demo.png) |
| GitHub profile | ![GitHub profile](Screenshots/github_profile.png) |
| LinkedIn profile | ![LinkedIn profile](Screenshots/linkedin_profile.png) |

> **Note:** the LinkedIn image was captured on 4 December 2026 from the signed-in profile at [linkedin.com/in/aditya-devgan-538104431](https://www.linkedin.com/in/aditya-devgan-538104431); it shows the profile header and the public profile URL. The full headline, About, education and skills copy is documented in [`Portfolio/linkedin_profile.md`](Portfolio/linkedin_profile.md).

---

## Deployment (GitHub Pages)

| Setting | Value |
|---|---|
| Branch | `main` |
| Folder | `/` (repository root) |
| Live URL | <https://addie911.github.io/DeveloperPortfolio/> |

Pages serves `index.html` directly from the repository root, so the resume link (`Portfolio/resume.pdf`) and the Linux/API document links work as relative paths.

---

## Commit history

The work is committed in logical stages (one per question) using Conventional Commit messages. Inspect it with:

```bash
git log --oneline
```

| Prefix | Used for |
|---|---|
| `chore:` | repository scaffold and housekeeping |
| `docs:` | Linux documentation, screenshots, resume, roadmap, profile copy |
| `feat:` | Bash automation scripts and the portfolio website |
| `data:` | API responses and the Python API client |

---

## Author

**Aditya Devgan** · 2601060021 · CSE103 Section C · K.R. Mangalam University
[GitHub](https://github.com/addie911) · [LinkedIn](https://www.linkedin.com/in/aditya-devgan-538104431) · [adityadevgan911rs@gmail.com](mailto:adityadevgan911rs@gmail.com)

> Academic project submitted for CSE103. All command outputs, scripts and screenshots were produced by the author.
