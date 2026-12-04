ATools - Android TV / Google TV / YaOS / Salute TV / Fire TV / Android phones
=============================================================================

Runs on the PowerShell built into Windows 10/11 - nothing to install. On first
use it offers to download Google's official ADB tool (portable, ~7 MB).

1. Extract the ZIP to a normal folder (e.g. Documents\ATools).
2. Double-click Start-ATools.cmd, pick a language, then the device type:
     1 Android TV / Google TV     4 Amazon Fire TV
     2 YaOS (Yandex TV)           5 Android smartphone / tablet
     3 Salute TV (Sber)           6 Other TV systems (Tizen, webOS, Roku,
                                    VIDAA) - privacy tips, no app management
   Main menu > [1] Connect > [H] shows how to enable debugging for your type
   (phones: USB cable or Wireless debugging; TVs: over the network).
3. After the first start an "ATools" shortcut with the ATools icon appears in
   this folder - right-click it > Pin to taskbar / Pin to Start.

Main menu
 1  Connect / switch device (network search, IP, pairing code, USB)
 2  Scan for adware, malware, spyware and bloatware + security checks
    (ATools' own lists + the community Universal Android Debloater list)
 3  Installed apps: full list with descriptions, per-app actions, CSV export
 4  Install useful apps downloaded by this PC (no Play Store needed) -
    different lists for TVs and phones
 5  Install an APK / split APKs / .apks / .xapk file from this PC
 F  Send files or whole folders to the device's Downloads folder
 6  Home screen (TVs): ad-free launcher, safe stock-launcher handling
 7  Tweaks: ad-blocking Private DNS, HDMI-CEC (TVs), animations, caches,
    privacy / ad switches checklist for your brand
 M  Microphone: every app that can use it (ON / OFF and why), the voice
    assistant service behind the remote's voice button, when each app last
    used the microphone, per-app allow / block, block-all / allow-all, and
    Android 12+'s system microphone switch, and V = choose the speech
    recognizer other apps use. All changes can be undone (9).
 P  Permissions: camera, location, contacts, files, "display over other
    apps", "install other apps" (+ SMS / calls / phone ID on phones) -
    who has access, allow / block per app or block all
 G  Background activity: stop flagged apps (or any app) running services,
    jobs and auto-start in the background; they still open normally
 N  Internet use: download / upload per app since stats began, flagged
    apps in yellow, restrict or disable from there
 W  (TVs) Why did the TV turn on by itself? Start-up reason and time,
    Android's last wake reason, HDMI-CEC "turn on" commands and which
    device sent them, screen on / off events, apps that wake the TV most
 K  Remote control from the PC keyboard + type text into the TV
    (Latin letters / digits / symbols only - an Android limitation)
 O  Open any app on the device (type text to filter the list)
 8  Backup      9  Undo any change      0  Restore from a backup
    Backups go to backups\<Brand Model> (<serial>)\<YYYY-MM-DD HH-mm-ss>\
    and Restore lists the connected device's own backups first.
 C  ADB command console (advanced). Leave it with exit, Esc on an empty
    line or Ctrl+C; Esc / Ctrl+C also stop a running command (logcat...)
 E  EMERGENCY: no home screen / cannot open Settings
 R  Restart (waits so the changes are saved)  D  Device type  L  Language

Apps that cannot be uninstalled are disabled or removed for the user instead.
When ATools closes - Q, Ctrl+C, the window's X or Windows shutting down -
it stops the adb.exe it started, so nothing keeps running in the background.
Everything ATools changes is logged in changes-log.csv and can be undone.
Languages (18): English, Chinese, Hindi, Spanish, French, Bengali,
Portuguese, Russian, Indonesian, German, Japanese, Turkish, Vietnamese,
Korean, Italian, Polish, Ukrainian, Thai. Yes/no answers accept y/n plus the
chosen language's own words (oui, ja, sim, tak, так, evet, はい, 예, हाँ ...).
Menu letters also work with a Russian or Ukrainian keyboard layout.
Chinese, Japanese, Korean, Hindi, Bengali and Thai text: if letters show as
boxes or "?", use "Start-ATools (Windows Terminal).cmd".
