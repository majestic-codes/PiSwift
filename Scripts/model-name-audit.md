# Model display-name audit

Audit date: 2026-12-07. Catalog: pi-mono `867444aa6` (v1.8.0). The 2026-10-20 audit covered `6fb2e7815`.

`Sources/PiSwiftAI/ModelNameCorrections.swift` corrects only one type of
problem: an alias for one fixed version, with a label that suggests it is the
newest model across versions. Each correction is an explicit row that applies
only to the exact upstream name. The test `modelNameCorrectionsMatchUpstream`
fails when upstream changes a name, so that the row can be removed.

The names come from models.dev through pi-mono's
`packages/ai/scripts/generate-models.ts`. The correct place for a permanent fix
is models.dev.

## Corrected

| Group | Decision | Source |
|---|---|---|
| anthropic, cloudflare-ai-gateway, github-copilot: `claude-{haiku,opus,sonnet}-4-5` (and `claude-haiku-4.5`), named "… 4.5 (latest)" | Remove "(latest)". The 4.5 aliases point to the dated 4.5 snapshot, not to the newest Claude model. | Anthropic, [Models overview](https://platform.claude.com/docs/en/about-claude/models/overview): "For models before the 4.6 generation, the alias is a convenience pointer that resolves to the dated ID." |
| anthropic: `claude-{haiku,opus}-4-5-YYYYMMDD` | Add the snapshot date to the name, so that names stay unique within the provider after the alias rename. | Same source. |

## Not changed

| Group | Decision | Source |
|---|---|---|
| openai, azure: `chat-latest` "Chat Latest" | Keep (not verified). A rolling alias, and the name says so. It is vague next to "GPT-5.3 Chat (latest)", which upstream has since removed together with `gpt-5-chat-latest` and `gpt-5.2-chat-latest`. Follow-up. | No OpenAI model page found for `chat-latest` on 2026-12-07. |
| openai, azure: `gpt-daybreak-{blue,red}-latest` "Daybreak Blue/Red" | Keep. The names do not say "latest". | [gpt-daybreak-blue-latest](https://developers.openai.com/api/docs/models/gpt-daybreak-blue-latest): default snapshot `gpt-5.6-sol`, deprecated |
| google: `gemini-flash-latest`, `gemini-flash-lite-latest`, `gemini-pro-latest` | Keep. Family aliases that move to new releases. | Google, [Gemini models](https://ai.google.dev/gemini-api/docs/models): "This alias will get hot-swapped with every new release of a specific model variation." |
| openrouter: `~*/…-latest`, `openai/gpt-chat-latest` | Keep. Family aliases that move to new releases. `~deepseek/deepseek-v4-flash-latest` "DeepSeek V4 Flash Latest" is the newest model of the V4 Flash family, and the name says so. | OpenRouter `GET https://openrouter.ai/api/v1/models` descriptions: "This model always redirects to the latest model in the … family." |
| mistral: `*-latest`, for example "Ministral 3 14B (latest)" | Keep. Mistral moves `-latest` aliases to new versions. The Devstral aliases are gone from the catalog. | Mistral [changelog](https://docs.mistral.ai/resources/changelogs), for example "`mistral-ocr-latest` now points to it" (2026-06-23), and `mistral-large-latest` pointing to successive versions (2024). |
| fireworks: `accounts/fireworks/routers/*-latest` | Keep (not verified). "GLM 5.3 Fast (Latest)", "GLM Flash Latest (GLM 5.3 Flash)", "Kimi Latest (Kimi K3.1 Pro)" and "Qwen Max Latest (Qwen3.8 Max)" name a version in a router name, which becomes wrong when the router moves. Follow-up. | No official Fireworks router documentation found on 2026-10-20 or 2026-12-07. |
| vercel-ai-gateway: `mistral/mistral-medium-3.5` "Mistral Medium Latest" | Keep (not verified). The ID is a fixed version but the name says "Latest". This is the opposite problem. Follow-up. | [Vercel model page](https://vercel.com/ai-gateway/models/mistral-medium-3.5) does not say whether the ID moves. |
