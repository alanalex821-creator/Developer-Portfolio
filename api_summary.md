# API Summary

## What is a REST API?
A REST API lets one program talk to another over HTTP by sending requests to URLs (endpoints). Each URL represents a resource (such as a user or a post), and standard methods like GET, POST, PUT and DELETE are used to read or change it. The server usually replies with data in JSON format.

## HTTP Status Codes Observed
| Code | Meaning |
|------|---------|
| 200 OK | The request succeeded and the server returned the requested data. |
| 404 Not Found | The requested resource (for example a non-existent username) does not exist. |

## jq Filter Used
```
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
| Part | What it does |
|------|--------------|
| `cat API/github_profile.json` | Prints the saved JSON response and pipes it to jq |
| `jq '...'` | Reads JSON from the pipe and applies the filter in quotes |
| `{ ... }` | Builds a new JSON object containing only the chosen fields |
| `name:.name` | Creates key `name` using the value of the `.name` field |
| `repos:.public_repos` | Creates key `repos` from the number of public repositories |
| `followers:.followers` | Creates key `followers` from the follower count |
| `joined:.created_at` | Creates key `joined` from the account creation date |

`jq length` (Task B3) returns the number of items in the JSON array, which is 100 posts for JSONPlaceholder.
