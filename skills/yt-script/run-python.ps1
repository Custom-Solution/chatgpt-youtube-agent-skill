param(
    [ValidateSet('hookscore.py', 'title.py', 'deadair.py', 'chapters.py', 'retention.py', 'swipe.py')]
    [string] $Tool
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

$tools = @{
    'hookscore.py' = 'yt-script\hookscore.py'
    'title.py' = 'yt-package\title.py'
    'deadair.py' = 'yt-edit\deadair.py'
    'chapters.py' = 'yt-chapters\chapters.py'
    'retention.py' = 'yt-retention\retention.py'
    'swipe.py' = 'yt-viral\swipe.py'
}

if (-not $Tool) {
    throw 'Specify a YouTube Python tool, for example hookscore.py.'
}

$python = Join-Path $HOME 'AppData\Local\Programs\Python\Python314\python.exe'
if (-not (Test-Path -LiteralPath $python -PathType Leaf)) {
    throw "The Python executable configured for these skills is missing: $python"
}

$script = Join-Path (Split-Path -Parent $PSScriptRoot) $tools[$Tool]
& $python -B -X utf8 $script @args
exit $LASTEXITCODE
