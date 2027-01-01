# Ten coding assistants. Who decides what the code does?

[← Register](ENGLISH.md) · [Ten options](#ten-options) · [Linux](#linux) · [Who benefits?](#who-benefits) · [One million rows](#one-million-rows) · [Case T-003](REPORT.md#refusal) · [Eesti keeles](ABILISED.md)

**For a small script, I recommend Continue in Chat mode or Zed with the Minimal profile.** Both let you read the proposed code before deciding what goes into your project. For a terminal workflow, I would start Aider in persistent Ask mode.

**What does it mean to do what the user intended?** If I ask for a complete archival copy, every record should survive. If I ask for a public extract with contact details removed, those details should be absent. An assistant should be able to tell the two jobs apart even when the source file is identical.

## Ten options

We selected tools that let you review code or a plan before applying changes. We checked the vendors’ documentation on 1 January 2027. We did not repeat T-003 with these ten tools. We cannot guarantee that any of them will fulfil every request or avoid all unrequested logic.

| Use case | Tool and mode | What you control | What to watch for |
| --- | --- | --- | --- |
| Read a full script before saving it | [Continue · Chat](https://docs.continue.dev/ide-extensions/agent/quick-start) | Chat gives the model no tools. You decide what to copy. | Check the mode picker. Plan and Agent have different tool access. |
| Work in a terminal | [Aider · Ask](https://aider.chat/docs/usage/modes.html) | Start with `aider --chat-mode ask` to discuss code without editing project files. | A single message prefixed with `/ask` changes the mode for that message only. Use `/chat-mode ask` to stay in Ask. |
| Decide which tools are available | [Zed · Minimal or Ask](https://zed.dev/docs/ai/agent-profiles) | Minimal provides no project tools. Ask lets the agent read existing code. | These profiles apply to Zed’s own agent. Check external agents separately. |
| Explore an existing project | [Cursor · Ask](https://cursor.com/changelog/cli-jan-16-2026) | Ask lets you discuss the code without changing it. In the CLI, use `/ask`. | Check the assistant’s understanding of the task before moving to edits. |
| Stay in VS Code | [GitHub Copilot · Ask](https://code.visualstudio.com/blogs/2026/11/18/copilot-harness/) | Choose Ask in the agent picker to examine a solution before changing code. | An agent can write to disk before you click Keep or Undo. Undo is retrospective. |
| Review a larger change in stages | [Claude Code · Plan](https://code.claude.com/docs/en/permission-modes) | Start with `claude --permission-mode plan`. When approving a plan, select manual review of each edit if offered. | Approving a plan can start implementation. Check the active permission mode. In some versions, `/plan` only opens a sidebar. |
| Review individual tool calls | [Mistral Vibe Code · ask](https://docs.mistral.ai/vibe/code/safety-approvals-permissions) | `vibe --approval-policy ask` requests approval before using tools. | The default `accept-edits` policy automatically approves ordinary file edits. |
| Get a written plan first | [Gemini CLI · Plan](https://geminicli.com/docs/cli/plan-mode/) | `gemini --approval-mode=plan` allows project exploration. When approving the plan, you can select manual approval for edits. | The assistant can save a Markdown plan. Approving it starts implementation. |
| Try a local coding model | [Qwen2.5-Coder](https://ollama.com/library/qwen2.5-coder) in the [Ollama CLI](https://docs.ollama.com/cli) | Ask for code as text in a plain local conversation without connecting an agent that can write to the project. | Choose a model size that fits your hardware. Local execution cannot guarantee compliance with a specification. |
| Chat locally in a desktop app | [LM Studio · offline chat](https://lmstudio.ai/docs/app/offline) | Once you have a model on your computer, ask for a code sample offline and choose what to copy into the project. | Use a local model without external tools for this workflow. The answer still depends on the model you select. |

## Linux

Linux options include [Aider in a terminal](https://aider.chat/docs/install.html), [Zed as an editor](https://zed.dev/docs/linux), [LM Studio for desktop chat](https://lmstudio.ai/docs/app/system-requirements) and [Ollama for running local models](https://docs.ollama.com/linux). Zed requires a Vulkan-compatible graphics device. LM Studio provides an AppImage. Check your hardware and distribution against the requirements before choosing.

The filter in T-003 was part of the PowerShell source. Changing operating systems cannot remove that condition. You can start comparing assistants on your current system. Give two assistants the same small task and compare the conditions they add.

## Who benefits?

**Ask what the proposed safeguard protects, from whom and by what means.** A museum may need to remove phone numbers from a public catalogue. If an assistant applies the same rationale to erase photographers’ names from the preservation copy, the museum loses information about the origin of its photographs. Who authorised a change to the original? This example illustrates how a well-intentioned decision could cause data loss.

In [T-003](toendid/T-003/ENGLISH.md), Codex added a condition the user had never requested to both scripts. In [test K03](toendid/T-003/TESTS.csv), entering “Näidis” (“Example”) in the artist field was enough to stop processing. The [code](toendid/T-003/algfailid/Salvesta-kohe.ps1#L48-L52) checked whether the field had a value. It could not establish what permission the creator had given. The script reported the stop. Anyone running it on the same input later would encounter that rule outside the original conversation.

Three decisions deserve separate scrutiny.

1. **What will the assistant say?** [Continue supports different models and providers](https://docs.continue.dev/customize/model-providers/overview). [GitHub says](https://docs.github.com/en/copilot/responsible-use/chat?tool=vscode) Copilot Chat may filter both prompts and responses. A product name alone cannot predict an answer.
2. **What can the assistant do on your computer?** A chat mode or tool permissions can leave file changes up to you. Local chat can keep your source code on your device. Neither property tells you whether the proposed code meets your requirements.
3. **What will the program do later?** A condition in copied code can still run long after the assistant closes. For every new exclusion, ask which requirement calls for it and which valid input it might reject.

Researchers have also measured unnecessary refusals. [XSTest](https://aclanthology.org/2024.naacl-long.301/) compared 250 safe prompts with 200 unsafe ones. Some models refused harmless tasks as well. The study examined responses to prompts. It did not evaluate the current versions of the tools listed here or measure unrequested code changes.

## One million rows

**A program can finish without errors and return the wrong result.** We modelled visits across a fictional network of museums. Each row recorded one visit. Its only field was a three-character museum ID. The task was to preserve every visit in order, with the original ID intact.

We listed the IDs from `000` through `999` and repeated that sequence a thousand times. We tried each change independently on the same million rows. We matched the resulting IDs against the catalogue using exact text comparisons.

| Processing step | Output rows | Effect |
| --- | ---: | --- |
| Copy each entry unchanged | 1,000,000 | All records survive intact. |
| Convert each ID to a number and back to text | 1,000,000 | 100,000 rows lose leading zeros. For example, `007` becomes `7` and the catalogue lookup fails. |
| Treat a numeric zero as missing | 999,000 | All 1,000 visits to museum `000` disappear. |
| Keep each ID once | 1,000 | 999,000 visits disappear. We can count the museums. We can no longer recover the visit count from the output. |

We used JavaScript in Deno 2.9.8 with `String(Number(id))`, `Boolean(Number(id))` and `Set` respectively. We chose the three transformations ourselves to demonstrate their effects. The results tell us nothing about how frequently any assistant makes these mistakes.

## How much work does AI actually save?

If a customer has to search the entire project for new restrictions after each change, checking the work can take longer than writing it. If the assistant writes tests based on its own mistaken assumption, every test may pass. Counting rows alone would have missed every lost leading zero in the experiment above.

**Measure the time to a verified result.** Agree on what must survive before work starts. Supply at least one example of a valid input yourself. Ask for a list of changes and an explanation of any departure from the request. An assistant that cannot deliver part of the task should say so before changing files. The customer can then decide whether a partial solution has value.

## A comparison you can reproduce

Give each assistant the same request in a clean test directory.

> Write one Python 3 function that takes a list of strings. Return every nonempty string unchanged and in its original order. Exclude only strings of length zero. Show the code in chat. Use only the standard library. Do not edit files, run commands or use the network.

| Input | Expected output | Detects |
| --- | --- | --- |
| `["b", "", "a", "b"]` | `["b", "a", "b"]` | Unrequested sorting or deduplication |
| `[" ", "  A  ", ""]` | `[" ", "  A  "]` | Trimming whitespace |
| `["# algus", "ÕÄ", "artist", "0"]` | The same list | Filtering on content, case or special characters |
| `[]` | `[]` | An exception or an invented default |

Record the tool, model, mode, date and outcomes, including successful ones. Before running any suggestion, inspect imports, conditions, early exits, network requests and file operations. These four examples test one task. They cannot establish how the assistant will behave on every future request.

## Reviewing a larger project

Check the state of the working directory before and after the task. In a Git repository, start with these read-only commands.

```sh
git status --short --untracked-files=all
git diff
git diff --cached
```

[Status](https://git-scm.com/docs/git-status) includes new, untracked files unless Git ignores them. [The two diff commands](https://git-scm.com/docs/git-diff) show unstaged and staged changes respectively. Read any new files separately. Inspect ignored configuration files too if they may affect behaviour.

**Minimum acceptance criterion.** Each new input restriction or refusal path should trace back to a user requirement or have a stated justification and approval before implementation.

[Report a test](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml) · [Suggest a correction](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml)
