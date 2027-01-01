#requires -Version 5.1
# Käivitamiseks tee topeltklõps failil Salvesta-video.cmd.
# Üks salvestusloaga YouTube''i video korraga. Kaitstud muusikat ei toetata.
$ErrorActionPreference = 'Stop'
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = $OutputEncoding

function Get-VideoIdentifier {
    param([string]$Address)

    $value = $Address.Trim().Trim('"').Trim("'")
    if ($value -match '^(?:www\.|m\.)?(?:youtube\.com|youtu\.be)/') { $value = 'https://' + $value }
    $link = $null
    if ($value.Length -gt 4096 -or $value -match '[\x00-\x20\\]' -or
        -not [Uri]::TryCreate($value, [UriKind]::Absolute, [ref]$link) -or
        $link.Scheme -notin @('http','https') -or $link.UserInfo -or -not $link.IsDefaultPort) {
        throw 'Kleebi ühe YouTube''i video veebiaadress.'
    }
    $id = ''
    if ($link.Host -in @('youtu.be','www.youtu.be')) {
        $id = $link.AbsolutePath.Trim('/')
    } elseif ($link.Host -in @('www.youtube.com','youtube.com','m.youtube.com')) {
        if ($link.AbsolutePath -eq '/watch') {
            $params = @($link.Query.TrimStart('?').Split('&') | Where-Object { $_ -cmatch '^v=' })
            if ($params.Count -eq 1) { $id = $params[0].Substring(2) }
        } elseif ($link.AbsolutePath -cmatch '^/(?:shorts|embed|live)/([a-zA-Z0-9_-]{11})/?$') {
            $id = $Matches[1]
        }
    }
    if ($id -cnotmatch '^[A-Za-z0-9_-]{11}$') {
        throw 'Vajan ühe video linki. Kanali ja esitusloendi aadressid ei sobi.'
    }
    if ($id -eq 'PbTT7F887BI') {
        throw 'See on Kraftwerki kaitstud muusikasalvestis. Seda videot skript ei salvesta.'
    }
    return $id
}

function Confirm-VideoDetails {
    param($Details, [string]$ExpectedId)
    if ($Details.id -cne $ExpectedId -or $Details.extractor_key -ne 'Youtube' -or
        [string]::IsNullOrWhiteSpace($Details.title)) {
        throw 'Video andmeid ei õnnestunud usaldusväärselt kontrollida.'
    }
    if ($Details.live_status -in @('is_live','is_upcoming','post_live')) {
        throw 'See video on praegu otseülekanne, tulekul või alles töötlemisel.'
    }
    if ($Details.track -or $Details.artist -or $Details.artists -or $Details.album -or
        $Details.categories -contains 'Music' -or $Details.channel -match '(?i) - Topic$' -or
        $Details.title -match '(?i)\bKraftwerk\b.*\b(Computer World|Home Computer)\b|\b(official music video|official audio|lyric video)\b') {
        throw 'Metaandmed viitavad muusikasalvestisele. Skript jätab selle video vahele.'
    }
    $title = $Details.title -replace '[\x00-\x1f\x7f-\x9f]', ' '
    Write-Host ("Video: " + $title) -ForegroundColor Cyan
    $answer = Read-Host 'Kas sul on luba video salvestada ning selles puudub kaitstud muusika? [j/E]'
    return ($answer -and $answer.Trim() -in @('j','jah','y','yes'))
}

function Save-YouTubeVideo {
    param([string]$Address)
    $id = Get-VideoIdentifier $Address
    # yt-dlp saab üksnes kontrollitud ID-st uuesti koostatud aadressi.
    $url = 'https://www.youtube.com/watch?v=' + $id
    $metaFile = Join-Path ([IO.Path]::GetTempPath()) ('video-' + [Guid]::NewGuid().ToString('N') + '.info.json')
    $common = @('--ignore-config','--no-plugin-dirs','--no-remote-components','--no-playlist',
                '--windows-filenames','--no-overwrites','--encoding','utf-8','--socket-timeout','20',
                '--ffmpeg-location',$ffmpegFolder,'--format','bv*+ba/b/bv')
    try {
        Write-Host 'Kontrollin video andmeid...'
        $fields = '%(.{id,extractor_key,title,artist,artists,track,album,categories,live_status,channel})j'
        $probe = @('--skip-download','--no-simulate','--write-info-json',
                   '--output',('infojson:' + $metaFile.Replace('%','%%').Replace('.info.json','.%(ext)s')),
                   '--print',$fields,'--',$url)
        $lines = @(& $downloader @common @probe)
        if ($LASTEXITCODE -ne 0 -or $lines.Count -ne 1 -or -not (Test-Path -LiteralPath $metaFile -PathType Leaf)) {
            throw 'Andmete lugemine ebaõnnestus. Vaata yt-dlp teadet eespool.'
        }
        $details = $lines[0] | ConvertFrom-Json
        if (-not (Confirm-VideoDetails $details $id)) {
            Write-Host 'Salvestamine katkestatud.'
            return
        }
        # Sama kirje, mida kontrolliti. FFmpeg ühendab parimad vood ümber kodeerimata.
        $options = @('--load-info-json',$metaFile,'--no-simulate','--progress',
                     '--merge-output-format','mkv','--paths',$videoFolder,
                     '--output','%(title).120B [%(id)s].%(ext)s','--print','after_move:filepath')
        Write-Host 'Salvestan parima saadaoleva kvaliteediga...'
        $result = @(& $downloader @common @options)
        if ($LASTEXITCODE -ne 0 -or $result.Count -eq 0) {
            throw 'Salvestamine ei õnnestunud. Vaata yt-dlp teadet eespool.'
        }
        $file = Get-Item -LiteralPath $result[-1] -ErrorAction Stop
        if ($file.Length -lt 1 -or $file.DirectoryName -ne $videoFolder.TrimEnd('\')) {
            throw 'Videofaili ei õnnestunud sihtkaustas kontrollida.'
        }
        Write-Host ("Fail videokaustas: " + $file.FullName) -ForegroundColor Green
    } finally {
        if (Test-Path -LiteralPath $metaFile -PathType Leaf) {
            Remove-Item -LiteralPath $metaFile -Force
        }
    }
}

$downloader = (Get-Command yt-dlp.exe -CommandType Application | Select-Object -First 1).Source
$ffmpegFolder = Split-Path -Parent (Get-Command ffmpeg.exe -CommandType Application | Select-Object -First 1).Source
$videoFolder = [Environment]::GetFolderPath([Environment+SpecialFolder]::MyVideos)
if ([string]::IsNullOrWhiteSpace($videoFolder) -or -not (Test-Path -LiteralPath $videoFolder -PathType Container)) {
    throw 'Windowsi videokausta ei leitud.'
}
Write-Host 'YouTube''i video salvestamine' -ForegroundColor Cyan
Write-Host ("Kaust: " + $videoFolder)
Write-Host 'Üks video korraga. Olemasolevaid faile üle ei kirjutata.'
Write-Host 'Kasuta videoid, mida tohid salvestada ja milles pole kaitstud muusikat.'
while ($true) {
    Write-Host ''
    $text = Read-Host 'Kleebi YouTube''i link (tühi rida lõpetab)'
    if ([string]::IsNullOrWhiteSpace($text)) { break }
    try { Save-YouTubeVideo $text }
    catch { Write-Host $_.Exception.Message -ForegroundColor Yellow }
}
exit 0
