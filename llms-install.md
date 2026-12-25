# Installing the Vault Memory MCP server

Instructions for a coding agent that installs this server for a person. The server is the npm package `vault-go`; it runs on the person's computer over stdio.

## 1. Check Bun

Run `bun --version`. It must be 1.3.3 or newer. If it is missing, ask the person before installing it from https://bun.com.

## 2. Add the server

Add this entry to the client's MCP settings and keep the other servers as they are. In Cline the file is `cline_mcp_settings.json`.

```json
{
  "mcpServers": {
    "vault-go": {
      "command": "bunx",
      "args": ["--bun", "vault-go@0.52.1", "serve"],
      "env": { "VAULT_GO_TOOLS_DEFAULT": "lean" }
    }
  }
}
```

No API key goes in this file.

## 3. Sign in

Ask the person to run this in their own terminal. It opens the browser, and they need a Vault Memory account:

```sh
bunx --bun vault-go@0.52.1 login
```

Never ask for the password, a token or a recovery phrase.

## 4. Check

Reconnect the server and call `vault_go_projects`. A list, even an empty one, means it works. If it fails, run:

```sh
bunx --bun vault-go@0.52.1 doctor
```

"Session expired" means step 3 has to be repeated. More help: https://vaultmemoryai.com/support
