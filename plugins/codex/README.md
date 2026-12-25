# Vault Memory for Codex

![Vault Memory](assets/icon.png)

Persistent memory for Codex. This plugin saves what happens in your coding sessions to your own [Vault Memory](https://vaultmemoryai.com) account and brings the relevant part back: context at the start of a session, and search whenever you ask what was decided, changed or fixed before.

You need a Vault Memory account and [Bun](https://bun.com) 1.3.3 or newer. Hooks run on macOS and Linux.

## What it adds

- **MCP server `vault-go`**: the npm package `vault-go`, pinned to `0.52.1`, started with `bunx` on your computer. It searches, opens, saves and deletes memories in your account.
- **Session hooks**: `scripts/vault-hook.sh` runs at the session events listed in `hooks/hooks.json`. On first use it installs the pinned `vault-go` runtime in `~/.memvault`, in the background.
- **Skills**: instructions for searching memory and for common coding routines.

## What leaves your computer

The hooks send your prompts, the use of tools and the end of each session to `https://vaultmemoryai.com/api`, where summaries are generated and stored in your account. Known secret formats are removed before sending; that filter is heuristic, so do not paste credentials. Text inside `<private>` tags is not stored. `bunx` downloads the pinned package from the npm registry.

Nothing is sent before you sign in. The [privacy policy](https://vaultmemoryai.com/privacy) says who processes the data, and how to export or delete it.

## Install

```sh
codex plugin marketplace add resolveup-cloud/vault-plugins
codex plugin add vault-go@vault-memory
```

Then open `/hooks` in Codex and approve the hooks. Codex ignores them until you do, and asks again when an update changes them.

Then sign in once:

```sh
bunx --bun vault-go@0.52.1 login
```

## Try it

- "What did we decide about the database schema last week?"
- "What changed in `src/auth.ts` before today, and why?"
- "Remember that staging deploys only run from the release branch."

## Remove

```sh
codex plugin remove vault-go@vault-memory
codex plugin marketplace remove vault-memory
```

This does not delete anything from your account. To remove the local runtime too, run `bunx --bun vault-go@0.52.1 local uninstall --purge`.

## Help

`bunx --bun vault-go@0.52.1 doctor` checks the installation. Support: https://vaultmemoryai.com/support

License: [MIT](LICENSE)
