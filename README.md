# Rozio Web plugin for Claude

**The agent-native web.** One interface for Claude to search, explore, and understand the web.

The plugin lives in the [`plugin`](plugin) folder. Its [README](plugin/README.md) covers what Rozio Web does, how to install it and how to sign in.

Install it in Claude Code:

```bash
claude plugin install rozio-web
```

To try it from a local copy of this repository, start Claude Code with the `plugin` folder:

```bash
claude --plugin-dir ./rozio-web-plugin/plugin
```

`.github/workflows/sync-skill.yml` keeps the plugin's skill in step with the one Rozio's server publishes, by opening a pull request whenever it changes.

MIT. See [LICENSE](LICENSE).
