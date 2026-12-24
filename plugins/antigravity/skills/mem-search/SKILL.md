---
name: mem-search
description: Use when the user asks about previous sessions, past work, whether something was already solved, or needs Vault Memory search across observations.
user-invocable: true
---
<!-- Managed by vault-go -->

# Memory Search

Search Vault Memory across sessions. Always filter before fetching full records.

## Layered workflow

1. Compact index: `vault_go_search_index` with a focused query and a bounded limit.
2. Nearby context: `vault_go_timeline` around selected memory IDs, or with a query when no ID is known.
3. Full records: `vault_go_observations` only for the IDs still needed.
4. Raw tool I/O: `vault_go_tool_uses` only when a summary omitted the exact command, diff or response.

Use `vault_go_workflow` when the client should be reminded of this order. Do not start at `vault_go_observations` or `vault_go_tool_uses`.

Vault identifiers are UUIDs. Use only the vault_go_* tools above.

## Examples

```
vault_go_search_index query="authentication" limit=20
vault_go_timeline query="authentication" depthBefore=3 depthAfter=3
vault_go_observations ids=["<uuid>"]
vault_go_tool_uses ids=["<tool-use-id>"]
```
