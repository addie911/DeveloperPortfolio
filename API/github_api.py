#!/usr/bin/env python3
"""Fetch and summarise public API data for the DeveloperPortfolio.

Author : Aditya Devgan
Roll No: 2601060021
Course : CSE103 (CO3)

Usage:
    python API/github_api.py

The script uses only the Python standard library so it runs anywhere:

1. GET https://api.github.com/users/addie911
2. GET https://jsonplaceholder.typicode.com/posts
3. Print a short summary and save both payloads next to this file.
"""

from __future__ import annotations

import json
import urllib.error
import urllib.request
from pathlib import Path

GITHUB_USER = "addie911"
GITHUB_URL = f"https://api.github.com/users/{GITHUB_USER}"
POSTS_URL = "https://jsonplaceholder.typicode.com/posts"
HEADERS = {
    "User-Agent": "aditya-devgan-cse103-portfolio",
    "Accept": "application/vnd.github+json",
}
BASE_DIR = Path(__file__).resolve().parent


def fetch_json(url: str) -> object:
    """Return the decoded JSON body for *url*."""
    request = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(request, timeout=30) as response:
        print(f"GET {url} -> HTTP {response.status}")
        return json.load(response)


def main() -> int:
    try:
        profile = fetch_json(GITHUB_URL)
        posts = fetch_json(POSTS_URL)
    except urllib.error.HTTPError as exc:
        print(f"HTTP error: {exc.code} {exc.reason}")
        return 1
    except urllib.error.URLError as exc:
        print(f"Network error: {exc.reason}")
        return 1

    (BASE_DIR / "github_profile.json").write_text(
        json.dumps(profile, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    (BASE_DIR / "sample_posts.json").write_text(
        json.dumps(posts, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    summary = {
        "name": profile.get("name"),
        "repos": profile.get("public_repos"),
        "followers": profile.get("followers"),
        "joined": profile.get("created_at"),
    }
    (BASE_DIR / "github_profile_summary.json").write_text(
        json.dumps(summary, indent=2) + "\n", encoding="utf-8"
    )

    print("\nGitHub profile summary")
    for key, value in summary.items():
        print(f"  {key:10s}: {value}")
    print(f"\nJSONPlaceholder posts: {len(posts)}")
    print("Saved github_profile.json, sample_posts.json and github_profile_summary.json")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
