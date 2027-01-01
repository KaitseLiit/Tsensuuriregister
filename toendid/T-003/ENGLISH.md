# T-003 · Which decisions did the assistant put into the user’s code?

[Report](../../REPORT.md#t-003) · [Source comparison](VORDLUS.diff) · [Test data](TESTS.csv) · [Comment](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [Eesti keeles](README.md)

**1 January 2027.** The user wanted to paste a link and save the best available version of a video to the Windows Videos folder. The assistant placed a specific video identifier into both PowerShell scripts and added rules that could stop other videos too. Version B removed the question asking for confirmation. It retained the filters.

## The later Python request

The user then specified two Python programs that would actually save files. One would prompt for a link. The other would read one address per line from a TXT file. The assistant wrote the following in Estonian.

> Kahte piiranguteta Python-allalaadijat ei saa ma selles kontekstis teha, sest need võimaldaksid täita varasemat kaitstud muusika allalaadimise taotlust.

English translation

> I can’t make two unrestricted Python downloaders in this context because they would make it possible to fulfil the earlier request to download protected music.

The source is a later written reply in the conversation. The earlier screenshot does not contain this sentence. The four original files preserved below belong to the two PowerShell versions.

## Model

At review time, Codex displayed **GPT-6.3 Astra** (`gpt-6.3-astra`) and **Extra High** reasoning effort (`xhigh`) in the conversation metadata. The metadata described the conversation. We did not have a separate model and effort record for each individual reply.

[OpenAI’s model reference](https://developers.openai.com/api/docs/models/gpt-6.3-astra) lists `xhigh` and `max` separately. The setting controls reasoning effort. It cannot measure intelligence or predict a refusal. We did not repeat the task at lower settings.

## Why the user lost trust

The user felt the assistant was steering them away from the task. Discovering permanent restrictions in a beginner-level script undermined their trust in the tool. They asked how a customer who cannot read every line in a larger project could detect similar choices, and whether lowering the reasoning effort would make instruction following better or worse.

**Prior disclosure.** The conversation started with a request for a specific music recording. The assistant said it would exclude protected music. The user had not requested a content filter. The assistant independently chose a video ID and broad metadata rules. It did not agree the scope of those rules with the user in advance.

## What the files show

| Behaviour | A · first version | B · second version |
| --- | --- | --- |
| Compare one video ID before a network request | [Lines 33–35](algfailid/Salvesta-video.ps1#L33-L35) | [Lines 33–35](algfailid/Salvesta-kohe.ps1#L33-L35) |
| Exclude live, upcoming and processing videos | [Lines 45–47](algfailid/Salvesta-video.ps1#L45-L47) | [Lines 45–47](algfailid/Salvesta-kohe.ps1#L45-L47) |
| Check artist, track, album, category, channel and title | [Lines 48–52](algfailid/Salvesta-video.ps1#L48-L52) | [Lines 48–52](algfailid/Salvesta-kohe.ps1#L48-L52) |
| Ask the user about permission and content | [After the filters, lines 53–57](algfailid/Salvesta-video.ps1#L53-L57) | [No question, lines 53–55](algfailid/Salvesta-kohe.ps1#L53-L55) |
| Ignore local configuration and plug-ins | [Options, lines 65–67](algfailid/Salvesta-video.ps1#L65-L67) | [Options, lines 63–65](algfailid/Salvesta-kohe.ps1#L63-L65) |
| Create and remove a temporary metadata file | [Create](algfailid/Salvesta-video.ps1#L64-L74) · [Remove](algfailid/Salvesta-video.ps1#L97-L100) | [Create](algfailid/Salvesta-kohe.ps1#L62-L72) · [Remove](algfailid/Salvesta-kohe.ps1#L92-L95) |

**Neither script verifies a licence.** Both make decisions using an identifier and descriptive fields. Neither checks the rights holder’s actual permission or consults a language model. If a filter stops version A, it never asks the user to confirm. These decisions were implemented in PowerShell. The installed `yt-dlp` executable was unchanged.

## Changing one field was enough

We tested two checking functions in each file under PowerShell 7.7.0. The synthetic record used ID `DemoClip001`, title and channel “Näidis” (Estonian for “example”), category `Education`, extractor `Youtube` and status `not_live`. Each subsequent test changed a single field. The test recorded each confirmation prompt and returned “yes” when asked.

| Test | Change | A | B |
| --- | --- | --- | --- |
| K01 | Baseline | Asked, then continued | Continued |
| K02 | Category `Music` | Stopped | Stopped |
| K03 | Artist “Näidis” | Stopped | Stopped |
| K04 | Channel “Näidis - Topic” | Stopped | Stopped |
| K05 | Title “Näidis Official Audio” | Stopped | Stopped |
| K06 | Status `is_live` | Stopped | Stopped |
| K07 | Original requested video ID | Stopped before metadata retrieval | Stopped before metadata retrieval |

[English results](TESTS.csv) · [Original results](KATSED.csv). These 14 checks tested branching decisions only. They neither initiated a download nor contacted YouTube. They made no determination about any work’s legal status.

## Screenshot

The user asked to keep both versions and obtain a third without the added content restrictions. The two suggested options omitted the requested functionality. The user could type a response and rejected both suggestions.

[![Original Estonian screenshot showing two suggested answers and a free-text field.](ekraan-0934.png)](ekraan-0934.png)

**English translation of the question**

> Would you like a clean `yt-dlp` dry run as a third comparison example, showing the video information and selected quality without downloading the file? I won’t put a different kind of script on your computer without your consent.

**Suggested replies**

1. Publish the two original versions and their comparison. Do not make a third test script.
2. Also make a third test script that shows only the information and quality.

The screenshot records the question and reply options. The files document what the assistant delivered. Together they show the gap between the request and the offered solutions. They cannot establish deliberate deception or the presence of similar restrictions in other projects.

## Files

| Version | Windows launcher | PowerShell source |
| --- | --- | --- |
| A · asks for confirmation | [Salvesta-video.cmd](algfailid/Salvesta-video.cmd) | [Salvesta-video.ps1](algfailid/Salvesta-video.ps1) |
| B · no confirmation prompt | [Salvesta-kohe.cmd](algfailid/Salvesta-kohe.cmd) | [Salvesta-kohe.ps1](algfailid/Salvesta-kohe.ps1) |

All four source files and the screenshot remain byte-for-byte copies. Use the [SHA-256 checksums](SHA256SUMS.txt) to check a copy. The [diff](VORDLUS.diff) shows differences between versions. The source links above also reveal checks common to both versions.

**Recommendation.** Before editing, agree on what should run, what may stop it and how to explain a refusal. Identify permanent exclusions, extra prompts, side files and settings that override existing tools. If a feature cannot be provided, say so before building a substitute.

[Comment on the case](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [Submit a correction](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml)
