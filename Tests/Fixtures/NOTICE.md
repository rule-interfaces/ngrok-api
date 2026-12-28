# Notice

`openapi.json` in this folder is ngrok's description of the ngrok API, copied from
https://github.com/ngrok/ngrok-openapi at commit `ac00ed32b7f30bdc70eae6a2ed9accc59bbf99da` (committed
21 December 2026), where it is named `ngrok.json`. It was copied on 28 December 2026; it was then the newest
version there. It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged from that commit,
Copyright 2021 ngrok, Inc.

The file was renamed and not otherwise changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. The source for what a request holds and
for the types is ngrok's own Go client, https://github.com/ngrok/ngrok-api-go at commit
`1e938d4` (committed 18 December 2026).

| Correction | Source |
|---|---|
| The 23 `PUT` calls of the edges send the settings alone, not an object with the ids and a member `module` | `edge_modules/*/client.go`, which sends `arg.Module` |
| A body holds none of the parts of its address, such as `id` or `edge_id`; where nothing is left it is `{}` | `*/client.go`, which empties them before it sends the body |
| `add`, `headers`, `labels`, `critical_options` and `extensions` map text to text, `backends` of a weighted backend maps an id to a weight | `datatypes.go` |
| A moment is a date and time of RFC 3339 | the description's own words for the field; `retries_at`, `started_at` of a tunnel session and `expires_at` of a new access token state it in no words and follow their neighbours |

`x-lists` is no correction: it names the calls that give a page `list`.
