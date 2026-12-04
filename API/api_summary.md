# API Interaction — Summary

**Course:** CSE103 · **Question 3 (CO3)** · **Student:** Aditya Devgan (2601060021)

## What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) is a way for two programs to exchange data over HTTP using standard methods such as `GET`, `POST`, `PUT` and `DELETE`. The client sends a request to a URL (an endpoint), and the server replies with a structured representation of a resource — usually JSON — plus an HTTP status code. REST is *stateless*: each request contains everything the server needs, so the server does not have to remember previous requests.

## HTTP status codes observed

| Code | Meaning | Where it appeared |
|---:|---|---|
| **200 OK** | The request succeeded and the response body contains the requested representation. | `GET https://api.github.com/users/addie911` and `GET https://jsonplaceholder.typicode.com/posts` both returned **200**. |
| **404 Not Found** | The server understood the request but no resource exists at that URL. | `GET https://api.github.com/users/definitely-not-a-real-user-xyz-2601060021` returned **404**. |

A `2xx` code means success, `4xx` means the client asked for something invalid or forbidden, and `5xx` means the server failed while handling a valid request.

## The `jq` filter used

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

| Part | What it does |
|---|---|
| `jq` | Command-line JSON processor that reads JSON and applies a filter program. |
| `'{ ... }'` | The outer braces build a **new JSON object** containing only the fields we choose. |
| `name:` | The key (label) that will appear in the output object. |
| `.name` | A JSON path that reads the top-level `name` field of the input document. |
| `.public_repos` | Reads the `public_repos` field (number of public repositories). |
| `.followers` | Reads the `followers` field. |
| `.created_at` | Reads the account-creation timestamp. |

The same filter can be written with a shorthand when the output key should match the input key:

```bash
jq '{name, public_repos, followers, created_at}' API/github_profile.json
```

## Observed result

```json
{
  "name": "Addie",
  "repos": 4,
  "followers": 0,
  "joined": "2026-11-05T16:05:16Z"
}
```

## JSONPlaceholder post count

```bash
cat API/sample_posts.json | jq length
# 100
```

`jq length` returns the number of elements in the top-level array — **100** sample posts.

## Files produced

* `github_profile.json` — raw GitHub user response (33 fields).
* `github_profile_summary.json` — the four fields extracted with `jq`.
* `sample_posts.json` — 100 JSONPlaceholder posts.
* `github_api.py` — a dependency-free Python client that repeats the same workflow.
