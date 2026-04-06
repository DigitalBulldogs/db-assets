# ============================================================
# DB Assets GitHub Repo Setup Script
# Run this in Claude Code on Windows
# Creates folder structure + copies all files with correct names
# Target repo: github.com/DigitalBulldogs/db-assets
# ============================================================

# --- CONFIG ---
$repoName = "db-assets"
$githubUser = "DigitalBulldogs"
$baseDir = "$env:USERPROFILE\Downloads\$repoName"

# --- CREATE FOLDER STRUCTURE ---
Write-Host "Creating folder structure..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path "$baseDir\logo\png" | Out-Null
New-Item -ItemType Directory -Force -Path "$baseDir\logo\favicons" | Out-Null
New-Item -ItemType Directory -Force -Path "$baseDir\logo\print" | Out-Null
New-Item -ItemType Directory -Force -Path "$baseDir\fonts" | Out-Null
Write-Host "Folders created at: $baseDir" -ForegroundColor Green

# ============================================================
# INSTRUCTIONS FOR ALAN:
# 1. Download all the files listed below from the claude.ai chat
# 2. Save them all to one folder (e.g. C:\Users\alanr\Downloads\raw-assets\)
# 3. Update the $sourceDir variable below to point to that folder
# 4. Run this script in Claude Code
# ============================================================

$sourceDir = "$env:USERPROFILE\Downloads\raw-assets"

# --- FILE MAPPING: source filename -> destination path ---
$files = @(
    # LOGO PNGs
    @{ src = "DB_Logo_Color_w-out_watermark-01_clear_PNG.png";                    dest = "logo\png\db-logo-primary.png" },
    @{ src = "DB_logo_black_and_white_w-out_watermark-01_clear_png.png";          dest = "logo\png\db-logo-white.png" },
    @{ src = "DIGITAL_BULLDOGS-_r_.jpg";                                           dest = "logo\png\db-logo-horizontal-legacy.jpg" },
    @{ src = "DIGI_R_Circle.png";                                                  dest = "logo\png\db-icon-circle.png" },

    # FAVICONS - Standard
    @{ src = "favicon.ico";                                                        dest = "logo\favicons\favicon.ico" },
    @{ src = "favicon-16x16.png";                                                  dest = "logo\favicons\favicon-16x16.png" },
    @{ src = "favicon-32x32.png";                                                  dest = "logo\favicons\favicon-32x32.png" },
    @{ src = "favicon-96x96.png";                                                  dest = "logo\favicons\favicon-96x96.png" },

    # FAVICONS - Android
    @{ src = "android-icon-36x36.png";                                             dest = "logo\favicons\android-icon-36x36.png" },
    @{ src = "android-icon-48x48.png";                                             dest = "logo\favicons\android-icon-48x48.png" },
    @{ src = "android-icon-72x72.png";                                             dest = "logo\favicons\android-icon-72x72.png" },
    @{ src = "android-icon-96x96.png";                                             dest = "logo\favicons\android-icon-96x96.png" },
    @{ src = "android-icon-144x144.png";                                           dest = "logo\favicons\android-icon-144x144.png" },
    @{ src = "android-icon-192x192.png";                                           dest = "logo\favicons\android-icon-192x192.png" },

    # FAVICONS - Apple
    @{ src = "apple-icon.png";                                                     dest = "logo\favicons\apple-icon.png" },
    @{ src = "apple-icon-57x57.png";                                               dest = "logo\favicons\apple-icon-57x57.png" },
    @{ src = "apple-icon-60x60.png";                                               dest = "logo\favicons\apple-icon-60x60.png" },
    @{ src = "apple-icon-72x72.png";                                               dest = "logo\favicons\apple-icon-72x72.png" },
    @{ src = "apple-icon-76x76.png";                                               dest = "logo\favicons\apple-icon-76x76.png" },
    @{ src = "apple-icon-114x114.png";                                             dest = "logo\favicons\apple-icon-114x114.png" },
    @{ src = "apple-icon-120x120.png";                                             dest = "logo\favicons\apple-icon-120x120.png" },
    @{ src = "apple-icon-144x144.png";                                             dest = "logo\favicons\apple-icon-144x144.png" },
    @{ src = "apple-icon-152x152.png";                                             dest = "logo\favicons\apple-icon-152x152.png" },
    @{ src = "apple-icon-180x180.png";                                             dest = "logo\favicons\apple-icon-180x180.png" },
    @{ src = "apple-icon-precomposed.png";                                         dest = "logo\favicons\apple-icon-precomposed.png" },

    # FAVICONS - Microsoft
    @{ src = "ms-icon-70x70.png";                                                  dest = "logo\favicons\ms-icon-70x70.png" },
    @{ src = "ms-icon-144x144.png";                                                dest = "logo\favicons\ms-icon-144x144.png" },
    @{ src = "ms-icon-150x150.png";                                                dest = "logo\favicons\ms-icon-150x150.png" },
    @{ src = "ms-icon-310x310.png";                                                dest = "logo\favicons\ms-icon-310x310.png" },

    # FAVICONS - Config files
    @{ src = "manifest.json";                                                      dest = "logo\favicons\manifest.json" },
    @{ src = "browserconfig.xml";                                                  dest = "logo\favicons\browserconfig.xml" },

    # PRINT
    @{ src = "DIGITAL_BULLDOGS_embroider_copy-1.pdf";                             dest = "logo\print\db-logo-embroidery.pdf" },

    # FONTS
    @{ src = "HeadlineNEWS.ttf";                                                   dest = "fonts\HeadlineNEWS.ttf" }
)

# --- COPY FILES ---
Write-Host "`nCopying files..." -ForegroundColor Cyan
$success = 0
$missing = 0

foreach ($file in $files) {
    $srcPath = Join-Path $sourceDir $file.src
    $destPath = Join-Path $baseDir $file.dest

    if (Test-Path $srcPath) {
        Copy-Item -Path $srcPath -Destination $destPath -Force
        Write-Host "  OK  $($file.dest)" -ForegroundColor Green
        $success++
    } else {
        Write-Host "  MISSING  $($file.src)" -ForegroundColor Red
        $missing++
    }
}

Write-Host "`n--- SUMMARY ---" -ForegroundColor Cyan
Write-Host "Copied: $success files" -ForegroundColor Green
if ($missing -gt 0) {
    Write-Host "Missing: $missing files (listed above in red)" -ForegroundColor Red
}

# --- INIT GIT REPO AND PUSH ---
Write-Host "`nInitializing Git repo..." -ForegroundColor Cyan
Set-Location $baseDir
git init
git add .
git commit -m "Initial commit: DB brand assets organized"
git branch -M main
git remote add origin "https://github.com/$githubUser/$repoName.git"

Write-Host "`nReady to push. Run this command to push to GitHub:" -ForegroundColor Yellow
Write-Host "  git push -u origin main" -ForegroundColor White
Write-Host "`nRepo will be live at: https://github.com/$githubUser/$repoName" -ForegroundColor Green
