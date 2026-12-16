# Rozio Web plugin for Claude

**The agent-native web.** One interface for Claude to search, explore, and understand the web.

The plugin lives in the [`plugin`](plugin) folder. Its [README](plugin/README.md) covers what Rozio Web does and what it connects to.

## Install and sign in

In Claude Code, run `/plugin`, find **Rozio Web** and install it, or run:

```bash
claude plugin install rozio-web
```

Then run `/mcp`, select `plugin:rozio-web:rozio` and choose to authenticate. Your browser opens Rozio's sign-in page, where you sign in or create an account and approve the connection. No API key is needed.

On claude.ai, add Rozio Web from Claude's directory; the skill then appears under Customize → Skills.

To call the skill directly in Claude Code, type `/rozio-web:rozio-web` followed by your request.

To try the plugin from a local copy of this repository, start Claude Code with its `plugin` folder:

```bash
claude --plugin-dir ./rozio-web-plugin/plugin
```

## If you set up Rozio by hand before

A plugin's server and skill load under the plugin's own name, so a server or skill you added by hand would load as well, and Claude would see both copies. Remove the old ones before you install the plugin:

```bash
claude mcp remove rozio
rm -rf ~/.claude/skills/rozio-web
```

## The skill file

`plugin/skills/rozio-web/SKILL.md` is a copy of the skill Rozio's server publishes at [api.rozio.com/skills/rozio-web/claude-plugin/SKILL.md](https://api.rozio.com/skills/rozio-web/claude-plugin/SKILL.md). `.github/workflows/sync-skill.yml` downloads it on a schedule and opens a pull request here whenever it changes. The skill is maintained in Rozio's server, so please send suggestions to support@rozio.com rather than as pull requests that edit the file here.

## License

MIT. See [LICENSE](LICENSE).
