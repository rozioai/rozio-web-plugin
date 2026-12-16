# Rozio Web

**The agent-native web.** One interface for Claude to search, explore, and understand the web.

## Web for agents

Built-in web tools give your agent an incomplete picture. Computer use is slow and expensive.

Rozio Web gives Claude an interface of its own: simple commands to search, navigate and understand the web.

## Fewer tokens. Better results.

Claude Code with Rozio Web, against the same Claude Code with its built-in web tools:

- **4× fewer tokens:** 97k median input tokens per task, down from 389k
- **2.4× faster:** 59 seconds median per task, down from 142
- **93.5% correct:** 10 answers wrong, down from 40
- **1.8× cheaper** per correct answer, Rozio's credits included

Where built-in tools miss the answer, as the share of tasks answered correctly (built-in web tools → Rozio Web):

- **Video:** 26% → 89%
- **Maps:** 45% → 85%
- **Images:** 61% → 94%
- **PDFs:** 76% → 95%

*From Rozio's own web-research benchmark: 155 tasks, Claude Opus 5.5 at medium effort.*

## Find. Explore. Delegate.

Give Claude more than search results. Give it the tools to get the full picture.

- **Search:** find the right sources with 6 search modes: web, news, images, videos, maps and reverse image.
- **Open:** explore pages, PDFs, images and more. Open what matters.
- **Offload:** let Rozio analyse videos and other sources, and keep Claude's context clear.

The plugin also brings the `rozio-web` skill, which teaches Claude how to research with these tools: when to read a source itself and when to offload it, how to search well, how to handle sources that disagree, and how to cite what it found.

## Rozio Web leads on

Points ahead of the next best tool:

- **DeepSearchQA** (deep research questions): +9.8
- **Seal-Hard** (SealQA's hard search questions): +17.1
- **Seal-0** (SealQA's hardest search questions): +18.7
- **WideSearch** (broad information-gathering tasks): +0.9

See all the scores at [rozio.com/web](https://rozio.com/web).

## Get more from your agent. Connect in 2 minutes.

Every Rozio account gets 1,000 free credits every month.

1. **Install.** In Claude Code, run `/plugin`, find **Rozio Web** and install it. On claude.ai, add Rozio Web from Claude's directory; the skill then appears under Customize → Skills.
2. **Sign in.** In Claude Code, run `/mcp`, select `plugin:rozio-web:rozio` and choose to authenticate. Your browser opens Rozio's sign-in page, where you sign in or create an account and approve the connection. No API key is needed.
3. **Ask.** Claude uses Rozio Web on its own when a task needs the web. Try:
   - "Find a quiet café near me with fast wifi"
   - "Which headphones under €100 have the best reviews?"

To call the skill directly, type `/rozio-web:rozio-web` followed by your request.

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

## Credits and pricing

Rozio Web spends credits from your Rozio balance, and every account gets 1,000 free credits every month. Each tool's price is listed at [dash.rozio.com/docs/web/pricing](https://dash.rozio.com/docs/web/pricing). The full documentation is at [dash.rozio.com/docs/web](https://dash.rozio.com/docs/web).

## What the plugin connects to

The plugin runs nothing on your machine. Claude connects to one remote server, `https://api.rozio.com/mcp`, and signs in to it with OAuth. Your searches, the links you ask Claude to read and your questions to offload are sent to that server, which fetches the sources and returns the results.

## AI models

offload's answers are written by third-party AI models, which Rozio reaches through OpenRouter. Rozio chooses the model and may change it over time. Rozio does not let them train on your content. See the [privacy policy](https://rozio.com/privacy).

## Privacy and support

- Privacy policy: [rozio.com/privacy](https://rozio.com/privacy)
- Support: [support@rozio.com](mailto:support@rozio.com)

## About the skill file

`skills/rozio-web/SKILL.md` is a copy of the skill Rozio's server publishes at [api.rozio.com/skills/rozio-web/claude-plugin/SKILL.md](https://api.rozio.com/skills/rozio-web/claude-plugin/SKILL.md). A scheduled GitHub Actions job downloads it and opens a pull request here whenever the published skill changes. The skill is maintained in Rozio's server, so please send suggestions to support@rozio.com rather than as pull requests that edit the file here.

## License

MIT. See [LICENSE](LICENSE). The MIT license covers only the files in this repository. It does not cover the Rozio Web service at api.rozio.com, which is governed by Rozio's [Terms of Service](https://rozio.com/terms).
