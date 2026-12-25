# Vault Memory

![Vault Memory](assets/icon.png)

Search the memories saved in your [Vault Memory](https://vaultmemoryai.com) account from your assistant: past decisions, fixes, what changed in a file, and what was done last in a project. This plugin only reads. It cannot save, change or delete a memory.

It is for people who already use Vault Memory to record their coding sessions and want to ask about that history elsewhere.

## What it adds

- **A remote MCP server**, `https://vaultmemoryai.com/api/mcp`, with read-only tools. You sign in with your Vault Memory account in the browser and approve the `memory:read` permission.
- **One skill**, `recall-memory`, which explains how to find a memory without loading more text than needed.

It has no hooks and no scripts, and it installs nothing on your computer.

## What is sent

What your assistant writes in a tool call (a search text, a project or memory ID, file paths, filters) goes to `vaultmemoryai.com`, which answers with memories of your own account. The plugin does not read your conversation, files or the assistant's own memory. The [privacy policy](https://vaultmemoryai.com/privacy) says who processes the data, and how to export or delete it.

To cut access, revoke the app in **MCP links** in your Vault Memory account.

## Connect without the plugin

In an assistant that accepts remote MCP servers, add a custom connector with the address `https://vaultmemoryai.com/api/mcp`, leave client ID and secret empty, and choose **Connect**. The browser opens the Vault Memory page where you sign in, see the permission and approve it.

## Try it

- "Search my Vault memory for why we moved the job queue to PostgreSQL."
- "What was done last in the Lumen project?"
- "What was already decided about `src/billing/invoice.ts`?"

## Help

- An empty list of projects means the account has no memories yet: this plugin does not create them. The [setup guide](https://vaultmemoryai.com/mcp) shows how to start recording.
- "Authorization expired or revoked": reconnect the server and approve again.
- Anything else: https://vaultmemoryai.com/support

License: [MIT](LICENSE)
