# Vault Memory plugins

Native [Vault Memory](https://vaultmemoryai.com) packages for coding agents. Each one adds the `vault-go` MCP server, the session hooks (capture, and context at the start of a session) and the Vault skills.

[Português](README.pt-BR.md)

This repository holds only generated manifests, hooks and skills. The program is the npm package [`vault-go`](https://www.npmjs.com/package/vault-go), pinned here to `0.52.2`. A scheduled workflow copies each new release from npm, so do not edit the files by hand.

## Use either the plugin or the installer, not both

`bunx --bun vault-go@latest` (the setup wizard) writes the same server and hooks into each client's own settings. With both, a client can list the tools twice, so choose one per client. From 0.50.0 on, `vault-go mcp status` reports a client that has both, except Cursor: it keeps no documented record of installed plugins, so nothing can check its plugin. In Cursor we recommend the setup wizard. To move from the installer to the plugin, first run:

```sh
bunx --bun vault-go@0.52.2 mcp uninstall <client>
```

## Before you start

1. Install [Bun](https://bun.com) 1.3.3 or newer: `curl -fsSL https://bun.com/install | bash`
2. Sign in once: `bunx --bun vault-go@0.52.2 login`

Without Bun the hooks do nothing and say so at the start of a session. On first use they prepare the runtime in the background: capture starts shortly after, and context in the next session.

Hooks run on macOS and Linux. On Windows they are not supported here yet: use the setup wizard, which writes hooks of its own.

## Install and remove

### Claude Code

```sh
claude plugin marketplace add resolveup-cloud/vault-plugins
claude plugin install vault-go@vault-memory
```

```sh
claude plugin uninstall vault-go@vault-memory
claude plugin marketplace remove vault-memory
```

### Codex

```sh
codex plugin marketplace add resolveup-cloud/vault-plugins
codex plugin add vault-go@vault-memory
```

Then open `/hooks` in Codex and approve the hooks. Codex ignores them until you do, and asks again when an update changes them.

```sh
codex plugin remove vault-go@vault-memory
codex plugin marketplace remove vault-memory
```

### GitHub Copilot CLI

```sh
copilot plugin marketplace add resolveup-cloud/vault-plugins
copilot plugin install vault-go@vault-memory
```

```sh
copilot plugin uninstall vault-go@vault-memory
copilot plugin marketplace remove vault-memory
```

### Antigravity

```sh
agy plugin install https://github.com/resolveup-cloud/vault-plugins/tree/main/plugins/antigravity
```

```sh
agy plugin uninstall vault-go
```

### Grok

```sh
grok plugin marketplace add resolveup-cloud/vault-plugins
grok plugin install vault-go --trust
```

`--trust` turns on the hooks and the MCP server.

```sh
grok plugin uninstall vault-go --confirm
grok plugin marketplace remove https://github.com/resolveup-cloud/vault-plugins
```

### Cursor

Sign in to Cursor first, then add the marketplace and install Vault Memory from **Customize**:

```sh
cursor-agent plugin marketplace add https://github.com/resolveup-cloud/vault-plugins
```

```sh
cursor-agent plugin marketplace remove vault-memory
```

### Gemini CLI

```sh
gemini extensions install https://github.com/resolveup-cloud/vault-plugins
```

```sh
gemini extensions uninstall vault-go
```

## Read-only connector

[`plugins/connector`](plugins/connector) is a separate package for app directories: the remote read-only server and one skill, with no hooks and nothing to install. It is not in the marketplaces above. Do not add it to a client that already has `vault-go`: the memory tools would appear twice.

An agent installing the server by itself can follow [llms-install.md](llms-install.md).

## Update

Update the plugin with your client's own command, then refresh the local runtime the hooks use:

```sh
bunx --bun vault-go@0.52.2 local install
```

On macOS this also starts the local panel at login.

## What removing leaves behind

Removing a plugin does not sign you out or delete anything from your account. The local runtime stays in `~/.memvault`. To remove it too:

```sh
bunx --bun vault-go@0.52.2 local uninstall --purge
bunx --bun vault-go@0.52.2 logout
```

## License

[MIT](LICENSE), the same as the npm package.
