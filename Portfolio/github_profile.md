# GitHub Profile — Aditya Devgan

**Profile URL:** <https://github.com/addie911>
**Username:** `addie911`
**Profile README repository:** <https://github.com/addie911/addie911>
**Account created:** 5 November 2026
**Screenshot:** [`Screenshots/github_profile.png`](../Screenshots/github_profile.png)

This page records the GitHub side of the Q4 professional-profile task: what the profile contains, which repositories represent the semester's work, and the exact values used for the public profile fields.

---

## Profile README

GitHub renders a repository named exactly like the username on the profile overview page. The public repository **`addie911/addie911`** holds that README, so a visitor arriving at the profile immediately sees:

| Section | Content |
|---|---|
| Introduction | Name, degree, university, batch and section |
| Skills | Programming, systems, version control, web, APIs and data |
| Featured projects | DeveloperPortfolio, CSE103 Lab 3 and the Aurora capstone |
| Currently working on | DSA practice, Semester 2 preparation and a full-stack project |
| Contact | Portfolio URL, LinkedIn URL and email |

The same README links to every repository listed below, so the profile works as a hub rather than a bare list of repos.

---

## Public repositories

| Repository | What it demonstrates | Main stack |
|---|---|---|
| [`DeveloperPortfolio`](https://github.com/addie911/DeveloperPortfolio) | The CSE103 capstone: Linux documentation, Bash automation, API evidence, resume/roadmap and a deployed portfolio site | Python, Bash, HTML/CSS, GitHub Pages |
| [`addie911`](https://github.com/addie911/addie911) | Profile README shown on the GitHub overview page | Markdown |
| [`lab-LAB3`](https://github.com/addie911/lab-LAB3) | Git collaboration (branches, merges, conflicts) and public-API practice | Git, curl, jq, Python |
| [`capstone`](https://github.com/addie911/capstone) | Aurora data-reliability dashboard with a pytest suite | Python, Streamlit, pandas, pytest |

Each repository has a README, a clear purpose and a commit history written with Conventional Commits.

---

## Canonical profile fields

Use these exact values when editing **GitHub → Settings → Public profile**, so the profile, the resume, LinkedIn and the portfolio site stay consistent:

| Field | Value |
|---|---|
| **Name** | Aditya Devgan |
| **Bio** | B.Tech CSE Student at K.R. Mangalam University \| Python \| Linux \| Git |
| **Company** | K.R. Mangalam University |
| **Location** | Gurugram, Haryana, India |
| **Website** | https://addie911.github.io/DeveloperPortfolio/ |
| **Email** | adityadevgan911rs@gmail.com |
| **Profile photo** | Clear, professional headshot on a plain background |

> If any of these fields is still blank or shows a nickname, update it in the GitHub web UI — the stored API credential used for repository automation does not carry the `user` scope needed to edit account-level profile fields.

---

## How the profile was verified

```bash
# Public profile data
curl -s https://api.github.com/users/addie911 | jq '{login, name, public_repos, html_url}'

# Profile README source
curl -s https://raw.githubusercontent.com/addie911/addie911/main/README.md
```

The raw API response is saved in [`API/github_profile.json`](../API/github_profile.json), and the rendered profile was captured in [`Screenshots/github_profile.png`](../Screenshots/github_profile.png).
