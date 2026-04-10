param(
    [string[]]$BuildModes = @('debug'),
    [string[]]$TargetPlatforms = @('android-arm64')
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$workspaceRoot = Split-Path -Parent $PSScriptRoot
$flutterRoot = 'C:\src\flutter'
$engineStampPath = Join-Path $flutterRoot 'bin\cache\engine.stamp'
$repoRoot = Join-Path $workspaceRoot 'android\local_flutter_maven'

if (-not (Test-Path $engineStampPath)) {
    throw "Flutter engine stamp not found at $engineStampPath"
}

$engineStamp = (Get-Content $engineStampPath -Raw).Trim()
$engineVersion = "1.0.0-$engineStamp"

$modeSourceRoots = @{
    debug = @{
        Embedding = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm64\flutter.jar'
        Arm32 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm\flutter.jar'
        Arm64 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm64\flutter.jar'
        X64 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-x64\flutter.jar'
    }
    profile = @{
        Embedding = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm64-profile\flutter.jar'
        Arm32 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm-profile\flutter.jar'
        Arm64 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm64-profile\flutter.jar'
        X64 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-x64-profile\flutter.jar'
    }
    release = @{
        Embedding = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm64-release\flutter.jar'
        Arm32 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm-release\flutter.jar'
        Arm64 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-arm64-release\flutter.jar'
        X64 = Join-Path $flutterRoot 'bin\cache\artifacts\engine\android-x64-release\flutter.jar'
    }
}

$platformArtifacts = @{
    'android-arm' = @{
        Name = 'armeabi_v7a'
        SourceKey = 'Arm32'
    }
    'android-arm64' = @{
        Name = 'arm64_v8a'
        SourceKey = 'Arm64'
    }
    'android-x64' = @{
        Name = 'x86_64'
        SourceKey = 'X64'
    }
}

$artifacts = foreach ($mode in $BuildModes) {
    $normalizedMode = $mode.ToLowerInvariant()
    if (-not $modeSourceRoots.ContainsKey($normalizedMode)) {
        throw "Unsupported build mode '$mode'. Supported modes: debug, profile, release"
    }

    $sources = $modeSourceRoots[$normalizedMode]

    $selectedPlatforms =
        if ($TargetPlatforms.Count -eq 0) {
            @('android-arm', 'android-arm64', 'android-x64')
        } else {
            $TargetPlatforms
        }

    $modeArtifacts = @(
        @{
            Name = "flutter_embedding_$normalizedMode"
            Source = $sources.Embedding
            Mode = 'embedding'
        }
    )

    foreach ($targetPlatform in $selectedPlatforms) {
        if (-not $platformArtifacts.ContainsKey($targetPlatform)) {
            throw "Unsupported target platform '$targetPlatform'. Supported values: android-arm, android-arm64, android-x64"
        }

        $artifactInfo = $platformArtifacts[$targetPlatform]
        $modeArtifacts += @{
            Name = "$($artifactInfo.Name)_$normalizedMode"
            Source = $sources[$artifactInfo.SourceKey]
            Mode = 'abi'
        }
    }

    $modeArtifacts
}

function New-MavenPom {
    param(
        [string]$ArtifactName,
        [string]$Version,
        [string]$PomPath,
        [string]$Mode
    )

    $dependenciesXml =
        if ($Mode -eq 'embedding') {
@"
  <dependencies>
    <dependency>
      <groupId>androidx.lifecycle</groupId>
      <artifactId>lifecycle-common</artifactId>
      <version>2.7.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.lifecycle</groupId>
      <artifactId>lifecycle-common-java8</artifactId>
      <version>2.7.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.lifecycle</groupId>
      <artifactId>lifecycle-process</artifactId>
      <version>2.7.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.lifecycle</groupId>
      <artifactId>lifecycle-runtime</artifactId>
      <version>2.7.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.fragment</groupId>
      <artifactId>fragment</artifactId>
      <version>1.7.1</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.annotation</groupId>
      <artifactId>annotation</artifactId>
      <version>1.8.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.tracing</groupId>
      <artifactId>tracing</artifactId>
      <version>1.2.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.core</groupId>
      <artifactId>core</artifactId>
      <version>1.13.1</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>androidx.window</groupId>
      <artifactId>window-java</artifactId>
      <version>1.2.0</version>
      <scope>compile</scope>
    </dependency>
    <dependency>
      <groupId>com.getkeepsafe.relinker</groupId>
      <artifactId>relinker</artifactId>
      <version>1.4.5</version>
      <scope>compile</scope>
    </dependency>
  </dependencies>
"@
        }
        else {
            ''
        }

    @"
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
  <modelVersion>4.0.0</modelVersion>
  <groupId>io.flutter</groupId>
  <artifactId>$ArtifactName</artifactId>
  <version>$Version</version>
  <packaging>jar</packaging>
  <name>$ArtifactName</name>
$dependenciesXml
</project>
"@ | Set-Content -Path $PomPath -Encoding UTF8
}

function Build-LocalFlutterArtifact {
    param(
        [string]$ArtifactName,
        [string]$SourceJar,
        [string]$Version,
        [string]$Mode
    )

    if (-not (Test-Path $SourceJar)) {
        throw "Flutter engine jar not found at $SourceJar"
    }

    $artifactDir = Join-Path $repoRoot ("io\flutter\$ArtifactName\$Version")
    New-Item -ItemType Directory -Force -Path $artifactDir | Out-Null

    $jarPath = Join-Path $artifactDir "$ArtifactName-$Version.jar"
    $pomPath = Join-Path $artifactDir "$ArtifactName-$Version.pom"

    if (Test-Path $jarPath) {
        Remove-Item -LiteralPath $jarPath -Force
    }

    $includePredicate =
        if ($Mode -eq 'embedding') {
            { param($entryName) -not $entryName.StartsWith('lib/', [System.StringComparison]::Ordinal) }
        }
        elseif ($Mode -eq 'abi') {
            { param($entryName) $entryName.StartsWith('lib/', [System.StringComparison]::Ordinal) }
        }
        else {
            throw "Unsupported artifact mode: $Mode"
        }

    $sourceArchive = [System.IO.Compression.ZipFile]::OpenRead($SourceJar)
    try {
        $targetArchive = [System.IO.Compression.ZipFile]::Open(
            $jarPath,
            [System.IO.Compression.ZipArchiveMode]::Create
        )
        try {
            $includedEntryCount = 0
            foreach ($entry in $sourceArchive.Entries) {
                $entryName = $entry.FullName
                if (-not (& $includePredicate $entryName)) {
                    continue
                }

                $targetEntry = $targetArchive.CreateEntry(
                    $entryName,
                    [System.IO.Compression.CompressionLevel]::Optimal
                )

                if ($entryName.EndsWith('/')) {
                    continue
                }

                $sourceStream = $entry.Open()
                $targetStream = $targetEntry.Open()
                try {
                    $sourceStream.CopyTo($targetStream)
                }
                finally {
                    $targetStream.Dispose()
                    $sourceStream.Dispose()
                }

                $includedEntryCount += 1
            }

            if ($includedEntryCount -eq 0) {
                throw "No files were prepared for $ArtifactName"
            }
        }
        finally {
            $targetArchive.Dispose()
        }
    }
    finally {
        $sourceArchive.Dispose()
    }

    New-MavenPom -ArtifactName $ArtifactName -Version $Version -PomPath $pomPath -Mode $Mode
}

if (Test-Path $repoRoot) {
    Remove-Item -LiteralPath $repoRoot -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $repoRoot | Out-Null

foreach ($artifact in $artifacts) {
    Build-LocalFlutterArtifact `
        -ArtifactName $artifact.Name `
        -SourceJar $artifact.Source `
        -Version $engineVersion `
        -Mode $artifact.Mode
}

Write-Output "Created local Flutter Maven repo at $repoRoot for engine version $engineVersion"
