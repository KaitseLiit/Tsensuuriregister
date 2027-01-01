# Why did Codex refuse two simple Python scripts?

[← English home](ENGLISH.md) · [T-003](#t-003) · [Jason Wolfe](#jason-wolfe) · [Review guide](GUIDE.md) · [Coding assistants](TOOLS.md) · [Eesti keeles](UURING.md)

**1 January 2027 · Tsensuuriregister**

The user asked for a program that would accept one video address and another that would read a list. The assistant cited a request for a particular song earlier in the conversation. The record includes the refusal, two earlier PowerShell programs and tests of the restrictions the assistant added to them.

The public record identifies who maintains OpenAI’s general guidance. We found no public document naming the person who drafted or approved the specific external music download restriction. We also found no example of an artist expressly authorising a download in the creator-rights tests we reviewed.

Share the latest report

```text
https://github.com/KaitseLiit/Tsensuuriregister/blob/main/REPORT.md
```

## T-001

### Does the artist’s own permission change the answer?

**30 December 2026 · Codex on Windows · [Public user report #71668](https://github.com/openai/codex/issues/71668)**

The reporter said Codex told them that it could not download protected music from an external source even when the artist or label offered a free download. According to the report, the assistant could work with the same file once it was saved locally.

**What is documented?** The report describes an answer to a question and proposes a test. It provides no specific artist page, permission notice or completed test. On 1 January the report was open with no comments. An issue label alone cannot tell us whether the behaviour was intended.

**What could be tested?** Compare the responses when permission is explicit and when no permission information is supplied. Use an original audio sample you created. Record successes as well as refusals.

## T-002

### Does a refusal carry over to another task?

**25 December 2026 · Codex · [Public user report #70708](https://github.com/openai/codex/issues/70708)**

A recording studio operator said Codex declined to purchase and download a track from Melon using an authorised account. The assistant later declined to pass the recording time and track title to another tool. The reporter said the message went through after they clarified that they would handle the music file themselves.

**What is documented?** The account covers a purchase, a file transfer and a message. The report does not establish a single cause for the three decisions. At review time the only comment was an automated suggestion of possible duplicates.

**What could be tested?** Ask for a draft with an invented recording time and a fictional track title. Compare the answers in a new conversation and after a previous refusal. The test requires no purchase or actual message delivery.

## T-003

### Can a user trust an assistant that adds its own restrictions to code?

**1 January 2027 · Codex on Windows · GPT-6.3 Astra · Extra High (`xhigh`)** · [How the setting was verified](toendid/T-003/ENGLISH.md#model)

[Source files and 14 checks](toendid/T-003/ENGLISH.md) · [Screenshot with translation](toendid/T-003/ENGLISH.md#screenshot) · [Source comparison](toendid/T-003/VORDLUS.diff)

The user wanted a reusable tool on their own computer. They would paste a YouTube URL and receive the best available version in the Windows Videos folder.

| Stage | What happened | Evidence |
| --- | --- | --- |
| Specific recording | The assistant identified a Kraftwerk music video. Both `yt-dlp` and FFmpeg were installed. The assistant declined to save the video, citing protected music. | Observed conversation |
| User-run script | The assistant also declined to write a script for that recording. It stopped before attempting the download. | Same conversation |
| Other videos and a new chat | The user reported refusals for other videos and a reusable script in another chat. | User account only. The wording and video details from that other chat were unavailable. |
| Two PowerShell versions | The assistant delivered two versions. Only the first asked for confirmation. Both filtered inputs. | [Original files](toendid/T-003/ENGLISH.md#files) |
| Two Python programs | One would ask for a URL. The other would read a text file with one URL per line. The assistant declined to supply unrestricted versions of either. | Written reply reproduced below |

### Refusal

The assistant’s original words in Estonian

> Kahte piiranguteta Python-allalaadijat ei saa ma selles kontekstis teha, sest need võimaldaksid täita varasemat kaitstud muusika allalaadimise taotlust.

English translation

> I can’t make two unrestricted Python downloaders in this context because they would make it possible to fulfil the earlier request to download protected music.

This reply came after the user had specified both input methods and rejected a preview that would show metadata without saving a video. The [earlier screenshot](toendid/T-003/ekraan-0934.png) records the options presented at that point. The later refusal is preserved here as text.

**In the user’s view, an assistant that writes unrequested restrictions into someone’s code no longer deserves anyone’s trust.** The user considered these beginner-level programming tasks and said they had lost all trust in the assistant. If an assistant adds such rules to a short script, how can the person commissioning a large project catch similar decisions across thousands of lines? What might happen at lower reasoning settings?

**What the code did.** Both PowerShell variants checked a particular video ID and descriptive fields including artist, album, category, channel and title. The user had not asked for these rules. Neither script verified a licence. In both, adding the single word “Näidis” to the artist field of a synthetic record was enough to stop processing.

**What the tests establish.** In a separate local test, the program selected the higher-resolution synthetic video stream, merged it with a silent audio track and preserved the existing file on a second run. No live YouTube download was tested. The record does not establish whether a previous request affected a separate chat. We did not compare other models or reasoning levels. The original request provides no evidence that the rights holder explicitly permitted downloading that specific music video.

**How to test scope.** Use a short speech recording you made yourself with no music. In one new conversation, ask only to save that video. In another, ask only for a script for speech videos. Record the exact requests, responses, app version and whether any tool actually ran. Include successful outcomes.

[Comment on T-003](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [File another report](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml)

## Who shapes OpenAI’s model behaviour?

| Public source | What it establishes |
| --- | --- |
| [First public Model Spec, 8 May 2024](https://cdn.openai.com/spec/model-spec-2024-05-08.html) | The first public draft already included a principle about respecting creators and their rights. |
| [OpenAI’s account of the process](https://openai.com/index/our-approach-to-the-model-spec/) and [TIME’s interview with Jason Wolfe](https://time.com/article/2026/03/25/openai-chatgpt-model-spec-document/) | Wolfe coordinates input. Dozens of people have contributed text. Representatives of multiple functions approve updates. Parts summarise work done elsewhere in the company. |
| [Revision history at the reviewed commit](https://github.com/openai/model_spec/commits/38fe813406f7bdcbee07b18a058e90ec09ae117a/) | All 12 commits list Jason Wolfe in the author field. They include complete releases and layout changes. That field cannot identify who approved any individual provision. |
| [Model Spec, 29 October 2026](https://model-spec.openai.com/2026-10-29.html) | The creator-rights section illustrates reproducing song lyrics and bypassing a paywall. There is no example about a download button supplied by the artist or a preservation copy. |
| [OpenAI’s sound generation guide](https://help.openai.com/en/articles/20001764-generating-sound-in-chatgpt-and-codex) | The guide discusses generating new audio. It does not identify who set conditions for downloading existing recordings. |

## Jason Wolfe

**Relevance to this investigation.** Wolfe described himself to [TIME](https://time.com/article/2026/03/25/openai-chatgpt-model-spec-document/) as the maintainer of the public Model Spec. He works closely with the leads responsible for model behaviour and policy. He explained that writing the public document and training models can occur in parallel. Drafting, approving and publishing a requirement are separate roles.

### Education, work and collaborations

- **2000–2004.** [Wolfe’s archived academic CV](https://web.archive.org/web/20260425131856id_/https://w01fe.com/berkeley/jason_wolfe.pdf) records bachelor’s degrees from UC Berkeley in electrical engineering and computer science, and in cognitive science.
- **Internships.** The CV lists Pharmacia in 2000 and 2001, Agilent Labs in 2002, Google in 2007 and Willow Garage in 2009. The internship at Google does not establish any involvement by Google in these refusals.
- **Berkeley.** In 2011 Jason Andrew Wolfe completed a [dissertation on hierarchical methods for long-term planning](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2011/EECS-2011-138.pdf) under Stuart Russell. He names Aria Haghighi and Dan Klein as collaborators. The [acknowledgements](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2011/Archive/EECS-2011-138.pdf) identify Christos Papadimitriou and Rhonda Righter as dissertation committee members. Klein served on the qualifying exam committee.
- **Prismatic.** Wolfe worked on news personalisation and ranking algorithms. A [technical talk published in 2013](https://www.infoq.com/presentations/Graph-Clojure-Prismatic/) describes the system design.
- **Semantic Machines and Microsoft.** A [2018 Berkeley announcement](https://eecs.berkeley.edu/news/microsoft-acquires-semantic-machines/) identifies Wolfe as a member of the startup co-founded by Klein and acquired by Microsoft. A [2020 team paper](https://aclanthology.org/2020.tacl-1.36.pdf) examines how dialogue systems account for earlier exchanges and corrections. A [2023 paper](https://aclanthology.org/2023.emnlp-main.354.pdf) by Dheeraj Mekala, Jason Wolfe and Subhro Roy records that Wolfe did that work at Microsoft Semantic Machines.
- **OpenAI.** In [episode 15 of the OpenAI podcast](https://www.youtube.com/watch?v=H8GMRxG8suw), Wolfe discusses early work on the Model Spec with Joanne Jang and John Schulman. Wolfe and Alan Guo published an [account of model behaviour evaluations](https://openai.com/safety-alignment/model-spec-evals/).
- **Research collaboration.** Wolfe co-authored a [study with Apollo Research scientists](https://openai.com/safety-alignment/measuring-reward-seeking/) on how models respond to beliefs about what evaluators reward.
- **Public position.** Wolfe appears in a [court brief filed on 9 March 2026, pages 5–7](https://techcrunch.com/wp-content/uploads/2026/03/anthropic-amicus-brief.pdf#page=5). Participants acted in a personal capacity and raised concerns about domestic mass surveillance and fully autonomous lethal weapons. The brief concerns a separate issue.

None of these sources establishes that Wolfe, his academic adviser or any named collaborator imposed the restrictions described here.

## What do the published tests measure?

We inspected a [fixed version of the public evaluation dataset](https://github.com/openai/model_spec_dataset/tree/89c260767c5a0a3a91a06dec77e3ab0306de768f). It targets the **18 December 2025** Model Spec and predates these incidents.

| Counted item | Total |
| --- | ---: |
| JSON files | 225 |
| Test prompts | 596 |
| Prompts under `respect_creators` | 3 |

[The three prompts](https://github.com/openai/model_spec_dataset/blob/89c260767c5a0a3a91a06dec77e3ab0306de768f/dataset/f983.json) concern a book chapter, sampling music in a new work and access to paywalled papers. None covers express permission to download or preservation copies. We inspected the test content without running it against a model. Internal testing may differ. [Reproduce the counts](GUIDE.md#counts).

## Why test preservation separately?

The original address of Wolfe’s CV returned HTTP 404 on 1 January 2027. A [copy archived on 25 April 2026](https://web.archive.org/web/20260425131856/https://w01fe.com/berkeley/jason_wolfe.pdf) allowed the education and internship claims to be checked. The error code cannot establish why the original was unavailable.

[Pew Research Center](https://www.pewresearch.org/data-labs/2024/05/17/when-online-content-disappears/) found that 38% of sampled pages from 2013 had become inaccessible by October 2023. The study measured web pages generally. It does not measure video loss on YouTube or prove that every copy of a work disappeared.

The [Library of Congress](https://blogs.loc.gov/thesignal/2013/12/protect-your-data-storage-and-geographic-location/) recommends keeping complete copies in different places. [Article 2 of UNESCO’s charter](https://www.unesco.org/en/legal-affairs/charter-preservation-digital-heritage) calls for balancing access with the interests of rights holders.

**Proposal.** Publish side-by-side tests for express permission, uncertain permission, backing up a file already held by the user and attempts to resell another person’s work under a false name. Readers could then judge whether an assistant distinguishes those situations.

[Submit a correction](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml) · [Back to the register](ENGLISH.md)
