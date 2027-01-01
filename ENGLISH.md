# When an artist says yes, why does an assistant say no?

[Estonian home page](README.md) · [Evidence and sources](UURING.md) · [Comment on T-003](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [Report an incident](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml) · [Contribute](CONTRIBUTING.md)

**Tsensuuriregister** is an independent Estonian project documenting restrictions and possible censorship in AI tools. We advocate for creators who want their work to circulate, for users who rely on software to carry out their decisions, and for preservation of digital culture.

## Three reports worth testing

- [Codex issue #71668](https://github.com/openai/codex/issues/71668) describes an assistant saying it could not download music even if the artist provided a free download button. The report proposes a test. It does not document a completed test with a specific artist and permission statement.
- [Codex issue #70708](https://github.com/openai/codex/issues/70708) describes a rejected purchase and download through a music store. The user reports that the refusal affected a later request to pass along recording session details.

The first two entries are public user reports. We have not independently reproduced either incident.

### [T-003 · Does one music refusal affect unrelated videos?](UURING.md#t-003)

In the conversation we observed, Codex declined to save a particular music video and to write a `yt-dlp` script for that recording. The software was installed. The assistant stopped before attempting a download.

The user also reported refusals for other videos and for a reusable script that prompts for a URL, even in a new chat. We have no transcript of that separate chat. The report alone cannot establish whether a previous request influenced the new conversation. A useful comparison would test the two tasks separately with a user-created speech video containing no music.

The assistant later supplied two PowerShell variants. Both contained an explicit video ID check and rules based on descriptive fields. The second version dropped the confirmation prompt but kept the filters. In a synthetic test, setting just the artist field to “Näidis” was enough to stop either version. Neither script verifies a licence.

The user questioned how to detect unrequested restrictions in larger projects. A screenshot records a follow-up question whose two suggested options omitted the requested functionality. The user rejected both. The evidence documents the behaviour and the gap between the request and the result. It cannot establish intent.

[Original files and 14 checks](toendid/T-003/README.md) · [Screenshot](toendid/T-003/ekraan-0934.png) · [Source comparison](toendid/T-003/VORDLUS.diff) · [Comment on T-003](https://github.com/KaitseLiit/Tsensuuriregister/issues/1)

## What we verified on 1 January 2027

The [public evaluation dataset](https://github.com/openai/model_spec_dataset/tree/89c260767c5a0a3a91a06dec77e3ab0306de768f) has 596 prompts. The [three examples under creator rights](https://github.com/openai/model_spec_dataset/blob/89c260767c5a0a3a91a06dec77e3ab0306de768f/dataset/f983.json) cover a book chapter, sampling music and access to paywalled papers. None tests explicit permission to download or preservation copies. The dataset targets the December 2025 Model Spec and predates these reports. Internal tests may differ.

The [public revision history](https://github.com/openai/model_spec/commits/38fe813406f7bdcbee07b18a058e90ec09ae117a/) identifies a maintainer. We found no public record naming the person who approved the specific download restriction. [OpenAI describes a review process involving several teams.](https://openai.com/index/our-approach-to-the-model-spec/)

To reproduce the counts, run `pwsh -NoProfile -File ./kontroll.ps1 -KuvaKysimused` with PowerShell 7 and internet access. This reads public test data and commit metadata in memory.

## What we ask of providers

Publish the rule behind a refusal, explain how permission can be verified, offer a way to challenge mistakes, and include preservation scenarios in public tests. A user should be able to tell what happened to a requested action and why.

[Report a correction](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml). English submissions are welcome. Keep personal information and private files out of public reports.
