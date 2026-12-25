# Plugins do Vault Memory

Pacotes nativos do [Vault Memory](https://vaultmemoryai.com) para agentes de código. Cada um adiciona o servidor MCP `vault-go`, os hooks de sessão (captura, e contexto no início da sessão) e as skills do Vault.

[English](README.md)

Este repositório tem só manifestos, hooks e skills gerados. O programa é o pacote npm [`vault-go`](https://www.npmjs.com/package/vault-go), fixado aqui em `0.52.1`. Um workflow agendado copia cada versão nova do npm; por isso, não edite os arquivos à mão.

## Use o plugin ou o instalador, não os dois

`bunx --bun vault-go@latest` (o assistente de instalação) grava o mesmo servidor e os mesmos hooks na configuração de cada cliente. Com os dois, um cliente pode listar as ferramentas em dobro. Por isso, escolha um por cliente. A partir da 0.50.0, `vault-go mcp status` avisa quando um cliente tem os dois, menos no Cursor: ele não registra os plugins instalados em arquivo documentado, e nada consegue verificar o plugin dele. No Cursor, recomendamos o assistente de instalação. Para trocar o instalador pelo plugin, rode antes:

```sh
bunx --bun vault-go@0.52.1 mcp uninstall <cliente>
```

## Antes de começar

1. Instale o [Bun](https://bun.com) 1.3.3 ou mais novo: `curl -fsSL https://bun.com/install | bash`
2. Entre na conta uma vez: `bunx --bun vault-go@0.52.1 login`

Sem o Bun, os hooks não fazem nada e avisam no início da sessão. No primeiro uso, eles preparam o runtime em segundo plano: a captura começa em instantes, e o contexto, na sessão seguinte.

Os hooks funcionam no macOS e no Linux. No Windows ainda não há suporte por aqui: use o assistente de instalação, que grava os próprios hooks.

## Instalar e remover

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

Depois abra `/hooks` no Codex e aprove os hooks. O Codex os ignora até lá, e pede de novo quando uma atualização os muda.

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

`--trust` liga os hooks e o servidor MCP.

```sh
grok plugin uninstall vault-go --confirm
grok plugin marketplace remove https://github.com/resolveup-cloud/vault-plugins
```

### Cursor

Entre na conta do Cursor, adicione o marketplace e instale o Vault Memory em **Customize**:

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

## Conector só de leitura

[`plugins/connector`](plugins/connector) é um pacote separado para diretórios de aplicativos: o servidor remoto só de leitura e uma skill, sem hooks e sem nada para instalar. Ele não está nos marketplaces acima. Não o adicione a um cliente que já tem o `vault-go`: as ferramentas de memória apareceriam em dobro.

Um agente que instala o servidor sozinho pode seguir [llms-install.md](llms-install.md).

## Atualizar

Atualize o plugin com o comando do seu cliente e depois renove o runtime local que os hooks usam:

```sh
bunx --bun vault-go@0.52.1 local install
```

No macOS isso também abre o painel local no login.

## O que fica depois de remover

Remover um plugin não encerra a sessão nem apaga nada da sua conta. O runtime local continua em `~/.memvault`. Para tirá-lo também:

```sh
bunx --bun vault-go@0.52.1 local uninstall --purge
bunx --bun vault-go@0.52.1 logout
```

## Licença

[MIT](LICENSE), a mesma do pacote npm.
