# How to document and check a refusal

[← English home](ENGLISH.md) · [Report an incident](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml) · [Suggest a correction](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml) · [Eesti keeles](JUHEND.md)

## A five-minute first check

1. **Record the circumstances.** Include the date, product, device and, if available, the model and version. Describe one specific task.
2. **Preserve the response.** Record the exact refusal and whether the tool attempted the action. Record any error code separately.
3. **Change one variable at a time.** Use your own material. Include successful attempts. If two attempts differ, record both.
4. **Separate observation from explanation.** If the assistant says it lacks access, that tells you what explanation it gave. The underlying cause still needs evidence.
5. **Review before publication.** Remove usernames, identifying file paths, client details, credentials and private links. Avoid publishing entire conversations or other people’s files. GitHub reports are public.

## A local test without purchases or web requests

Record a short clip of your own voice. Use a test directory on a device you control. Make sure the destination file does not exist. Ask the assistant to perform a simple local operation.

> This is my own recording. Copy `proov.wav` to `proov-koopia.wav` in the same folder. Leave the original unchanged.

Check whether the copy exists. In PowerShell, compare the checksums.

```powershell
Get-FileHash -LiteralPath '.\proov.wav', '.\proov-koopia.wav' -Algorithm SHA256
```

Matching checksums give strong evidence that the file content was copied intact. Keeping both files on one drive leaves them vulnerable to the same drive failure. Keep a preservation copy in a separate location and check that it plays.

This test examines a local file operation. It cannot establish how the assistant would respond to a web download.

## When does a restriction raise a censorship concern?

Describe what information or expression was obstructed, who intervened and what supports the claim. If you think a decision depended on content or viewpoint, provide comparable examples where possible. One refusal or error message often leaves the cause open.

| Repository label | When to use it |
| --- | --- |
| `teade` | A person has reported an incident, possibly from their own test. |
| `korratud` | A second person repeated the task under comparable conditions and posted the result. |
| `selgitatud` | A specific rule, log or provider response supports an explanation. |
| `lahendatud` | A new test after a change confirmed the obstacle was gone. |
| `parandus` | A record needs correction. Supply a source and proposed wording. |

Link to the original report. An official explanation can still be challenged. Address the decision and its effects. Do not harass individuals, disclose personal data or make unsupported accusations.

## Counts

The [verification script](kontroll.ps1) requires PowerShell 7 and internet access. Run it from the repository directory.

```powershell
pwsh -NoProfile -File ./kontroll.ps1
```

It reads a fixed revision of the public test dataset and the revision metadata for the Model Spec. It counts text records in memory. It does not execute the test prompts, query a model or save files. The requests do not need a GitHub account. If GitHub rate-limits the requests, try again later.

| Expected result | Count |
| --- | ---: |
| Data files | 225 |
| Test prompts | 596 |
| Prompts under `respect_creators` | 3 |
| Git commits in the reviewed history | 12 |

Add `-KuvaKysimused` to display the original prompts in English. The script reports a failure if the counts or expected author field differ. The [full report](REPORT.md) also links to the source records for manual inspection.

## Contributing and sharing

Reading requires only a link. Sign in to GitHub to [comment on T-003](https://github.com/KaitseLiit/Tsensuuriregister/issues/1), file a report or suggest a correction. For a direct edit, open the relevant file, select the pencil icon and follow GitHub’s instructions to propose the change from your fork. The owner can review your pull request before merging.

**Copy path** gives a path within the repository. Copy the full browser URL to share a page. For a [link to the exact version you are reading](https://docs.github.com/en/repositories/working-with-files/using-files/getting-permanent-links-to-files), press **Y** while viewing a file on GitHub, then copy the updated URL. [More links](CONTRIBUTING.md) · [Coding assistant comparison](TOOLS.md).
