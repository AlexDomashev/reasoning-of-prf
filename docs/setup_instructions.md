# Setup & Integration Instructions

This document describes how to explore the Reasoning of PRF knowledge product using different consumption methods, from direct Cypher queries to AI-assisted natural language exploration.

Each option is independently usable and operates on the same portable Relate knowledge graphs without modification or conversion.

The methods are presented in order of increasing setup complexity.

**The model is the product. Applications are consumption mechanisms.**

## Option 1 — Relate CLI

Directly query the knowledge product using Cypher without a database server or additional application.

### 1. Install Relate

Follow the official [Relate installation instructions](https://relatedb.ai/docs/get-started/install/).

The project was developed and validated using Relate v1.5.0.

Open PowerShell and verify the installation:

```powershell
relate --version
```

### 2. Obtain the Knowledge Product

Clone or download this repository and navigate to its `relate/` directory containing the following files:

- `prf.rl` — Combined PRF proposal and PPR sample knowledge graph.
- `ppr.rl` — Standalone PPR sample knowledge graph.

### 3. Execute a Validation Query

```powershell
relate --database .\prf.rl --read-only "MATCH (n) RETURN count(n)"
```

Expected result:

```json
{"count(n)":78}
```

The same command can be executed against `ppr.rl` by changing the database filename.

### 4. Explore Further

Use Cypher queries to explore the nodes, relationships, and properties of either knowledge graph.

Reference: [Relate CLI Documentation](https://relatedb.ai/docs/reference/cli/).

## Option 2 — Relate + Neo4j Desktop

Explore and visualize the knowledge product using Neo4j Desktop through the native Relate Bolt interface without importing or converting the graph.

### 1. Install Required Tools

- [Relate](https://relatedb.ai/docs/get-started/install/)
- [Neo4j Desktop](https://neo4j.com/docs/desktop/current/installation/)

The integration was validated using Relate v1.5.0 and Neo4j Desktop 2.3.3.0.

### 2. Obtain the Knowledge Product

Clone or download this repository and navigate to its `relate/` directory.

### 3. Start Relate Bolt Server

Open PowerShell and execute:

```powershell
relate serve --database .\prf.rl --bolt 7689 --read-only --bolt-identity Neo4j/5.26.0
```

- Ensure port `7689` is available or select another available port.
- Obtain the generated authentication token from the server startup output.
- Keep the PowerShell window open while using Neo4j Desktop.

### 4. Configure Neo4j Desktop Connection

Open Neo4j Desktop and add a new remote connection using the following parameters:

| Parameter | Value |
| :--- | :--- |
| Connection name | Relate PRF |
| Connection URI | `bolt://127.0.0.1:7689` |
| Username | `relate` |
| Password | Generated authentication token |

Connect to the instance and open the Query tool.

### 5. Execute a Validation Query

```cypher
MATCH (n)
RETURN n
```

Expected result: a graph visualization containing 78 nodes.

### 6. Explore Further

Use Cypher queries and native graph visualization capabilities to explore the knowledge product.

To explore the standalone PPR sample, restart the Relate server using `ppr.rl` instead of `prf.rl`.

### References

- [Relate — Serve a Store over Bolt](https://relatedb.ai/docs/guides/serve/bolt/)
- [Neo4j Desktop — Connections](https://neo4j.com/docs/desktop/current/operations/connections/)

## Option 3 — Relate + Claude Desktop MCP

Explore the knowledge product using natural language through Claude Desktop and the native Relate Model Context Protocol (MCP) integration.

### 1. Install Required Tools

- [Relate](https://relatedb.ai/docs/get-started/install/)
- [Claude Desktop](https://claude.com/download)

The integration was validated using Relate v1.5.0 and Claude Desktop with Sonnet 5.5 - Medium.
Claude Desktop uses the user's own Anthropic account (Free Plan supported). No separate API key or paid subscription is required for the demonstrated integration.

### 2. Obtain the Knowledge Product

Clone or download this repository and identify the absolute paths to `prf.rl` and `ppr.rl` in its `relate/` directory.

### 3. Configure Claude Desktop MCP Integration

Open Claude Desktop and navigate to:

Settings → Desktop app → Extensions → Manage → Edit config

Add the following MCP server definitions to `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "relate-prf": {
      "command": "C:\\Tools\\Relate\\relate.exe",
      "args": [
        "serve",
        "--mcp",
        "stdio",
        "--database",
        "C:\\Projects\\reasoning-of-prf\\relate\\prf.rl",
        "--read-only"
      ]
    },
    "relate-ppr": {
      "command": "C:\\Tools\\Relate\\relate.exe",
      "args": [
        "serve",
        "--mcp",
        "stdio",
        "--database",
        "C:\\Projects\\reasoning-of-prf\\relate\\ppr.rl",
        "--read-only"
      ]
    }
  }
}
```

- Replace the example paths with the actual absolute paths on your system.
- Preserve existing MCP server definitions, if any.
- Save the configuration file.
- Fully exit and restart Claude Desktop.
- Verify that both MCP servers are running and their tools are available.

Claude Desktop starts the Relate MCP servers automatically. No separate server startup is required.

### 4. Execute a Validation Question

Start a new conversation and submit:

> Using only the relate-prf knowledge graph, explain the purpose of the Reasoning of PRF project and the relationship between PPR and PRF.

Expected result: a grounded explanation of the project purpose, PPR as a structured professional knowledge product, and PRF as a proposed open standard for professional knowledge exchange.

### 5. Explore Further

Continue exploring the project reasoning and synthetic professional profile through natural language questions.

Use `relate-prf` to explore the combined knowledge graph or `relate-ppr` to explore the standalone professional profile.

Additional example questions are available in the repository's `evaluation/` directory.

### References

- [Relate — Connect over MCP](https://relatedb.ai/docs/guides/agents/connect-over-mcp/)
- [Relate — MCP Server](https://relatedb.ai/docs/reference/server/mcp/)
- [Claude Desktop — Getting Started with Local MCP Servers](https://support.claude.com/en/articles/10949351-getting-started-with-local-mcp-servers-on-claude-desktop)
