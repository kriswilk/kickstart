if (!(New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))
{
    Write-Output "You need elevated privileges to run this script."
    return
}

$system_packages = @(
    # core
    "7zip.7zip",
    "Git.Git",
    "JesseDuffield.lazygit",
    "AutoHotkey.AutoHotkey",
    "Microsoft.OneDrive",

    # browser
    "Google.Chrome",

    # font
    # "DEVCOM.JetBrainsMonoNerdFont",

    # console
    "Microsoft.PowerShell",

    # suite
    "Microsoft.Office",
    "Adobe.CreativeCloud",
    "TheDocumentFoundation.LibreOffice",
    "TheDocumentFoundation.LibreOffice.HelpPack",

    # networking
    "Famatech.AdvancedIPScanner",
    "tailscale.tailscale",

    # utility
    "Microsoft.PowerToys",
    "Microsoft.Sysinternals",
    "ScooterSoftware.BeyondCompare.5", #....... apply license
    "FineprintSoftware.FinePrint", #........... apply license, icon(s) in wrong start menu
    "den4b.ReNamer", #......................... apply license
    "REALiX.HWiNFO",
    "qBittorrent.qBittorrent",
    "AppWork.JDownloader",
    "Oracle.VirtualBox",
    "Highresolution.X-MouseButtonControl",

    # audio
    "Audacity.Audacity",
    "FlorianHeidenreich.Mp3tag",

    # video
    "VideoLAN.VLC",
    "HandBrake.HandBrake",
    "MoritzBunkus.MKVToolNix",
    "Gyan.FFmpeg",

    # photo/illustration
    "GIMP.GIMP",
    "Inkscape.Inkscape", #..................... icon(s) in wrong start menu
    "KDE.Krita",

    # print/scan
    "Cyanfish.NAPS2",
    "QZIndustries.QZTray",

    # 3d / cad
    "3Dconnexion.3DxWare.10",
    "BlenderFoundation.Blender", #............. icon(s) in wrong start menu
    "FreeCAD.FreeCAD",
    "KiCad.KiCad",
    "Prusa3D.PrusaSlicer",

    # text
    # "calibre.calibre",
    "sinelaw.fresh-editor",
    "KDE.Okular",
    "JohnMacFarlane.Pandoc",

    # programming
    "Microsoft.VisualStudioCode",
    "WerWolv.ImHex",
    
    # storage
    "PowerSoftware.AnyBurn",
    "Rclone.Rclone",
    "Rufus.Rufus",
    "AntibodySoftware.WizTree",
    "CrystalDewWorld.CrystalDiskInfo",
    "CrystalDewWorld.CrystalDiskMark",

    # gaming
    "Valve.Steam",
    "Microsoft.OpenJDK.21" #................... for minecraft / prism launcher
"")

$user_packages = @(
    "AgileBits.1Password",
    "Microsoft.WindowsTerminal",
    "PrismLauncher.PrismLauncher"
"")

$options = "-e", "--silent", "--accept-package-agreements", "--accept-source-agreements"
$ok = 0, -1978335189 # success, or already installed and up to date
$failed = @()

$system_packages | ForEach-Object { if ($_) {
    winget install --scope machine @options --id $_
    if ($LASTEXITCODE -notin $ok) { $failed += $_ }
}}
$user_packages | ForEach-Object { if ($_) {
    winget install --scope user @options --id $_
    if ($LASTEXITCODE -notin $ok) { $failed += $_ }
}}

if ($failed) { Write-Warning "Failed to install: $($failed -join ', ')" }
