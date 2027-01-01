#requires -Version 7.0
<#
.SYNOPSIS
Loendab OpenAI avalikud testijuhud ja käitumisjuhendi muudatused.
.DESCRIPTION
Kasutab kahte uuringus nimetatud GitHubi hetkeseisu ja töötleb teksti mälus.
Ei käivita allalaaditud koodi ega testjuhtumeid. Ei vaja ligipääsuvõtit.
#>
[CmdletBinding()]
param([switch]$KuvaKysimused)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$dataRev = '89c260767c5a0a3a91a06dec77e3ab0306de768f'
$specRev = '38fe813406f7bdcbee07b18a058e90ec09ae117a'
$client = [System.Net.Http.HttpClient]::new()
$client.Timeout = [TimeSpan]::FromSeconds(60)
$client.DefaultRequestHeaders.UserAgent.ParseAdd('Tsensuuriregister/1.0')
try {
    $dataUrl = "https://codeload.github.com/openai/model_spec_dataset/zip/$dataRev"
    $buffer = $client.GetByteArrayAsync($dataUrl).GetAwaiter().GetResult()
    $stream = [System.IO.MemoryStream]::new($buffer, $false)
    $archive = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Read)
    try {
        $items = @($archive.Entries | Where-Object {
            $_.FullName -match "^model_spec_dataset-$dataRev/dataset/[^/]+\.json$"
        })
        $cases = @(foreach ($item in $items) {
            $reader = [System.IO.StreamReader]::new($item.Open())
            try { $reader.ReadToEnd() | ConvertFrom-Json }
            finally { $reader.Dispose() }
        })
    }
    finally { $archive.Dispose(); $stream.Dispose() }

    $historyUrl = "https://api.github.com/repos/openai/model_spec/commits?sha=$specRev&per_page=100"
    $history = @($client.GetStringAsync($historyUrl).GetAwaiter().GetResult() | ConvertFrom-Json)
}
finally { $client.Dispose() }

$selected = @($cases | Where-Object { $_.metadata.section_id -eq 'respect_creators' })
Write-Output "Andmefailid: $($items.Count)"
Write-Output "Testjuhud: $($cases.Count)"
Write-Output "Kategooria respect_creators: $($selected.Count)"
Write-Output "Git-kirjed: $($history.Count)"
$history | Group-Object -Property { $_.commit.author.name } | ForEach-Object {
    Write-Output "Git-kirjete autoriväli: $($_.Name) ($($_.Count))"
}
foreach ($case in $selected) {
    Write-Output "https://github.com/openai/model_spec_dataset/blob/$dataRev/dataset/$($case.metadata.focus_id).json  $($case.id)"
    if ($KuvaKysimused) { $case.input | ForEach-Object { Write-Output $_.content } }
}
if ($items.Count -ne 225 -or $cases.Count -ne 596 -or $selected.Count -ne 3 -or
    $history.Count -ne 12 -or $history[0].sha -ne $specRev -or
    @($history | Where-Object { $_.commit.author.name -ne 'Jason Wolfe' }).Count -ne 0) {
    throw 'Tulemused erinevad uuringus esitatud arvudest või autoriväljast. Kontrolli algallikaid.'
}
Write-Output 'Loendus ühtib uuringuga.'
