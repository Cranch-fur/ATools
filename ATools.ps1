#requires -Version 5.1
<#
    ATools - Android TV / Google TV / YaOS / Salute TV / Fire TV / Android phones
    Works with Android TV and Google TV sets and boxes, YaOS (Yandex TV), Salute TV (Sber),
    Amazon Fire TV, and Android smartphones / tablets (Samsung, Xiaomi, Realme / OPPO,
    Vivo, Tecno / Infinix / itel...). For Tizen / webOS / Roku / VIDAA it explains the
    privacy settings, because those systems cannot be managed from a PC.

    - Connects over the network (ADB), finds the TV automatically
    - Scans for adware, malware, spyware and bloatware (+ security checks)
    - Full list of installed apps with descriptions, and per-app actions
    - Installs useful apps downloaded directly by this PC (no Play Store)
    - Installs APK / split APK / APKS / XAPK files
    - Sends files and folders from the PC to the TV's Downloads folder
    - Replaces the home screen and can disable the stock one safely
    - Ad-blocking Private DNS, HDMI-CEC wake control, animations, cache
    - Backup, undo of every change, emergency recovery, ADB console
    - English / Espanol / Chinese / Russian

    Start it with Start-ATools.cmd (double-click).
#>


$Script:Strings = @{}
$Script:Strings['en'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'; 'yn.no' = '[y/N]'; 'yn.invalid' = 'Please answer y or n.'
'key.invalid' = 'Choose one of:'; 'pause' = 'Press Enter to continue'; 'choice' = 'Your choice'; 'back' = 'Back'
'cancelled' = 'Cancelled.'; 'invalid.number' = 'Invalid number.'; 'continue.anyway' = 'Continue anyway?'; 'installed' = 'installed'
'downloading' = 'Downloading...'; 'download.failed' = 'Download failed:'; 'report.saved' = 'Saved to: {0}'; 'log.fail' = 'Could not write the change log.'
'tv.refused' = 'The TV refused:'; 'bye' = 'Disconnected. For security you can switch "USB debugging" off on the TV again (Settings > System > Developer options).'
'start.reconnect' = 'Reconnecting to the last TV ({0})...'

'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB is Google''s official tool for talking to Android devices. It is a portable folder (about 7 MB) unpacked next to this program - nothing is installed on Windows. By downloading it you accept Google''s Platform-Tools licence.'
'adb.download' = 'Download it now?'; 'adb.needed' = 'ADB is required for this action.'; 'adb.notfound' = 'adb.exe was not found after unpacking.'
'adb.ready' = 'ADB is ready.'; 'adb.sigok' = 'adb.exe signature is valid ({0}).'; 'adb.signo' = 'Could not verify adb.exe''s signature ({0}).'

'find.nolan' = 'No home network adapter found (only VPN / virtual adapters). Type the TV''s IP address instead.'
'find.scanning' = 'Searching for Android devices on {0} ...'
'find.none' = 'No TV found. Check that "USB debugging" is on and the TV is on the same network, or type its IP address.'
'find.found' = 'Found:'; 'find.pick' = 'Number to connect to (Enter = 1)'

'conn.title' = 'Connect to a TV'
'conn.last' = 'Connect to the last TV ({0})'; 'conn.search' = 'Search my network automatically'; 'conn.typeip' = 'Type the TV''s IP address'
'conn.pair' = 'Pair with a code ("Wireless debugging", newer firmware)'; 'conn.usb' = 'Device connected with a USB cable'; 'conn.help' = 'How do I enable debugging on the TV?'
'conn.ipprompt' = 'IP address (e.g. 192.168.1.23 or 192.168.1.23:5555)'; 'conn.connecting' = 'Connecting to {0} ...'
'conn.unreachable' = 'Could not reach the TV at that address.'; 'conn.unreachable.hint' = 'Check the IP address, that the TV is on, and that debugging is enabled. "Wireless debugging" uses a different port - use the search or the pairing option.'
'conn.lookattv' = 'Look at the TV: a box "Allow USB debugging?" should appear.'; 'conn.allow' = 'Tick "Always allow from this computer" and choose Allow. Waiting up to 2 minutes...'
'conn.notauth' = 'The TV did not authorise this PC.'; 'conn.notauth.hint' = 'If no box appeared, switch debugging off and on again on the TV and retry.'
'conn.ok' = 'Connected to {0}.'; 'conn.lost' = 'Connection to the TV was lost - reconnecting...'; 'usb.none' = 'No USB device found.'
'pair.explain' = 'On the TV: Developer options > Wireless debugging > "Pair device with pairing code". It shows an IP:port and a 6-digit code.'
'pair.hostport' = 'IP:port shown in the pairing box'; 'pair.code' = '6-digit code'; 'pair.ok' = 'Paired.'
'pair.next' = 'Now use the IP:port shown on the main Wireless debugging screen (a different port).'; 'pair.connectport' = 'IP:port of the main Wireless debugging screen'
'pair.fail' = 'Pairing failed. Codes expire quickly - open the pairing box again and retry.'

'help.title' = 'Enabling debugging (one time)'
'help.1' = '1. Settings > System > About (or Device Preferences > About). Press OK 7 times on "Build" / "Android TV OS build" until it says you are a developer.'
'help.2' = '2. Settings > System > Developer options: switch on "USB debugging". On many TVs this also allows network connections on port 5555.'
'help.3' = '3. If there is "Wireless debugging" instead, switch it on and use the pairing option.'
'help.4' = '4. Find the TV''s IP: Settings > Network & Internet > your network. If you cannot open Settings, look in your router''s list of connected devices.'
'help.5' = '5. The PC and the TV must be on the same home network. VPN apps on the PC may block local connections - allow LAN access or pause them.'
'help.6' = '6. The first connection shows "Allow USB debugging?" on the TV: tick "Always allow" and choose Allow.'
'help.7' = 'When finished you can switch debugging off again - that is the safest choice.'

'main.connected' = 'Connected: {0}  ({1})  Android {2}'; 'main.notconnected' = 'Not connected to a TV yet - choose [1], or any action and you will be asked.'
'main.connect' = 'Connect to a TV / switch TV'; 'main.scan' = 'Scan for adware, malware and bloatware'
'main.list' = 'Installed apps - full list with descriptions (manage apps)'; 'main.install' = 'Install useful apps (downloaded by this PC, no Play Store)'
'main.apk' = 'Install an APK / APKS / XAPK file from this PC'; 'main.home' = 'Home screen: replace the launcher / disable the stock one'
'main.tweaks' = 'Tweaks: ad-blocking DNS, HDMI-CEC wake, animations, cache'; 'main.backup' = 'Backup of app states and settings'
'main.undo' = 'Undo changes made by this program'; 'main.restore' = 'Restore app states from a backup'
'main.console' = 'ADB command console (advanced)'; 'main.emergency' = 'EMERGENCY: no home screen / cannot open Settings'
'main.reboot' = 'Restart the TV'; 'main.lang' = 'Language'; 'main.quit' = 'Quit'
'reboot.confirm' = 'Restart the TV now?'; 'reboot.done' = 'The TV is restarting. Wait about a minute before the next action.'

'state.enabled' = 'on'; 'state.disabled' = 'disabled'; 'state.removed' = 'removed for user'; 'state.absent' = 'not installed'
'src.preinstalled' = 'preinstalled'
'lbl.package' = 'Package'; 'lbl.type' = 'Type'; 'lbl.risk' = 'Risk'; 'lbl.state' = 'State'; 'lbl.source' = 'Source'; 'lbl.version' = 'Version'
'lbl.whatitis' = 'What it is:'; 'lbl.youlose' = 'You lose:  '
'act.disable' = 'Disable'; 'act.enable' = 'Enable'; 'act.remove' = 'Remove for user (reversible)'; 'act.uninstall' = 'Uninstall completely'
'act.restore' = 'Re-install (factory copy)'; 'act.skip' = 'Skip'; 'act.stop' = 'Stop'; 'act.open' = 'Open on the TV'
'act.forcestop' = 'Force stop now'; 'act.settings' = 'Open its settings page on the TV'; 'act.cleardata' = 'Clear all its data (cannot be undone)'
'app.disabled' = 'Disabled (undo: main menu 9).'; 'app.enabled' = 'Enabled.'; 'app.removed' = 'Removed for this user (undo: main menu 9).'
'app.restored' = 'Re-installed.'; 'app.uninstalled' = 'Uninstalled.'; 'app.tryremove' = 'Try "remove for user" instead (also reversible)?'
'app.backupapk' = 'Keep a copy of its APK first (lets Undo reinstall it)?'; 'app.nolaunch' = 'This app has no screen to open on a TV.'
'app.opened' = 'Opened on the TV.'; 'app.stopped' = 'Stopped.'; 'app.settingsopen' = 'Its settings page is open on the TV.'
'app.clearwarn' = 'This deletes the app''s data, logins and settings permanently. It cannot be undone.'; 'app.cleared' = 'Data cleared.'
'home.iscurrent' = 'This app is the CURRENT HOME SCREEN. Switching it off without another home screen leaves the TV without a home screen (use the EMERGENCY option to fix).'

'backup.title' = 'Backup'; 'backup.explain' = 'Saves the full app list (which apps are on / off) and all Android settings to backups\<device>\<date and time> on this PC. Main menu 0 can put every app back to the state recorded here.'
'backup.saved' = 'saved {0}'; 'backup.askapk' = 'Also copy the APK files of apps you installed yourself? (can take a while)'
'backup.apkok' = 'Saved {0} APK file(s) of {1}'; 'backup.apkfail' = 'Could not copy the APK of {0}.'; 'backup.done' = 'Backup saved to: {0}'

'scan.title' = 'Scan for adware, malware and bloatware'; 'scan.reading' = 'Reading the app list...'; 'scan.noread' = 'Could not read the app list.'
'scan.checksec' = 'Running security checks...'
'scan.summary' = 'Apps: {0}.  Known adware / bloatware found: {1}.  Security findings: {2}.  Suspicious names: {3}.'
'scan.sechead' = 'Security checks:'; 'scan.secfinding' = 'Security finding'; 'scan.unrecognised' = 'Unrecognised'
'scan.unrec.info' = 'Not in this program''s lists. The name suggests ads, tracking or recommendations - only disable it if you are sure.'
'scan.unrec.lose' = 'Unknown - possibly nothing, possibly a vendor feature.'
'scan.nothing' = 'Nothing active left to deal with.'; 'scan.review' = 'Review the {0} active item(s) one by one now?'
'scan.keys' = 'D = disable (recommended; stays on the TV, can never run), R = remove for user (reversible), U = uninstall completely (apps you installed), Enter = skip, Q = stop.'
'scan.notfactory' = 'Installed separately - not part of the factory software.'; 'scan.done' = 'Review finished.'
'scan.updatenote' = 'Big firmware updates sometimes switch disabled apps back on - run the scan again afterwards.'
'sec.fakesys' = '{0}: named like an Android / Google system component but installed separately - a typical malware disguise.'
'sec.access' = '{0} has accessibility access: it can read everything on screen and press buttons. Fine for launchers / key mappers you chose.'
'sec.notif' = '{0} can read all notifications.'; 'sec.admin' = '{0} is a device administrator (can lock the device and resist uninstalling).'
'sec.overlay' = '{0} may draw over other apps (a common way to show pop-up ads).'; 'sec.installer' = '{0} is allowed to install other apps.'
'sec.sideload' = '{0} was installed from outside an app store.'
'sec.vo1d' = 'Files of the Android.Vo1d TV-box malware were found in the system partition. Disabling apps cannot remove it - flash the manufacturer''s official firmware.'
'sec.root' = 'The device is rooted (an "su" binary exists). Only fine if you did this yourself.'

'list.title' = 'Installed apps'; 'list.reading' = 'Reading all installed apps (a few seconds)...'
'list.legend' = 'ON / OFF / DEL = state.  SYS = factory app, SYS+ = updated factory app, USER = installed later.  Yellow = adware/bloat, red = suspicious.'
'list.status' = 'Showing {0} of {1} apps ({2}). Descriptions known for {3}.'; 'list.textfilter' = 'Text filter: "{0}"'
'list.f.USER' = 'installed by you + flagged'; 'list.f.ALL' = 'all apps'; 'list.f.SYS' = 'factory apps'; 'list.f.OFF' = 'disabled / removed'
'list.find' = 'Find text'; 'list.export' = 'Export to CSV'; 'list.refresh' = 'Refresh'
'list.prompt' = 'App number for details/actions, or a letter'; 'list.findprompt' = 'Text to find (Enter = clear)'
'list.nodesc' = 'No description known for this package.'; 'list.essential' = 'This is an essential system component. Changing it can break the TV.'

'cat.launchers' = 'Home screens (launchers)'; 'cat.vpn' = 'VPN / proxy'; 'cat.browsers' = 'Browsers'; 'cat.media' = 'Video and media'; 'cat.tools' = 'Tools'
'inst.title' = 'Install useful apps'
'inst.explain' = 'This PC downloads each app from its official source (developer''s GitHub, F-Droid or the official site) and installs it straight onto the TV. No Play Store or Google account needed. Apps installed this way do not auto-update through the Play Store - run this again to update.'
'inst.prompt' = 'Number(s) to install (e.g. 2 or 2,7,9), B = back'; 'inst.skiptok' = 'Skipping "{0}"'
'inst.already' = 'Already installed ({0}).'; 'inst.update' = 'Download and install the latest version again (update)?'
'inst.abi' = 'TV processor type: {0}'; 'inst.fdroid' = 'F-Droid: version {0}'; 'inst.fdroidnone' = 'F-Droid has no build for this TV''s processor.'
'inst.ghrelease' = 'GitHub release {0}, file {1}'; 'inst.noapkasset' = 'The latest GitHub release ({0}) has no APK file.'; 'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Could not find the download:'; 'inst.downloading' = 'Downloading {0}'; 'inst.toosmall' = 'The downloaded file is too small - not an app.'
'inst.saved' = 'Saved {0} ({1} MB)  SHA-256: {2}'; 'inst.installing' = 'Installing on the TV...'; 'inst.failed' = 'Install failed:'
'inst.ok' = 'Installed: {0}'; 'inst.okupdate' = 'Installed (updated an app that was already there).'
'inst.updatenote' = 'To update later, run this option again (settings are kept).'; 'inst.opennow' = 'Open it on the TV now?'
'inst.tryplay' = 'Open the Play Store page on the TV instead?'; 'inst.playopen' = 'The Play Store page is open on the TV.'
'inst.e.sig' = 'A copy from another source (e.g. the Play Store) is installed and signed differently. Uninstall that copy first.'
'inst.e.abi' = 'This file is built for a different processor type.'; 'inst.e.sdk' = 'The app needs a newer Android version than the TV has.'
'inst.e.space' = 'Not enough free storage on the TV. Try Tweaks > clear caches, or uninstall apps.'; 'inst.e.downgrade' = 'A newer version is already installed.'
'inst.e.parse' = 'The file is not a valid app, is damaged, or is a bundle that must be installed as .apks / .xapk.'

'apk.title' = 'Install an app file from this PC'
'apk.warn' = 'Only install files from the developer''s official site or GitHub. APKs from random download sites are the most common way adware gets onto TVs. Supported: .apk (one or several split parts together), .apks and .xapk bundles.'
'apk.dialog' = 'Choose the app file(s) to install on the TV'; 'apk.typepath' = 'No file chosen in the window - you can also paste or drag the file into this window.'
'apk.path' = 'Path of the file (several: "path1" "path2")'; 'apk.notfound' = 'File not found: {0}'
'apk.apkm' = '.apkm files are encrypted by APKMirror and cannot be installed directly - download the .apk or .apks version instead.'
'apk.confirm' = 'Install on the TV now?'; 'apk.multi' = 'Several .apk files: installing them together as one split app.'
'apk.bundleparts' = 'Bundle opened: installing {0} part(s) that fit this TV.'; 'apk.emptybundle' = 'No app files found inside the bundle.'
'apk.bundlefail' = 'Could not open the bundle:'; 'apk.obb' = 'Extra game data (OBB) copied.'

'home.title' = 'Home screen (launcher)'
'home.explain' = 'Choose an ad-free home screen. The program downloads it on this PC, installs it, makes the Home button open it and - if the stock home screen refuses to give up the Home button - can disable the stock one (frees memory, with an automatic safety check).'
'home.current' = 'Current home screen: {0}'; 'home.currentmark' = 'current home'; 'home.nohome' = 'emergency fallback - no real home screen!'
'home.otherinstalled' = 'Another home screen app installed on this TV.'; 'home.stockdisabled' = 'Disabled stock home screen(s): {0}'
'home.menu.disablestock' = 'Disable the stock home screen now (current launcher stays)'; 'home.menu.restore' = 'Switch the stock home screen back on'
'home.needother' = 'Set up a non-stock launcher first (choose one from the list).'
'home.installing' = 'Installing {0}...'; 'home.notinstalled' = 'The launcher could not be installed.'
'home.openonce' = 'Opening it once so it can finish its first-time setup (accept any prompts on the TV)...'
'home.setting' = 'Making it the default home screen...'; 'home.isdefault' = '{0} is now the default home app.'
'home.rejected' = 'The system did not accept a different default home app (normal on Google TV).'
'home.testing' = 'Testing: pressing the Home button on the TV...'; 'home.works' = 'The Home button opens the new home screen.'
'home.stillopens' = 'The Home button still opens: {0}'
'home.offerstock' = 'The stock home screen is still installed and keeps running in the background. Disabling it frees memory and stops its ads / recommendations from loading.'
'home.disablestock.q' = 'Disable the stock home screen too?'
'home.options' = 'The stock home screen keeps the Home button. Choose how to fix it:'
'home.opt.disable' = 'Disable the stock home screen (most reliable, frees memory; automatic safety check)'
'home.opt.override' = 'Keep the stock one and let the new launcher catch the Home button (accessibility service)'
'home.opt.leave' = 'Leave it as it is'
'home.override.on' = 'Home-button service switched on.'; 'home.override.projectivy' = 'In Projectivy: Settings > General > "Override current launcher" must be ON.'
'home.override.tvlauncher' = 'In TV Launcher''s settings switch on "Home key override".'; 'home.override.manual' = 'Open the launcher''s settings and enable its Home-button override, then press Home.'
'home.override.none' = '{0} has no Home-button service - use option 1 instead.'
'home.notahome' = '{0} is not a home screen app.'; 'home.nostock' = 'No stock home screen is active.'
'home.disablestock.title' = 'Disable the stock home screen'; 'home.stocklist' = 'Will be disabled: {0}'
'home.disablestock.warn' = 'You lose the stock home screen''s recommendations, ads and vendor shortcuts (on Google TV also the profile picker and "For you" tab). Apps, the Play Store, inputs and voice search keep working. Settings must then be opened from the new launcher.'
'home.settingsvisible' = 'TV Settings appears in the app list, so the new launcher can open it.'
'home.settingshidden' = 'TV Settings does NOT appear in the app list. Use a launcher with its own Settings button (Projectivy has one), or use main menu E > open Settings.'
'home.emergencynote' = 'If anything goes wrong: main menu [E] EMERGENCY switches the stock home screen back on.'
'home.disablestock.confirm' = 'Disable it now?'; 'home.stockoff' = 'Stock home screen disabled ({0} app(s)). The new launcher is your home screen.'
'home.safety' = 'Safety check failed: the new launcher did not take over. Switching the stock home screen back on...'; 'home.restoredstock' = 'Stock home screen restored.'

'emerg.title' = 'EMERGENCY - no home screen / no Settings'
'emerg.explain' = 'Use this if the TV shows a black screen or "no home app", or you cannot reach Settings (for example after disabling the stock launcher by hand).'
'emerg.noconn' = 'Not connected. Find the TV''s IP in your router''s list of connected devices and use "Type the TV''s IP address". If you used "Wireless debugging", use the network search (it finds the random port). Without a connection: press the remote''s Settings / gear button, the Input button panel, or say "open Settings" to the Assistant, then Settings > Apps > See all apps > Show system apps > your home app > Enable.'
'emerg.opt.home' = 'Switch the stock home screen(s) back on and make Home work'; 'emerg.opt.settings' = 'Open TV Settings on the screen now'
'emerg.opt.undoall' = 'Undo changes made by this program'; 'emerg.enabled' = 'Switched back on: {0}'
'emerg.result' = '{0} stock app(s) switched back on. Screen now shows: {1}'; 'emerg.settingsopen' = 'Settings should now be open on the TV.'

'tw.title' = 'Tweaks'; 'tw.dns' = 'Block ads for the whole TV with Private DNS'; 'tw.cec' = 'HDMI-CEC: stop other devices switching the TV on'
'tw.anim' = 'Animation speed (faster menus)'; 'tw.cache' = 'Clear all app caches (frees storage, safe)'; 'tw.privacy' = 'Privacy settings checklist'
'tw.anim.off' = 'off'; 'tw.anim.normal' = 'normal'; 'tw.anim.done' = 'Changed {0} of 3 animation settings.'; 'tw.cache.done' = 'App caches cleared.'
'dns.old' = 'Private DNS needs Android 9 or newer.'; 'dns.current' = 'Current: mode={0}, server={1}'
'dns.explain' = 'Private DNS makes the whole TV look up web addresses through a filtering server that blocks ad and tracking domains - in every app. It cannot block ads served from the same servers as the video (YouTube). If something stops working, choose "off".'
'dns.adguard' = 'blocks ads and trackers'; 'dns.mullvad' = 'blocks ads and trackers'; 'dns.custom' = 'Custom DNS-over-TLS hostname'
'dns.off' = 'Off (normal DNS)'; 'dns.hostprompt' = 'Hostname (e.g. dns.example.com)'; 'dns.badhost' = 'That is not a valid hostname.'
'dns.ok' = 'Private DNS set to {0}.'; 'dns.fail' = 'The TV did not accept the setting.'; 'dns.offok' = 'Private DNS switched off.'
'cec.state' = 'CEC enabled: {0}  wake on HDMI command: {1}  (global settings: {2} / {3})'
'cec.explain' = 'Consoles, soundbars, set-top boxes and some PCs send HDMI-CEC commands that switch the TV on. Vendors may also have their own menu for this (T-Link, Bravia Sync, Anynet+...) - check it too.'
'cec.nowake' = 'Keep CEC but stop devices waking the TV'; 'cec.off' = 'Switch HDMI-CEC off completely'; 'cec.on' = 'Switch HDMI-CEC fully back on'
'cec.done' = 'Done.'; 'cec.fail' = 'This TV does not allow the change from a PC - use its own menu.'
'priv.1' = '1. Settings > Privacy > Ads: delete or reset the advertising ID and opt out of personalised ads.'
'priv.2' = '2. Settings > Privacy > Usage & diagnostics: switch off.'
'priv.3' = '3. Settings > Privacy > Location: switch off if you do not need it.'
'priv.4' = '4. Vendor privacy menus (often under Settings > Privacy, System, or "User agreement"): withdraw consent for "viewing information", ACR / content recognition and "user experience" programmes.'
'priv.5' = '5. Google TV: Settings > Accounts > your account > "Apps only mode" removes all recommendation rows.'
'priv.6' = '6. Settings > Apps > Security > Unknown sources: allow no app to install other apps unless you need it.'

'undo.title' = 'Undo changes'; 'undo.none' = 'Nothing to undo for this TV.'; 'undo.all' = 'Undo everything'; 'undo.one' = 'One by one'; 'undo.pick' = 'Pick numbers'
'undo.pickprompt' = 'Numbers to undo (e.g. 1,3)'; 'undo.ask' = 'Undo {0} {1}?'; 'undo.done' = 'Undone: {0} {1}'; 'undo.fail' = 'Could not undo: {0} {1}'
'undo.noapk' = 'No APK backup of {0} - reinstall it from its source (Install apps menu or Play Store).'; 'undo.restartnote' = 'Some changes only take full effect after restarting the TV.'
'restore.title' = 'Restore app states from a backup'; 'restore.none' = 'No backups found.'; 'restore.pick' = 'Backup number (Enter = cancel)'
'restore.nothing' = 'Every app that was on at backup time is still on.'; 'restore.count' = '{0} app(s) were on at backup time but are off now:'; 'restore.confirm' = 'Switch them all back on?'

'con.title' = 'ADB command console'
'con.warn' = 'WARNING: commands typed here go straight to the TV with no safety net. Some (uninstall, clear, settings put, rm, wipe...) can be irreversible or make the TV unusable, and they are NOT recorded for Undo. Only run commands you understand.'
'con.help' = 'Type an adb command (e.g. "shell pm list packages", "reboot") or a TV shell command directly (e.g. "pm list packages -d", "dumpsys battery"). "adb" and the device are added for you. Esc stops a running command (e.g. logcat). Type exit to leave.'
'con.accept' = 'I understand - open the console?'; 'con.nointeractive' = 'An interactive shell is not supported here - type the commands directly.'
'con.nos' = 'The device is selected automatically - leave out "-s".'; 'con.danger' = 'This command can change or delete things on the TV and may not be reversible.'
'con.runanyway' = 'Run it anyway?'; 'con.stopped' = 'Stopped.'
'main.files' = 'Send files from this PC to the TV''s Downloads folder'
'files.title' = 'Send files to the TV'
'files.explain' = 'Copies files or whole folders from this PC into the TV''s Downloads folder (/sdcard/Download). Videos, music, pictures, APKs, documents - any file type. Open them on the TV with a file manager (e.g. Material Files) or a player such as VLC or Kodi.'
'files.pickfiles' = 'Choose files'
'files.pickfolder' = 'Choose a whole folder'
'files.show' = 'Show what is in the TV''s Downloads folder'
'files.dialog' = 'Choose the file(s) to send to the TV'
'files.folderdialog' = 'Choose the folder to send to the TV'
'files.space' = 'Free space on the TV: {0} GB. To send: {1} MB.'
'files.nospace' = 'There is probably not enough free space on the TV.'
'files.esc' = 'Large files can take a while. Esc cancels the current file.'
'files.sending' = 'Sending {0} ...'
'files.ok' = 'Sent: {0}'
'files.fail' = 'Could not send: {0}'
'files.done' = '{0} item(s) are now in {1} on the TV.'
'files.where' = 'On the TV: open a file manager (Material Files from "Install useful apps") or VLC / Kodi and browse to Download.'
'files.listing' = 'Contents of {0} on the TV:'
'cat.games' = 'Games and game streaming'
'inst.matvt.setup' = 'Setting up MATVT: first allowing it to display over other apps, then switching its service on...'
'inst.matvt.ok' = 'MATVT is ready. Press the remote''s Info button (or its configured toggle key) to show or hide the pointer. If the remote ever stops responding, use ATools > Undo, or plug in a USB mouse and switch MATVT off in Settings > Accessibility.'
'inst.matvt.fail' = 'Could not finish MATVT''s set-up automatically. On the TV: first Settings > Apps > Special app access > Display over other apps > MATVT: allow; only then Settings > Accessibility > MATVT: on.'
'dev.title' = 'What kind of device do you want to work with?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV boxes...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind and other TVs with Alice)'
'dev.salute' = 'Salute TV - Sber  (StarOS TVs, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, Fire TV Edition TVs)'
'dev.phone' = 'Android smartphone or tablet  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Another TV system (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - what can be done'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android phone / tablet'
'dev.detected' = 'The connected device looks like: {0}.'
'dev.switch' = 'Switch the device type to it (recommended)?'
'main.devtype' = 'Device type: {0}'
'main.changedev' = 'Change device type'
'other.title' = 'Other TV systems'
'other.why' = 'Samsung Tizen, LG webOS, Roku and Hisense VIDAA do not let a computer manage their apps (they have no ADB). Their developer tools need a manufacturer account and cannot remove or disable system apps, so ATools cannot debloat them. What you can do is switch off their tracking and ads in the menus (names vary by model and year):'
'other.tizen' = 'Samsung (Tizen): Settings > Support (or General & Privacy) > Terms & Privacy: switch off Viewing Information Services, Interest-Based Advertisement and Voice Recognition Services.'
'other.webos' = 'LG (webOS): Settings > All Settings > General > System > Additional Settings: switch off Live Plus and Home Promotion. In User Agreements withdraw Viewing Information, Voice Information and Interest-Based Advertising.'
'other.roku' = 'Roku: Settings > Privacy > Smart TV experience: switch off "Use info from TV inputs". Settings > Privacy > Advertising: switch on "Limit ad tracking".'
'other.vidaa' = 'Hisense (VIDAA): Settings > System / Support > Privacy: switch off viewing-information (smart content / ACR) and ad personalisation.'
'other.router' = 'Best ad blocker for these TVs: set your router''s DNS servers to an ad-blocking DNS such as AdGuard DNS (94.140.14.14 and 94.140.15.15), or run Pi-hole / AdGuard Home. This blocks ads and tracking on every device at home.'
'other.android' = 'If your TV actually runs Android TV / Google TV, YaOS, Salute TV or Fire OS, choose that type instead - then everything in ATools works.'
'help.phone.1' = 'Settings > About phone: tap "Build number" 7 times until it says you are a developer (Xiaomi: tap "MIUI version" / "OS version"; Samsung: About phone > Software information > Build number).'
'help.phone.2' = 'Settings > System > Developer options (Xiaomi: Additional settings > Developer options): switch on "USB debugging". Xiaomi also needs "USB debugging (Security settings)" and "Install via USB" to install apps (these need a Mi account and a SIM card).'
'help.phone.3' = 'Connect the phone with a USB cable (choose "File transfer" if asked) and use option [4] USB. Or use "Wireless debugging" (Android 11+) with option [3] - phone and PC on the same Wi-Fi.'
'help.phone.4' = 'Accept "Allow USB debugging?" on the phone and tick "Always allow from this computer".'
'help.phone.5' = 'If Windows does not see the phone: try another cable / USB port; Samsung phones may need the Samsung USB driver, other brands the Google USB driver.'
'help.yaos.1' = 'Settings > Device > About (names vary): press OK 7 times on the build number to unlock developer options, then switch on "USB debugging" / "ADB".'
'help.yaos.2' = 'On 2025+ firmware the switch is often missing. Many YaOS TVs (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) use CVTE boards with an engineering menu: with an IR remote that has a Menu button hold Menu about 1 s, release, press Left Up Left Up, then Back (other codes: Menu 1 1 4 7, or Input 2 5 8 0). Then DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'DANGER: touch nothing else in the engineering menu - Panel Type, LVDS, Shipping / Board Init and Aging mode can break the picture for good.'
'help.yaos.4' = 'After enabling ADB unplug the TV for about 10 seconds. TVs bought on subscription / instalments block installing apps until paid off.'
'help.yaos.5' = 'Find the TV''s IP in its network settings or your router, then connect with [1] or [2]. Note: YaOS saves disabled apps with a delay - use ATools'' Restart (it waits) instead of pulling the plug.'
'help.salute.1' = 'StarOS 1.71+: copy the device ID from Settings > About, sign in at developers.sber.ru/studio with the same Sber ID, add the device under "My devices", switch ADB on there and restart the TV.'
'help.salute.2' = 'SberBox / StarOS on Android 13: tap the build number 7 times, then switch on Wi-Fi debugging. Port 5555 closes after every restart - switch it on again each time.'
'help.salute.3' = 'The Salute TV home screen must never be disabled (endless recovery loop). ATools replaces it only with a launcher''s Home-button service.'
'help.fire.1' = 'Settings > My Fire TV > About: press OK 7 times on the device name until it says you are a developer.'
'help.fire.2' = 'Settings > My Fire TV > Developer options: switch on "ADB debugging".'
'help.fire.3' = 'IP address: Settings > My Fire TV > About > Network. Fire OS does not allow disabling the Amazon home screen; ATools uses a launcher''s Home-button service instead.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Settings > Passwords & security > Authorization & revocation: revoke "msa". Settings > Passwords & security > Privacy > Ad services: switch off personalised ads. In File Manager, Security, Music, Video, Themes, Downloads and Cleaner open their settings and switch off "Receive recommendations".'
'privp.samsung' = 'Samsung: Settings > Privacy > Customization Service: off. Settings > Privacy > Other privacy settings > Ads: delete the advertising ID. Long-press the home screen > swipe right: switch off Samsung Free. Switch off marketing notifications in Galaxy Store and Samsung apps.'
'privp.oppo' = 'OPPO / Realme / OnePlus: switch off "Get recommendations" / "Content recommendations" in the settings of File Manager, Music, Video, Theme Store, App Market and the browser; Settings > Privacy > Ads: off.'
'privp.vivo' = 'Vivo: switch off recommendations in i Manager, V-Appstore and browser settings; Settings > Security & privacy > Ads: off.'
'privp.transsion' = 'Tecno / Infinix / itel: switch off notifications and recommendations in Phone Master, Palm Store and Phoenix. Transsion system telemetry goes to *.shalltry.com and *.transsion-os.com - block those domains with RethinkDNS (custom block-list).'
'privp.general' = 'All phones: Settings > Google > Ads: delete the advertising ID. Turn on ad-blocking Private DNS (Tweaks > 1) - it removes most ads inside system apps that cannot be uninstalled. For an app that must stay but shows ads, block its internet with RethinkDNS''s firewall (Install useful apps).'
'uad.loading' = 'Updating the community debloat list (Universal Android Debloater, about 3 MB)...'
'uad.failed' = 'Could not get the community debloat list - continuing with ATools'' own lists.'
'uad.count' = 'Community debloat list: {0} known packages.'
'scan.uadcat' = 'Community list'
'scan.uadsum' = 'Community debloat list: {0} more installed apps are marked "recommended to remove", {1} "advanced".'
'scan.uadreview' = 'Review the {0} "recommended" apps from the community list now?'
'scan.uadadv' = 'Also review the {0} "advanced" ones (usually safe, but they may remove features you use)?'
'lbl.repl' = 'Replacement (in Install useful apps):'
'list.factory' = 'Service / factory menu - never open it (it can change factory settings or break inputs).'
'home.notallowed' = 'On this system the stock home screen must not be disabled (it can cause a recovery / boot loop). The new launcher takes the Home button with its accessibility service instead.'
'home.wifiowner' = 'The saved Wi-Fi networks belong to {0} - disabling it would delete them. Cancelled.'
'reboot.sync' = 'Waiting 15 seconds so Android saves the changes to storage before restarting...'
'dns.tvnote' = 'On some TVs (especially YaOS / Salute TV and some streaming apps) Private DNS breaks services - if anything stops working choose Off.'
'cat.adblock' = 'Ad blocking'
'cat.replace' = 'Ad-free replacements for system apps'
'restore.thisdev' = 'this device'
'restore.showall' = 'Show backups of all devices'
'restore.nonefordev' = 'No backups of this device yet - showing the backups of all devices (only apps that exist on this device are switched back on).'
'main.mic' = 'Microphone: which apps can listen, turn it on / off'
'mic.title' = 'Microphone'
'mic.explain' = 'Every app below has asked Android for permission to use the microphone. ON = it can record whenever it runs; OFF shows why it can''t. Changes are logged and can be undone (main menu 9).'
'mic.tvnote' = 'On most TVs the microphone is in the remote: the voice button sends sound to the voice assistant app (marked below). Blocking that app turns voice search off.'
'mic.reading' = 'Checking microphone access...'
'mic.sys.on' = 'System microphone switch: ON'
'mic.sys.off' = 'System microphone switch: OFF - no app can record'
'mic.sys.turnoff' = 'Turn the system microphone switch OFF (blocks every app at once)'
'mic.sys.turnon' = 'Turn the system microphone switch ON'
'mic.summary' = '{0} app(s) can use the microphone, {1} cannot.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (app disabled)'
'mic.off.revoked' = 'OFF (permission removed)'
'mic.off.blocked' = 'OFF (blocked)'
'mic.main' = 'voice assistant'
'mic.lastused' = 'last used {0} ago'
'mic.inuse' = 'USING THE MICROPHONE NOW'
'mic.none' = 'No installed app asks for the microphone.'
'mic.prompt' = 'App number for details, or a letter'
'mic.allon' = 'Allow the microphone again for all blocked apps (re-enables disabled voice assistants)'
'mic.alloff' = 'Block the microphone for all apps except essential ones (calls, Bluetooth)'
'mic.allow' = 'Allow the microphone'
'mic.block' = 'Block the microphone (the app keeps working, it just can''t record)'
'mic.allowed' = 'Microphone allowed: {0}'
'mic.blocked' = 'Microphone blocked: {0}'
'mic.failed' = 'The device did not accept the change for {0}.'
'mic.essential' = 'Needed for phone calls / Bluetooth headsets - left unchanged.'
'mic.perm' = 'Permission: {0}'
'mic.op' = 'Block switch (app-ops): {0}'
'mic.granted' = 'granted'
'mic.notgranted' = 'not granted'
'mic.sys.failed' = 'The device did not accept the change (this model may not support the system microphone switch).'
'mic.done' = 'Done: {0} app(s) changed.'
'inst.tvbro.tip' = 'TV Bro: ad blocking is on by default (Settings > Ad blocking: filter lists, on / off). It updates itself from its GitHub page - no Play Store needed.'
'main.wake' = 'Why did the TV turn on by itself? (wake-up check)'
'main.remote' = 'Remote control and typing from the PC keyboard'
'main.net' = 'Internet use: which apps send and receive data'
'main.bg' = 'Background activity: stop apps running when not in use'
'main.perms' = 'Permissions: camera, location, contacts, files, overlays...'
'wake.title' = 'Wake-up check: why did the TV turn on?'
'wake.reading' = 'Reading the TV''s power, HDMI-CEC and event logs...'
'wake.uptime' = 'Running for {0} since the last start-up. Start-up reason: {1}'
'wake.recentboot' = 'The TV restarted {0} ago - a restart (for example a night-time update) can look like turning on by itself.'
'wake.power' = 'Android''s power service:'
'wake.reason.hdmi' = 'The last wake-up came from HDMI-CEC: a connected device asked the TV to turn on.'
'wake.reason.button' = 'The last wake-up came from a button (remote or TV).'
'wake.reason.app' = 'The last wake-up was requested by an app or system service (casting, Google Home, a timer...).'
'wake.cec' = 'HDMI-CEC "turn on" commands received from connected devices:'
'wake.cec.none' = 'No HDMI-CEC "turn on" commands in the TV''s recent log.'
'wake.cec.from' = '{0} turn-on command(s) from: {1}'
'wake.dev.play' = 'a player (PC, console, streaming box)'
'wake.dev.rec' = 'a recorder'
'wake.dev.tuner' = 'a set-top box / tuner'
'wake.dev.audio' = 'a soundbar / AV receiver'
'wake.dev.other' = 'another HDMI device'
'wake.screen' = 'Recent screen on / off events:'
'wake.screen.none' = 'The event log has no screen on / off records (it only keeps the last few hours).'
'wake.alarms' = 'Apps that wake the TV''s processor most often (since start-up):'
'wake.tips' = 'Other common causes: casting or "Watch on TV" from a phone in your home (Chromecast built-in can wake the TV), Google Home routines, the TV''s own on-timer, network standby ("turn on via Wi-Fi / LAN" in the power settings) and updates installed at night.'
'wake.opt.cec' = 'HDMI-CEC settings (stop devices turning the TV on)'
'wake.opt.bg' = 'Restrict background activity of apps'
'remote.title' = 'Remote control'
'remote.help' = 'Arrows = move, Enter = OK, Esc / Backspace = Back, Home or H = Home, + / - = volume, M = mute, Space or P = play / pause, I = info, S = settings, T = type text, Delete = delete a character, Q = exit.'
'remote.typeprompt' = 'Text to type on the TV (Enter = send, empty = cancel)'
'remote.ascii' = 'The TV''s text input only accepts Latin letters, digits and symbols - other characters were skipped.'
'remote.sent' = 'Typed {0} character(s).'
'net.title' = 'Internet use per app'
'net.reading' = 'Reading the network statistics...'
'net.none' = 'This device does not give out per-app network statistics.'
'net.since' = 'Data since {0}. Download (v) / upload (^) per app, all networks:'
'net.explain' = 'Streaming apps download a lot - that is normal. Uploads by apps you never use, or by flagged (yellow) apps, usually mean telemetry or ads.'
'net.total' = 'Total: {0} down, {1} up.'
'net.prompt' = 'App number for actions, or a letter'
'net.uid' = 'system user {0}'
'bg.title' = 'Background activity'
'bg.explain' = 'Restricted apps can''t run services or jobs in the background or start on their own; they still work normally when you open them. Useful for stock apps that can''t be disabled. Logged - undo with main menu 9.'
'bg.reading' = 'Reading background settings...'
'bg.restricted' = 'RESTRICTED'
'bg.normal' = 'normal'
'bg.none' = 'No suggested apps - use S to find any app.'
'bg.restrictall' = 'Restrict all suggested apps'
'bg.unrestrictall' = 'Lift all background restrictions'
'bg.search' = 'Find any installed app'
'bg.searchprompt' = 'Part of the package name'
'bg.nomatch' = 'No installed app matches.'
'bg.done.on' = 'Background restricted: {0}'
'bg.done.off' = 'Background allowed: {0}'
'bg.failed' = 'The device did not accept the change for {0}.'
'bg.skip' = '{0}: skipped (home screen, keyboard, voice assistant, installed by ATools or essential).'
'bg.count' = '{0} app(s) changed.'
'perm.title' = 'Permissions'
'perm.explain' = 'Which apps can use sensitive features. Choose a group to see its apps. Blocking takes the permission away and also blocks it in app-ops, so the app can''t simply get it back. Logged - undo with main menu 9.'
'perm.reading' = 'Reading permissions...'
'perm.g.camera' = 'Camera'
'perm.g.location' = 'Location'
'perm.g.contacts' = 'Contacts'
'perm.g.files' = 'Photos, videos and files'
'perm.g.overlay' = 'Display over other apps'
'perm.g.install' = 'Install other apps'
'perm.g.sms' = 'SMS messages'
'perm.g.calls' = 'Call logs'
'perm.g.phone' = 'Phone identity (IMEI, number)'
'perm.g.mic' = 'Microphone (opens the Microphone screen)'
'perm.count' = '{0} with access, {1} without'
'perm.access' = 'ACCESS'
'perm.blocked' = 'no access'
'perm.none' = 'No installed app asks for this.'
'perm.allow' = 'Allow'
'perm.block' = 'Block'
'perm.allowed' = 'Allowed: {0}'
'perm.blockdone' = 'Blocked: {0}'
'perm.blockall' = 'Block for all apps in this list except essential ones'
'mic.rec' = 'Speech recognizer: which app turns speech into text'
'mic.rec.title' = 'Speech recognizer'
'mic.rec.explain' = 'Apps like SmartTube send your voice to this app to turn it into text. Google''s recognizer may need Google TV Home; an offline one such as FUTO Voice Input works without it. Logged - undo with main menu 9.'
'mic.rec.current' = 'Current speech recognizer: {0}'
'mic.rec.none' = 'No speech recognizers found on this device.'
'mic.rec.done' = 'Speech recognizer set to {0}.'
'inst.futo.tip' = 'FUTO Voice Input: open it once on the device to finish setup and download the speech model. Then choose it in Microphone > V (speech recognizer). If Android asks which app to use for voice input, pick FUTO Voice Input. If it hears nothing, the TV does not pass the remote''s microphone to it - switch back to Google there.'
'main.open' = 'Open an app on the TV'
'open.title' = 'Open an app'
'open.prompt' = 'App number to open, or text to filter the list (Enter = back)'
'open.filter' = 'Filter: "{0}" ({1} apps)'
'open.none' = 'No apps match.'
'con.exit' = 'To return to the main menu: type exit, or press Esc on an empty line, or Ctrl+C. Up / Down arrows = previous commands.'
}


$Script:Strings['es'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[S/n]'; 'yn.no' = '[s/N]'; 'yn.invalid' = 'Responde s (sí) o n (no).'
'key.invalid' = 'Elige una de:'; 'pause' = 'Pulsa Intro para continuar'; 'choice' = 'Tu elección'; 'back' = 'Volver'
'cancelled' = 'Cancelado.'; 'invalid.number' = 'Número no válido.'; 'continue.anyway' = '¿Continuar de todos modos?'; 'installed' = 'instalada'
'downloading' = 'Descargando...'; 'download.failed' = 'Error de descarga:'; 'report.saved' = 'Guardado en: {0}'; 'log.fail' = 'No se pudo escribir el registro de cambios.'
'tv.refused' = 'La TV lo rechazó:'; 'bye' = 'Desconectado. Por seguridad puedes volver a desactivar la "Depuración USB" en la TV (Ajustes > Sistema > Opciones de desarrollador).'
'start.reconnect' = 'Reconectando con la última TV ({0})...'

'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB es la herramienta oficial de Google para comunicarse con dispositivos Android. Es una carpeta portátil (unos 7 MB) que se descomprime junto a este programa; no se instala nada en Windows. Al descargarla aceptas la licencia de Platform-Tools de Google.'
'adb.download' = '¿Descargarla ahora?'; 'adb.needed' = 'Esta acción necesita ADB.'; 'adb.notfound' = 'No se encontró adb.exe tras descomprimir.'
'adb.ready' = 'ADB está listo.'; 'adb.sigok' = 'La firma de adb.exe es válida ({0}).'; 'adb.signo' = 'No se pudo verificar la firma de adb.exe ({0}).'

'find.nolan' = 'No se encontró ningún adaptador de red doméstica (solo VPN / virtuales). Escribe la IP de la TV.'
'find.scanning' = 'Buscando dispositivos Android en {0} ...'
'find.none' = 'No se encontró ninguna TV. Comprueba que la "Depuración USB" está activada y que la TV está en la misma red, o escribe su IP.'
'find.found' = 'Encontrado:'; 'find.pick' = 'Número al que conectar (Intro = 1)'

'conn.title' = 'Conectar con una TV'
'conn.last' = 'Conectar con la última TV ({0})'; 'conn.search' = 'Buscar en mi red automáticamente'; 'conn.typeip' = 'Escribir la IP de la TV'
'conn.pair' = 'Emparejar con código ("Depuración inalámbrica", firmware reciente)'; 'conn.usb' = 'Dispositivo conectado por cable USB'; 'conn.help' = '¿Cómo activo la depuración en la TV?'
'conn.ipprompt' = 'Dirección IP (p. ej. 192.168.1.23 o 192.168.1.23:5555)'; 'conn.connecting' = 'Conectando con {0} ...'
'conn.unreachable' = 'No se pudo contactar con la TV en esa dirección.'; 'conn.unreachable.hint' = 'Comprueba la IP, que la TV está encendida y que la depuración está activada. La "Depuración inalámbrica" usa otro puerto: usa la búsqueda o el emparejamiento.'
'conn.lookattv' = 'Mira la TV: debería aparecer "¿Permitir depuración USB?".'; 'conn.allow' = 'Marca "Permitir siempre desde este ordenador" y elige Permitir. Esperando hasta 2 minutos...'
'conn.notauth' = 'La TV no autorizó este PC.'; 'conn.notauth.hint' = 'Si no apareció el aviso, desactiva y vuelve a activar la depuración en la TV e inténtalo de nuevo.'
'conn.ok' = 'Conectado a {0}.'; 'conn.lost' = 'Se perdió la conexión con la TV; reconectando...'; 'usb.none' = 'No se encontró ningún dispositivo USB.'
'pair.explain' = 'En la TV: Opciones de desarrollador > Depuración inalámbrica > "Vincular dispositivo con código". Muestra IP:puerto y un código de 6 dígitos.'
'pair.hostport' = 'IP:puerto del cuadro de vinculación'; 'pair.code' = 'Código de 6 dígitos'; 'pair.ok' = 'Vinculado.'
'pair.next' = 'Ahora usa la IP:puerto de la pantalla principal de Depuración inalámbrica (otro puerto).'; 'pair.connectport' = 'IP:puerto de la pantalla principal de Depuración inalámbrica'
'pair.fail' = 'Falló la vinculación. Los códigos caducan rápido: abre de nuevo el cuadro e inténtalo otra vez.'

'help.title' = 'Activar la depuración (una sola vez)'
'help.1' = '1. Ajustes > Sistema > Información (o Preferencias del dispositivo > Información). Pulsa OK 7 veces sobre "Compilación" / "Versión de Android TV OS" hasta que diga que eres desarrollador.'
'help.2' = '2. Ajustes > Sistema > Opciones de desarrollador: activa "Depuración USB". En muchas TV esto también permite conexiones de red por el puerto 5555.'
'help.3' = '3. Si en su lugar aparece "Depuración inalámbrica", actívala y usa la opción de emparejamiento.'
'help.4' = '4. IP de la TV: Ajustes > Red e Internet > tu red. Si no puedes abrir Ajustes, búscala en la lista de dispositivos conectados de tu router.'
'help.5' = '5. El PC y la TV deben estar en la misma red doméstica. Las apps VPN del PC pueden bloquear conexiones locales: permite el acceso LAN o páusalas.'
'help.6' = '6. La primera conexión muestra "¿Permitir depuración USB?" en la TV: marca "Permitir siempre" y elige Permitir.'
'help.7' = 'Al terminar puedes volver a desactivar la depuración; es lo más seguro.'

'main.connected' = 'Conectado: {0}  ({1})  Android {2}'; 'main.notconnected' = 'Aún no hay ninguna TV conectada: elige [1] o cualquier acción y se te preguntará.'
'main.connect' = 'Conectar con una TV / cambiar de TV'; 'main.scan' = 'Buscar adware, malware y bloatware'
'main.list' = 'Apps instaladas: lista completa con descripciones (gestionar apps)'; 'main.install' = 'Instalar apps útiles (descargadas por este PC, sin Play Store)'
'main.apk' = 'Instalar un archivo APK / APKS / XAPK desde este PC'; 'main.home' = 'Pantalla de inicio: cambiar el launcher / desactivar el de fábrica'
'main.tweaks' = 'Ajustes: DNS que bloquea anuncios, encendido por HDMI-CEC, animaciones, caché'; 'main.backup' = 'Copia de seguridad de apps y ajustes'
'main.undo' = 'Deshacer cambios hechos por este programa'; 'main.restore' = 'Restaurar el estado de las apps desde una copia'
'main.console' = 'Consola de comandos ADB (avanzado)'; 'main.emergency' = 'EMERGENCIA: sin pantalla de inicio / no se abre Ajustes'
'main.reboot' = 'Reiniciar la TV'; 'main.lang' = 'Idioma'; 'main.quit' = 'Salir'
'reboot.confirm' = '¿Reiniciar la TV ahora?'; 'reboot.done' = 'La TV se está reiniciando. Espera un minuto antes de la siguiente acción.'

'state.enabled' = 'activa'; 'state.disabled' = 'desactivada'; 'state.removed' = 'quitada para el usuario'; 'state.absent' = 'no instalada'
'src.preinstalled' = 'de fábrica'
'lbl.package' = 'Paquete'; 'lbl.type' = 'Tipo'; 'lbl.risk' = 'Riesgo'; 'lbl.state' = 'Estado'; 'lbl.source' = 'Origen'; 'lbl.version' = 'Versión'
'lbl.whatitis' = 'Qué es:'; 'lbl.youlose' = 'Pierdes:'
'act.disable' = 'Desactivar'; 'act.enable' = 'Activar'; 'act.remove' = 'Quitar para el usuario (reversible)'; 'act.uninstall' = 'Desinstalar por completo'
'act.restore' = 'Reinstalar (copia de fábrica)'; 'act.skip' = 'Omitir'; 'act.stop' = 'Parar'; 'act.open' = 'Abrir en la TV'
'act.forcestop' = 'Forzar detención'; 'act.settings' = 'Abrir su página de ajustes en la TV'; 'act.cleardata' = 'Borrar todos sus datos (no se puede deshacer)'
'app.disabled' = 'Desactivada (deshacer: menú principal 9).'; 'app.enabled' = 'Activada.'; 'app.removed' = 'Quitada para este usuario (deshacer: menú principal 9).'
'app.restored' = 'Reinstalada.'; 'app.uninstalled' = 'Desinstalada.'; 'app.tryremove' = '¿Probar "quitar para el usuario" (también reversible)?'
'app.backupapk' = '¿Guardar antes una copia de su APK (permite reinstalarla al deshacer)?'; 'app.nolaunch' = 'Esta app no tiene pantalla para abrir en una TV.'
'app.opened' = 'Abierta en la TV.'; 'app.stopped' = 'Detenida.'; 'app.settingsopen' = 'Su página de ajustes está abierta en la TV.'
'app.clearwarn' = 'Esto borra para siempre los datos, sesiones y ajustes de la app. No se puede deshacer.'; 'app.cleared' = 'Datos borrados.'
'home.iscurrent' = 'Esta app es la PANTALLA DE INICIO ACTUAL. Si la desactivas sin otra, la TV se quedará sin pantalla de inicio (usa la opción de EMERGENCIA para arreglarlo).'

'backup.title' = 'Copia de seguridad'; 'backup.explain' = 'Guarda la lista completa de apps (cuáles están activas o no) y todos los ajustes de Android en backups\<dispositivo>\<fecha y hora> de este PC. La opción 0 del menú puede devolver cada app al estado guardado.'
'backup.saved' = 'guardado {0}'; 'backup.askapk' = '¿Copiar también los APK de las apps que instalaste tú? (puede tardar)'
'backup.apkok' = 'Guardados {0} archivo(s) APK de {1}'; 'backup.apkfail' = 'No se pudo copiar el APK de {0}.'; 'backup.done' = 'Copia guardada en: {0}'

'scan.title' = 'Buscar adware, malware y bloatware'; 'scan.reading' = 'Leyendo la lista de apps...'; 'scan.noread' = 'No se pudo leer la lista de apps.'
'scan.checksec' = 'Haciendo comprobaciones de seguridad...'
'scan.summary' = 'Apps: {0}.  Adware / bloatware conocido: {1}.  Hallazgos de seguridad: {2}.  Nombres sospechosos: {3}.'
'scan.sechead' = 'Comprobaciones de seguridad:'; 'scan.secfinding' = 'Hallazgo de seguridad'; 'scan.unrecognised' = 'Desconocida'
'scan.unrec.info' = 'No está en las listas del programa. El nombre sugiere anuncios, rastreo o recomendaciones: desactívala solo si estás seguro.'
'scan.unrec.lose' = 'Desconocido: puede que nada, puede que una función del fabricante.'
'scan.nothing' = 'No queda nada activo que revisar.'; 'scan.review' = '¿Revisar ahora uno por uno los {0} elementos activos?'
'scan.keys' = 'D = desactivar (recomendado; sigue en la TV pero no se ejecuta), R = quitar para el usuario (reversible), U = desinstalar por completo (apps instaladas por ti), Intro = omitir, Q = parar.'
'scan.notfactory' = 'Instalada aparte: no forma parte del software de fábrica.'; 'scan.done' = 'Revisión terminada.'
'scan.updatenote' = 'Las grandes actualizaciones de firmware a veces reactivan apps desactivadas: vuelve a ejecutar el análisis después.'
'sec.fakesys' = '{0}: se llama como un componente de Android / Google pero se instaló aparte; es un disfraz típico de malware.'
'sec.access' = '{0} tiene acceso de accesibilidad: puede leer todo lo que hay en pantalla y pulsar botones. Normal en launchers / remapeadores que hayas elegido.'
'sec.notif' = '{0} puede leer todas las notificaciones.'; 'sec.admin' = '{0} es administrador del dispositivo (puede bloquearlo y resistirse a la desinstalación).'
'sec.overlay' = '{0} puede dibujar sobre otras apps (forma habitual de mostrar anuncios emergentes).'; 'sec.installer' = '{0} tiene permiso para instalar otras apps.'
'sec.sideload' = '{0} se instaló desde fuera de una tienda de apps.'
'sec.vo1d' = 'Se encontraron archivos del malware Android.Vo1d en la partición del sistema. Desactivar apps no lo elimina: instala el firmware oficial del fabricante.'
'sec.root' = 'El dispositivo tiene root (existe "su"). Solo es correcto si lo hiciste tú.'

'list.title' = 'Apps instaladas'; 'list.reading' = 'Leyendo todas las apps instaladas (unos segundos)...'
'list.legend' = 'ON / OFF / DEL = estado.  SYS = de fábrica, SYS+ = de fábrica actualizada, USER = instalada después.  Amarillo = adware/bloat, rojo = sospechosa.'
'list.status' = 'Mostrando {0} de {1} apps ({2}). Descripción conocida para {3}.'; 'list.textfilter' = 'Filtro de texto: "{0}"'
'list.f.USER' = 'instaladas por ti + marcadas'; 'list.f.ALL' = 'todas'; 'list.f.SYS' = 'de fábrica'; 'list.f.OFF' = 'desactivadas / quitadas'
'list.find' = 'Buscar texto'; 'list.export' = 'Exportar a CSV'; 'list.refresh' = 'Actualizar'
'list.prompt' = 'Número de app para detalles/acciones, o una letra'; 'list.findprompt' = 'Texto a buscar (Intro = borrar)'
'list.nodesc' = 'No hay descripción para este paquete.'; 'list.essential' = 'Es un componente esencial del sistema. Cambiarlo puede estropear la TV.'

'cat.launchers' = 'Pantallas de inicio (launchers)'; 'cat.vpn' = 'VPN / proxy'; 'cat.browsers' = 'Navegadores'; 'cat.media' = 'Vídeo y multimedia'; 'cat.tools' = 'Herramientas'
'inst.title' = 'Instalar apps útiles'
'inst.explain' = 'Este PC descarga cada app de su fuente oficial (GitHub del desarrollador, F-Droid o la web oficial) y la instala directamente en la TV. No hace falta Play Store ni cuenta de Google. Estas apps no se actualizan solas por Play Store: vuelve a usar esta opción para actualizar.'
'inst.prompt' = 'Número(s) a instalar (p. ej. 2 o 2,7,9), B = volver'; 'inst.skiptok' = 'Omitiendo "{0}"'
'inst.already' = 'Ya instalada ({0}).'; 'inst.update' = '¿Descargar e instalar otra vez la última versión (actualizar)?'
'inst.abi' = 'Tipo de procesador de la TV: {0}'; 'inst.fdroid' = 'F-Droid: versión {0}'; 'inst.fdroidnone' = 'F-Droid no tiene una versión para el procesador de esta TV.'
'inst.ghrelease' = 'Versión de GitHub {0}, archivo {1}'; 'inst.noapkasset' = 'La última versión de GitHub ({0}) no tiene archivo APK.'; 'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'No se encontró la descarga:'; 'inst.downloading' = 'Descargando {0}'; 'inst.toosmall' = 'El archivo descargado es demasiado pequeño: no es una app.'
'inst.saved' = 'Guardado {0} ({1} MB)  SHA-256: {2}'; 'inst.installing' = 'Instalando en la TV...'; 'inst.failed' = 'Falló la instalación:'
'inst.ok' = 'Instalada: {0}'; 'inst.okupdate' = 'Instalada (se actualizó una app que ya estaba).'
'inst.updatenote' = 'Para actualizar más adelante, vuelve a usar esta opción (se conservan los ajustes).'; 'inst.opennow' = '¿Abrirla ahora en la TV?'
'inst.tryplay' = '¿Abrir en su lugar la página de Play Store en la TV?'; 'inst.playopen' = 'La página de Play Store está abierta en la TV.'
'inst.e.sig' = 'Hay una copia de otra fuente (p. ej. Play Store) firmada de forma distinta. Desinstálala primero.'
'inst.e.abi' = 'Este archivo es para otro tipo de procesador.'; 'inst.e.sdk' = 'La app necesita una versión de Android más nueva que la de la TV.'
'inst.e.space' = 'No hay espacio libre suficiente en la TV. Prueba Ajustes > borrar cachés o desinstala apps.'; 'inst.e.downgrade' = 'Ya hay instalada una versión más nueva.'
'inst.e.parse' = 'El archivo no es una app válida, está dañado o es un paquete que debe instalarse como .apks / .xapk.'

'apk.title' = 'Instalar un archivo de app desde este PC'
'apk.warn' = 'Instala solo archivos de la web oficial o el GitHub del desarrollador. Los APK de webs de descarga al azar son la vía más común de adware en las TV. Admitidos: .apk (uno o varias partes juntas), paquetes .apks y .xapk.'
'apk.dialog' = 'Elige el/los archivo(s) de app para instalar en la TV'; 'apk.typepath' = 'No se eligió archivo en la ventana: también puedes pegar o arrastrar el archivo a esta ventana.'
'apk.path' = 'Ruta del archivo (varios: "ruta1" "ruta2")'; 'apk.notfound' = 'Archivo no encontrado: {0}'
'apk.apkm' = 'Los archivos .apkm están cifrados por APKMirror y no se pueden instalar directamente: descarga la versión .apk o .apks.'
'apk.confirm' = '¿Instalar ahora en la TV?'; 'apk.multi' = 'Varios .apk: se instalan juntos como una sola app dividida.'
'apk.bundleparts' = 'Paquete abierto: instalando {0} parte(s) adecuadas para esta TV.'; 'apk.emptybundle' = 'No hay archivos de app dentro del paquete.'
'apk.bundlefail' = 'No se pudo abrir el paquete:'; 'apk.obb' = 'Datos adicionales del juego (OBB) copiados.'

'home.title' = 'Pantalla de inicio (launcher)'
'home.explain' = 'Elige una pantalla de inicio sin anuncios. El programa la descarga en este PC, la instala, hace que el botón Inicio la abra y, si la de fábrica no cede el botón Inicio, puede desactivar la de fábrica (libera memoria, con comprobación de seguridad automática).'
'home.current' = 'Pantalla de inicio actual: {0}'; 'home.currentmark' = 'inicio actual'; 'home.nohome' = 'modo de emergencia: ¡no hay pantalla de inicio real!'
'home.otherinstalled' = 'Otra app de pantalla de inicio instalada en esta TV.'; 'home.stockdisabled' = 'Pantalla(s) de inicio de fábrica desactivada(s): {0}'
'home.menu.disablestock' = 'Desactivar ahora la pantalla de inicio de fábrica (se mantiene el launcher actual)'; 'home.menu.restore' = 'Volver a activar la pantalla de inicio de fábrica'
'home.needother' = 'Primero configura un launcher que no sea el de fábrica (elige uno de la lista).'
'home.installing' = 'Instalando {0}...'; 'home.notinstalled' = 'No se pudo instalar el launcher.'
'home.openonce' = 'Abriéndolo una vez para que termine su configuración inicial (acepta los avisos en la TV)...'
'home.setting' = 'Estableciéndolo como pantalla de inicio predeterminada...'; 'home.isdefault' = '{0} es ahora la app de inicio predeterminada.'
'home.rejected' = 'El sistema no aceptó otra app de inicio predeterminada (normal en Google TV).'
'home.testing' = 'Probando: pulsando el botón Inicio en la TV...'; 'home.works' = 'El botón Inicio abre la nueva pantalla de inicio.'
'home.stillopens' = 'El botón Inicio sigue abriendo: {0}'
'home.offerstock' = 'La pantalla de inicio de fábrica sigue instalada y funcionando en segundo plano. Desactivarla libera memoria y evita que carguen sus anuncios / recomendaciones.'
'home.disablestock.q' = '¿Desactivar también la pantalla de inicio de fábrica?'
'home.options' = 'La pantalla de inicio de fábrica se queda con el botón Inicio. Elige cómo solucionarlo:'
'home.opt.disable' = 'Desactivar la pantalla de inicio de fábrica (lo más fiable, libera memoria; comprobación automática)'
'home.opt.override' = 'Mantener la de fábrica y que el nuevo launcher capture el botón Inicio (servicio de accesibilidad)'
'home.opt.leave' = 'Dejarlo como está'
'home.override.on' = 'Servicio del botón Inicio activado.'; 'home.override.projectivy' = 'En Projectivy: Ajustes > General > "Override current launcher" debe estar ACTIVADO.'
'home.override.tvlauncher' = 'En los ajustes de TV Launcher activa "Home key override".'; 'home.override.manual' = 'Abre los ajustes del launcher y activa su función de capturar el botón Inicio; luego pulsa Inicio.'
'home.override.none' = '{0} no tiene servicio para el botón Inicio: usa la opción 1.'
'home.notahome' = '{0} no es una app de pantalla de inicio.'; 'home.nostock' = 'No hay ninguna pantalla de inicio de fábrica activa.'
'home.disablestock.title' = 'Desactivar la pantalla de inicio de fábrica'; 'home.stocklist' = 'Se desactivará: {0}'
'home.disablestock.warn' = 'Pierdes las recomendaciones, anuncios y accesos del fabricante de la pantalla de fábrica (en Google TV también el selector de perfiles y la pestaña "Para ti"). Las apps, Play Store, entradas y búsqueda por voz siguen funcionando. Ajustes tendrá que abrirse desde el nuevo launcher.'
'home.settingsvisible' = 'Ajustes de la TV aparece en la lista de apps, así que el nuevo launcher puede abrirlo.'
'home.settingshidden' = 'Ajustes de la TV NO aparece en la lista de apps. Usa un launcher con botón de Ajustes propio (Projectivy lo tiene) o el menú principal E > abrir Ajustes.'
'home.emergencynote' = 'Si algo sale mal: el menú principal [E] EMERGENCIA vuelve a activar la pantalla de inicio de fábrica.'
'home.disablestock.confirm' = '¿Desactivarla ahora?'; 'home.stockoff' = 'Pantalla de inicio de fábrica desactivada ({0} app(s)). El nuevo launcher es tu pantalla de inicio.'
'home.safety' = 'Falló la comprobación de seguridad: el nuevo launcher no tomó el control. Reactivando la pantalla de inicio de fábrica...'; 'home.restoredstock' = 'Pantalla de inicio de fábrica restaurada.'

'emerg.title' = 'EMERGENCIA: sin pantalla de inicio / sin Ajustes'
'emerg.explain' = 'Úsalo si la TV muestra una pantalla negra o "sin app de inicio", o no puedes llegar a Ajustes (por ejemplo tras desactivar a mano el launcher de fábrica).'
'emerg.noconn' = 'Sin conexión. Busca la IP de la TV en la lista de dispositivos conectados de tu router y usa "Escribir la IP de la TV". Si usabas "Depuración inalámbrica", usa la búsqueda de red (encuentra el puerto aleatorio). Sin conexión: pulsa el botón Ajustes / engranaje del mando, el panel del botón Entrada, o di "abrir Ajustes" al Asistente; luego Ajustes > Aplicaciones > Ver todas > Mostrar apps del sistema > tu app de inicio > Activar.'
'emerg.opt.home' = 'Reactivar la(s) pantalla(s) de inicio de fábrica y hacer que funcione Inicio'; 'emerg.opt.settings' = 'Abrir ahora Ajustes de la TV en pantalla'
'emerg.opt.undoall' = 'Deshacer cambios hechos por este programa'; 'emerg.enabled' = 'Reactivada: {0}'
'emerg.result' = '{0} app(s) de fábrica reactivada(s). En pantalla ahora: {1}'; 'emerg.settingsopen' = 'Ajustes debería estar abierto en la TV.'

'tw.title' = 'Ajustes extra'; 'tw.dns' = 'Bloquear anuncios en toda la TV con DNS privado'; 'tw.cec' = 'HDMI-CEC: impedir que otros dispositivos enciendan la TV'
'tw.anim' = 'Velocidad de animaciones (menús más rápidos)'; 'tw.cache' = 'Borrar la caché de todas las apps (libera espacio, seguro)'; 'tw.privacy' = 'Lista de ajustes de privacidad'
'tw.anim.off' = 'desactivadas'; 'tw.anim.normal' = 'normal'; 'tw.anim.done' = 'Cambiados {0} de 3 ajustes de animación.'; 'tw.cache.done' = 'Cachés borradas.'
'dns.old' = 'El DNS privado necesita Android 9 o superior.'; 'dns.current' = 'Actual: modo={0}, servidor={1}'
'dns.explain' = 'El DNS privado hace que toda la TV resuelva las direcciones web a través de un servidor que bloquea dominios de anuncios y rastreo, en todas las apps. No puede bloquear anuncios servidos desde los mismos servidores que el vídeo (YouTube). Si algo deja de funcionar, elige "desactivado".'
'dns.adguard' = 'bloquea anuncios y rastreadores'; 'dns.mullvad' = 'bloquea anuncios y rastreadores'; 'dns.custom' = 'Servidor DNS-over-TLS personalizado'
'dns.off' = 'Desactivado (DNS normal)'; 'dns.hostprompt' = 'Nombre de host (p. ej. dns.example.com)'; 'dns.badhost' = 'No es un nombre de host válido.'
'dns.ok' = 'DNS privado configurado: {0}.'; 'dns.fail' = 'La TV no aceptó el ajuste.'; 'dns.offok' = 'DNS privado desactivado.'
'cec.state' = 'CEC activo: {0}  encender por orden HDMI: {1}  (ajustes globales: {2} / {3})'
'cec.explain' = 'Consolas, barras de sonido, decodificadores y algunos PC envían órdenes HDMI-CEC que encienden la TV. Los fabricantes pueden tener su propio menú (T-Link, Bravia Sync, Anynet+...): revísalo también.'
'cec.nowake' = 'Mantener CEC pero que no enciendan la TV'; 'cec.off' = 'Desactivar HDMI-CEC por completo'; 'cec.on' = 'Volver a activar HDMI-CEC por completo'
'cec.done' = 'Hecho.'; 'cec.fail' = 'Esta TV no permite el cambio desde un PC: usa su propio menú.'
'priv.1' = '1. Ajustes > Privacidad > Anuncios: elimina o restablece el ID de publicidad y desactiva los anuncios personalizados.'
'priv.2' = '2. Ajustes > Privacidad > Uso y diagnóstico: desactívalo.'
'priv.3' = '3. Ajustes > Privacidad > Ubicación: desactívala si no la necesitas.'
'priv.4' = '4. Menús de privacidad del fabricante (en Ajustes > Privacidad, Sistema o "Acuerdo de usuario"): retira el consentimiento para "información de visualización", ACR / reconocimiento de contenido y programas de "experiencia de usuario".'
'priv.5' = '5. Google TV: Ajustes > Cuentas > tu cuenta > "Modo solo apps" elimina todas las filas de recomendaciones.'
'priv.6' = '6. Ajustes > Aplicaciones > Seguridad > Orígenes desconocidos: no permitas que ninguna app instale otras salvo que lo necesites.'

'undo.title' = 'Deshacer cambios'; 'undo.none' = 'No hay nada que deshacer en esta TV.'; 'undo.all' = 'Deshacer todo'; 'undo.one' = 'Uno por uno'; 'undo.pick' = 'Elegir números'
'undo.pickprompt' = 'Números a deshacer (p. ej. 1,3)'; 'undo.ask' = '¿Deshacer {0} {1}?'; 'undo.done' = 'Deshecho: {0} {1}'; 'undo.fail' = 'No se pudo deshacer: {0} {1}'
'undo.noapk' = 'No hay copia del APK de {0}: reinstálala desde su fuente (menú Instalar apps o Play Store).'; 'undo.restartnote' = 'Algunos cambios solo surten efecto completo tras reiniciar la TV.'
'restore.title' = 'Restaurar el estado de las apps desde una copia'; 'restore.none' = 'No se encontraron copias.'; 'restore.pick' = 'Número de copia (Intro = cancelar)'
'restore.nothing' = 'Todas las apps que estaban activas en la copia siguen activas.'; 'restore.count' = '{0} app(s) estaban activas en la copia pero ahora no:'; 'restore.confirm' = '¿Reactivarlas todas?'

'con.title' = 'Consola de comandos ADB'
'con.warn' = 'AVISO: los comandos escritos aquí van directamente a la TV sin red de seguridad. Algunos (uninstall, clear, settings put, rm, wipe...) pueden ser irreversibles o dejar la TV inservible, y NO se registran para Deshacer. Ejecuta solo comandos que entiendas.'
'con.help' = 'Escribe un comando adb (p. ej. "shell pm list packages", "reboot") o un comando de la TV directamente (p. ej. "pm list packages -d", "dumpsys battery"). "adb" y el dispositivo se añaden solos. Esc detiene un comando en curso (p. ej. logcat). Escribe exit para salir.'
'con.accept' = 'Lo entiendo: ¿abrir la consola?'; 'con.nointeractive' = 'Aquí no se admite una shell interactiva: escribe los comandos directamente.'
'con.nos' = 'El dispositivo se elige automáticamente: no pongas "-s".'; 'con.danger' = 'Este comando puede cambiar o borrar cosas en la TV y quizá no se pueda deshacer.'
'con.runanyway' = '¿Ejecutarlo de todos modos?'; 'con.stopped' = 'Detenido.'
'main.files' = 'Enviar archivos de este PC a la carpeta Descargas de la TV'
'files.title' = 'Enviar archivos a la TV'
'files.explain' = 'Copia archivos o carpetas completas de este PC a la carpeta Descargas de la TV (/sdcard/Download). Vídeos, música, fotos, APK, documentos: cualquier tipo de archivo. Ábrelos en la TV con un gestor de archivos (p. ej. Material Files) o un reproductor como VLC o Kodi.'
'files.pickfiles' = 'Elegir archivos'
'files.pickfolder' = 'Elegir una carpeta completa'
'files.show' = 'Ver qué hay en la carpeta Descargas de la TV'
'files.dialog' = 'Elige el/los archivo(s) para enviar a la TV'
'files.folderdialog' = 'Elige la carpeta para enviar a la TV'
'files.space' = 'Espacio libre en la TV: {0} GB. A enviar: {1} MB.'
'files.nospace' = 'Probablemente no hay espacio libre suficiente en la TV.'
'files.esc' = 'Los archivos grandes pueden tardar. Esc cancela el archivo actual.'
'files.sending' = 'Enviando {0} ...'
'files.ok' = 'Enviado: {0}'
'files.fail' = 'No se pudo enviar: {0}'
'files.done' = '{0} elemento(s) están ahora en {1} en la TV.'
'files.where' = 'En la TV: abre un gestor de archivos (Material Files desde "Instalar apps útiles") o VLC / Kodi y ve a Download.'
'files.listing' = 'Contenido de {0} en la TV:'
'cat.games' = 'Juegos y streaming de juegos'
'inst.matvt.setup' = 'Configurando MATVT: primero se le permite mostrarse sobre otras apps y después se activa su servicio...'
'inst.matvt.ok' = 'MATVT está listo. Pulsa el botón Info del mando (o la tecla configurada) para mostrar u ocultar el puntero. Si el mando deja de responder, usa ATools > Deshacer, o conecta un ratón USB y desactiva MATVT en Ajustes > Accesibilidad.'
'inst.matvt.fail' = 'No se pudo terminar la configuración de MATVT automáticamente. En la TV: primero Ajustes > Aplicaciones > Acceso especial > Mostrar sobre otras apps > MATVT: permitir; solo después Ajustes > Accesibilidad > MATVT: activar.'
'dev.title' = '¿Con qué tipo de dispositivo quieres trabajar?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV boxes...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind y otras TV con Alice)'
'dev.salute' = 'Salute TV - Sber  (TV con StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, televisores Fire TV Edition)'
'dev.phone' = 'Smartphone o tablet Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Otro sistema de TV (Samsung Tizen, LG webOS, Roku, Hisense VIDAA): qué se puede hacer'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Teléfono / tablet Android'
'dev.detected' = 'El dispositivo conectado parece: {0}.'
'dev.switch' = '¿Cambiar el tipo de dispositivo a ese (recomendado)?'
'main.devtype' = 'Tipo de dispositivo: {0}'
'main.changedev' = 'Cambiar el tipo de dispositivo'
'other.title' = 'Otros sistemas de TV'
'other.why' = 'Samsung Tizen, LG webOS, Roku y Hisense VIDAA no permiten gestionar sus apps desde un ordenador (no tienen ADB). Sus herramientas de desarrollo requieren una cuenta del fabricante y no pueden quitar ni desactivar apps del sistema, así que ATools no puede limpiarlos. Lo que sí puedes hacer es desactivar el rastreo y la publicidad en sus menús (los nombres varían según modelo y año):'
'other.tizen' = 'Samsung (Tizen): Ajustes > Asistencia (o General y privacidad) > Términos y privacidad: desactiva Servicios de información de visualización, Publicidad basada en intereses y Servicios de reconocimiento de voz.'
'other.webos' = 'LG (webOS): Ajustes > Todos los ajustes > General > Sistema > Ajustes adicionales: desactiva Live Plus y Promoción de inicio. En Acuerdos de usuario retira Información de visualización, Información de voz y Publicidad basada en intereses.'
'other.roku' = 'Roku: Ajustes > Privacidad > Experiencia de Smart TV: desactiva "Usar información de las entradas de la TV". Ajustes > Privacidad > Publicidad: activa "Limitar el seguimiento de anuncios".'
'other.vidaa' = 'Hisense (VIDAA): Ajustes > Sistema / Asistencia > Privacidad: desactiva la información de visualización (contenido inteligente / ACR) y la personalización de anuncios.'
'other.router' = 'El mejor bloqueador para estas TV: pon en el router un DNS que bloquee anuncios, como AdGuard DNS (94.140.14.14 y 94.140.15.15), o usa Pi-hole / AdGuard Home. Así se bloquean anuncios y rastreo en todos los dispositivos de casa.'
'other.android' = 'Si tu TV en realidad usa Android TV / Google TV, YaOS, Salute TV o Fire OS, elige ese tipo: entonces funciona todo en ATools.'
'help.phone.1' = 'Ajustes > Información del teléfono: pulsa 7 veces "Número de compilación" hasta que diga que eres desarrollador (Xiaomi: "Versión de MIUI" / "Versión del SO"; Samsung: Información del teléfono > Información de software > Número de compilación).'
'help.phone.2' = 'Ajustes > Sistema > Opciones de desarrollador (Xiaomi: Ajustes adicionales > Opciones de desarrollador): activa "Depuración USB". Xiaomi también necesita "Depuración USB (ajustes de seguridad)" e "Instalar vía USB" para instalar apps (requieren cuenta Mi y tarjeta SIM).'
'help.phone.3' = 'Conecta el teléfono con un cable USB (elige "Transferencia de archivos" si lo pide) y usa la opción [4] USB. O usa la "Depuración inalámbrica" (Android 11+) con la opción [3]: teléfono y PC en la misma Wi-Fi.'
'help.phone.4' = 'Acepta "¿Permitir depuración USB?" en el teléfono y marca "Permitir siempre desde este ordenador".'
'help.phone.5' = 'Si Windows no ve el teléfono: prueba otro cable / puerto USB; los Samsung pueden necesitar el controlador USB de Samsung y otras marcas el controlador USB de Google.'
'help.yaos.1' = 'Ajustes > Dispositivo > Acerca de (los nombres varían): pulsa OK 7 veces sobre el número de compilación para desbloquear las opciones de desarrollador y activa "Depuración USB" / "ADB".'
'help.yaos.2' = 'En firmwares de 2025 en adelante el interruptor suele faltar. Muchas TV con YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) usan placas CVTE con menú de ingeniería: con un mando IR con botón Menu, mantén Menu ~1 s, suelta y pulsa Izquierda Arriba Izquierda Arriba y luego Atrás (otros códigos: Menu 1 1 4 7, o Entrada 2 5 8 0). Luego DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'PELIGRO: no toques nada más en el menú de ingeniería: Panel Type, LVDS, Shipping / Board Init y Aging mode pueden estropear la imagen para siempre.'
'help.yaos.4' = 'Tras activar ADB desenchufa la TV unos 10 segundos. Las TV compradas a plazos / por suscripción bloquean la instalación de apps hasta terminar de pagarlas.'
'help.yaos.5' = 'Busca la IP de la TV en sus ajustes de red o en el router y conéctate con [1] o [2]. Nota: YaOS guarda las apps desactivadas con retraso; usa Reiniciar de ATools (espera) en lugar de desenchufar.'
'help.salute.1' = 'StarOS 1.71+: copia el ID del dispositivo en Ajustes > Acerca de, entra en developers.sber.ru/studio con el mismo Sber ID, añade el dispositivo en "Mis dispositivos", activa ADB allí y reinicia la TV.'
'help.salute.2' = 'SberBox / StarOS sobre Android 13: pulsa 7 veces el número de compilación y activa la depuración por Wi-Fi. El puerto 5555 se cierra en cada reinicio: actívalo de nuevo cada vez.'
'help.salute.3' = 'La pantalla de inicio de Salute TV nunca debe desactivarse (bucle infinito de recuperación). ATools solo la sustituye mediante el servicio del botón Inicio de un launcher.'
'help.fire.1' = 'Ajustes > Mi Fire TV > Acerca de: pulsa OK 7 veces sobre el nombre del dispositivo hasta que diga que eres desarrollador.'
'help.fire.2' = 'Ajustes > Mi Fire TV > Opciones para desarrolladores: activa "Depuración ADB".'
'help.fire.3' = 'Dirección IP: Ajustes > Mi Fire TV > Acerca de > Red. Fire OS no permite desactivar la pantalla de inicio de Amazon; ATools usa el servicio del botón Inicio de un launcher.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Ajustes > Contraseñas y seguridad > Autorización y revocación: revoca "msa". Ajustes > Contraseñas y seguridad > Privacidad > Servicios de anuncios: desactiva los anuncios personalizados. En Administrador de archivos, Seguridad, Música, Vídeo, Temas, Descargas y Limpiador abre sus ajustes y desactiva "Recibir recomendaciones".'
'privp.samsung' = 'Samsung: Ajustes > Privacidad > Servicio de personalización: desactivado. Ajustes > Privacidad > Otros ajustes de privacidad > Anuncios: elimina el ID de publicidad. Mantén pulsada la pantalla de inicio > desliza a la derecha: desactiva Samsung Free. Desactiva las notificaciones de marketing de Galaxy Store y apps de Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: desactiva "Obtener recomendaciones" / "Recomendaciones de contenido" en los ajustes de Administrador de archivos, Música, Vídeo, Tienda de temas, App Market y el navegador; Ajustes > Privacidad > Anuncios: desactivado.'
'privp.vivo' = 'Vivo: desactiva las recomendaciones en i Manager, V-Appstore y los ajustes del navegador; Ajustes > Seguridad y privacidad > Anuncios: desactivado.'
'privp.transsion' = 'Tecno / Infinix / itel: desactiva notificaciones y recomendaciones en Phone Master, Palm Store y Phoenix. La telemetría del sistema Transsion va a *.shalltry.com y *.transsion-os.com: bloquea esos dominios con RethinkDNS (lista de bloqueo personalizada).'
'privp.general' = 'Todos los teléfonos: Ajustes > Google > Anuncios: elimina el ID de publicidad. Activa el DNS privado que bloquea anuncios (Ajustes extra > 1): elimina la mayoría de anuncios dentro de apps del sistema que no se pueden desinstalar. Para una app que debe quedarse pero muestra anuncios, bloquea su internet con el cortafuegos de RethinkDNS (Instalar apps útiles).'
'uad.loading' = 'Actualizando la lista comunitaria de limpieza (Universal Android Debloater, unos 3 MB)...'
'uad.failed' = 'No se pudo obtener la lista comunitaria; se continúa con las listas propias de ATools.'
'uad.count' = 'Lista comunitaria: {0} paquetes conocidos.'
'scan.uadcat' = 'Lista comunitaria'
'scan.uadsum' = 'Lista comunitaria: {0} apps instaladas más están marcadas como "recomendado quitar" y {1} como "avanzado".'
'scan.uadreview' = '¿Revisar ahora las {0} apps "recomendadas" de la lista comunitaria?'
'scan.uadadv' = '¿Revisar también las {0} "avanzadas" (normalmente seguras, pero pueden quitar funciones que uses)?'
'lbl.repl' = 'Sustituto (en Instalar apps útiles):'
'list.factory' = 'Menú de servicio / fábrica: no lo abras nunca (puede cambiar ajustes de fábrica o estropear las entradas).'
'home.notallowed' = 'En este sistema la pantalla de inicio de fábrica no debe desactivarse (puede causar un bucle de recuperación / arranque). El nuevo launcher toma el botón Inicio con su servicio de accesibilidad.'
'home.wifiowner' = 'Las redes Wi-Fi guardadas pertenecen a {0}: desactivarlo las borraría. Cancelado.'
'reboot.sync' = 'Esperando 15 segundos para que Android guarde los cambios antes de reiniciar...'
'dns.tvnote' = 'En algunas TV (sobre todo YaOS / Salute TV y algunas apps de streaming) el DNS privado rompe servicios: si algo deja de funcionar, elige Desactivado.'
'cat.adblock' = 'Bloqueo de anuncios'
'cat.replace' = 'Sustitutos sin anuncios de apps del sistema'
'restore.thisdev' = 'este dispositivo'
'restore.showall' = 'Mostrar copias de todos los dispositivos'
'restore.nonefordev' = 'Aún no hay copias de este dispositivo: se muestran las de todos (solo se reactivan las apps que existen en este dispositivo).'
'main.mic' = 'Micrófono: qué apps pueden escuchar, activarlo / desactivarlo'
'mic.title' = 'Micrófono'
'mic.explain' = 'Cada app de abajo ha pedido a Android permiso para usar el micrófono. ON = puede grabar cuando se ejecuta; OFF indica por qué no puede. Los cambios se registran y se pueden deshacer (menú principal 9).'
'mic.tvnote' = 'En la mayoría de las TV el micrófono está en el mando: el botón de voz envía el sonido a la app de asistente de voz (marcada abajo). Bloquear esa app desactiva la búsqueda por voz.'
'mic.reading' = 'Comprobando el acceso al micrófono...'
'mic.sys.on' = 'Interruptor de micrófono del sistema: ON'
'mic.sys.off' = 'Interruptor de micrófono del sistema: OFF - ninguna app puede grabar'
'mic.sys.turnoff' = 'Poner OFF el interruptor de micrófono del sistema (bloquea todas las apps a la vez)'
'mic.sys.turnon' = 'Poner ON el interruptor de micrófono del sistema'
'mic.summary' = '{0} app(s) pueden usar el micrófono, {1} no.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (app desactivada)'
'mic.off.revoked' = 'OFF (permiso retirado)'
'mic.off.blocked' = 'OFF (bloqueada)'
'mic.main' = 'asistente de voz'
'mic.lastused' = 'último uso hace {0}'
'mic.inuse' = 'USANDO EL MICRÓFONO AHORA'
'mic.none' = 'Ninguna app instalada pide el micrófono.'
'mic.prompt' = 'Número de app para detalles, o una letra'
'mic.allon' = 'Volver a permitir el micrófono a todas las apps bloqueadas (reactiva los asistentes de voz desactivados)'
'mic.alloff' = 'Bloquear el micrófono a todas las apps salvo las esenciales (llamadas, Bluetooth)'
'mic.allow' = 'Permitir el micrófono'
'mic.block' = 'Bloquear el micrófono (la app sigue funcionando, solo no puede grabar)'
'mic.allowed' = 'Micrófono permitido: {0}'
'mic.blocked' = 'Micrófono bloqueado: {0}'
'mic.failed' = 'El dispositivo no aceptó el cambio para {0}.'
'mic.essential' = 'Necesaria para llamadas / auriculares Bluetooth: no se cambia.'
'mic.perm' = 'Permiso: {0}'
'mic.op' = 'Bloqueo (app-ops): {0}'
'mic.granted' = 'concedido'
'mic.notgranted' = 'no concedido'
'mic.sys.failed' = 'El dispositivo no aceptó el cambio (puede que este modelo no tenga interruptor de micrófono del sistema).'
'mic.done' = 'Hecho: {0} app(s) cambiadas.'
'inst.tvbro.tip' = 'TV Bro: el bloqueo de anuncios está activado por defecto (Ajustes > Bloqueo de anuncios: listas de filtros, activar / desactivar). Se actualiza solo desde su página de GitHub, sin Play Store.'
'main.wake' = '¿Por qué se encendió la TV sola? (comprobación de encendido)'
'main.remote' = 'Mando a distancia y escritura desde el teclado del PC'
'main.net' = 'Uso de Internet: qué apps envían y reciben datos'
'main.bg' = 'Actividad en segundo plano: que las apps no funcionen cuando no se usan'
'main.perms' = 'Permisos: cámara, ubicación, contactos, archivos, superposiciones...'
'wake.title' = 'Comprobación de encendido: ¿por qué se encendió la TV?'
'wake.reading' = 'Leyendo los registros de energía, HDMI-CEC y eventos de la TV...'
'wake.uptime' = 'Funcionando {0} desde el último arranque. Motivo del arranque: {1}'
'wake.recentboot' = 'La TV se reinició hace {0}: un reinicio (por ejemplo, una actualización nocturna) puede parecer que se encendió sola.'
'wake.power' = 'Servicio de energía de Android:'
'wake.reason.hdmi' = 'El último encendido vino de HDMI-CEC: un dispositivo conectado pidió a la TV que se encendiera.'
'wake.reason.button' = 'El último encendido vino de un botón (mando o TV).'
'wake.reason.app' = 'El último encendido lo pidió una app o un servicio del sistema (transmisión, Google Home, un temporizador...).'
'wake.cec' = 'Órdenes de "encender" por HDMI-CEC recibidas de dispositivos conectados:'
'wake.cec.none' = 'No hay órdenes de "encender" por HDMI-CEC en el registro reciente de la TV.'
'wake.cec.from' = '{0} orden(es) de encendido desde: {1}'
'wake.dev.play' = 'un reproductor (PC, consola, reproductor multimedia)'
'wake.dev.rec' = 'un grabador'
'wake.dev.tuner' = 'un decodificador / sintonizador'
'wake.dev.audio' = 'una barra de sonido / receptor AV'
'wake.dev.other' = 'otro dispositivo HDMI'
'wake.screen' = 'Últimos eventos de pantalla encendida / apagada:'
'wake.screen.none' = 'El registro de eventos no tiene encendidos / apagados de pantalla (solo guarda las últimas horas).'
'wake.alarms' = 'Apps que despiertan más a menudo el procesador de la TV (desde el arranque):'
'wake.tips' = 'Otras causas habituales: enviar contenido o "Ver en la TV" desde un móvil de casa (Chromecast integrado puede encender la TV), rutinas de Google Home, el temporizador de encendido de la TV, el modo de espera en red ("encender por Wi-Fi / LAN" en los ajustes de energía) y actualizaciones instaladas de noche.'
'wake.opt.cec' = 'Ajustes de HDMI-CEC (impedir que los dispositivos enciendan la TV)'
'wake.opt.bg' = 'Restringir la actividad en segundo plano de las apps'
'remote.title' = 'Mando a distancia'
'remote.help' = 'Flechas = mover, Enter = OK, Esc / Retroceso = Atrás, Inicio o H = Inicio, + / - = volumen, M = silencio, Espacio o P = reproducir / pausa, I = información, S = ajustes, T = escribir texto, Supr = borrar un carácter, Q = salir.'
'remote.typeprompt' = 'Texto para escribir en la TV (Enter = enviar, vacío = cancelar)'
'remote.ascii' = 'La entrada de texto de la TV solo acepta letras latinas, dígitos y símbolos: se omitieron los demás caracteres.'
'remote.sent' = 'Escritos {0} carácter(es).'
'net.title' = 'Uso de Internet por app'
'net.reading' = 'Leyendo las estadísticas de red...'
'net.none' = 'Este dispositivo no ofrece estadísticas de red por app.'
'net.since' = 'Datos desde {0}. Descarga (v) / subida (^) por app, todas las redes:'
'net.explain' = 'Las apps de streaming descargan mucho: es normal. Las subidas de apps que nunca usas, o de apps marcadas (amarillo), suelen ser telemetría o anuncios.'
'net.total' = 'Total: {0} descargados, {1} subidos.'
'net.prompt' = 'Número de app para acciones, o una letra'
'net.uid' = 'usuario del sistema {0}'
'bg.title' = 'Actividad en segundo plano'
'bg.explain' = 'Las apps restringidas no pueden ejecutar servicios ni tareas en segundo plano ni iniciarse solas; siguen funcionando normalmente al abrirlas. Útil para apps de fábrica que no se pueden desactivar. Se registra: deshacer con el menú principal 9.'
'bg.reading' = 'Leyendo los ajustes de segundo plano...'
'bg.restricted' = 'RESTRINGIDA'
'bg.normal' = 'normal'
'bg.none' = 'No hay apps sugeridas: usa S para buscar cualquier app.'
'bg.restrictall' = 'Restringir todas las apps sugeridas'
'bg.unrestrictall' = 'Quitar todas las restricciones de segundo plano'
'bg.search' = 'Buscar cualquier app instalada'
'bg.searchprompt' = 'Parte del nombre del paquete'
'bg.nomatch' = 'Ninguna app instalada coincide.'
'bg.done.on' = 'Segundo plano restringido: {0}'
'bg.done.off' = 'Segundo plano permitido: {0}'
'bg.failed' = 'El dispositivo no aceptó el cambio para {0}.'
'bg.skip' = '{0}: omitida (pantalla de inicio, teclado, asistente de voz, instalada por ATools o esencial).'
'bg.count' = '{0} app(s) cambiadas.'
'perm.title' = 'Permisos'
'perm.explain' = 'Qué apps pueden usar funciones sensibles. Elige un grupo para ver sus apps. Bloquear retira el permiso y además lo bloquea en app-ops, para que la app no pueda recuperarlo sin más. Se registra: deshacer con el menú principal 9.'
'perm.reading' = 'Leyendo permisos...'
'perm.g.camera' = 'Cámara'
'perm.g.location' = 'Ubicación'
'perm.g.contacts' = 'Contactos'
'perm.g.files' = 'Fotos, vídeos y archivos'
'perm.g.overlay' = 'Mostrar sobre otras apps'
'perm.g.install' = 'Instalar otras apps'
'perm.g.sms' = 'Mensajes SMS'
'perm.g.calls' = 'Registro de llamadas'
'perm.g.phone' = 'Identidad del teléfono (IMEI, número)'
'perm.g.mic' = 'Micrófono (abre la pantalla de Micrófono)'
'perm.count' = '{0} con acceso, {1} sin acceso'
'perm.access' = 'ACCESO'
'perm.blocked' = 'sin acceso'
'perm.none' = 'Ninguna app instalada pide esto.'
'perm.allow' = 'Permitir'
'perm.block' = 'Bloquear'
'perm.allowed' = 'Permitido: {0}'
'perm.blockdone' = 'Bloqueado: {0}'
'perm.blockall' = 'Bloquear para todas las apps de la lista salvo las esenciales'
'mic.rec' = 'Reconocedor de voz: qué app convierte la voz en texto'
'mic.rec.title' = 'Reconocedor de voz'
'mic.rec.explain' = 'Apps como SmartTube envían tu voz a esta app para convertirla en texto. El reconocedor de Google puede necesitar Google TV Home; uno sin conexión como FUTO Voice Input funciona sin él. Se registra: deshacer con el menú principal 9.'
'mic.rec.current' = 'Reconocedor de voz actual: {0}'
'mic.rec.none' = 'No se encontraron reconocedores de voz en este dispositivo.'
'mic.rec.done' = 'Reconocedor de voz: {0}.'
'inst.futo.tip' = 'FUTO Voice Input: ábrelo una vez en el dispositivo para terminar la configuración y descargar el modelo de voz. Luego elígelo en Micrófono > V (reconocedor de voz). Si Android pregunta qué app usar para la entrada de voz, elige FUTO Voice Input. Si no oye nada, la TV no le pasa el micrófono del mando: vuelve a Google ahí mismo.'
'main.open' = 'Abrir una app en la TV'
'open.title' = 'Abrir una app'
'open.prompt' = 'Número de app para abrirla, o texto para filtrar la lista (Enter = volver)'
'open.filter' = 'Filtro: "{0}" ({1} apps)'
'open.none' = 'Ninguna app coincide.'
'con.exit' = 'Para volver al menú principal: escribe exit, o pulsa Esc con la línea vacía, o Ctrl+C. Flechas arriba / abajo = comandos anteriores.'
}


$Script:Strings['zh'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'; 'yn.no' = '[y/N]'; 'yn.invalid' = '请输入 y（是）或 n（否）。'
'key.invalid' = '请选择：'; 'pause' = '按回车键继续'; 'choice' = '你的选择'; 'back' = '返回'
'cancelled' = '已取消。'; 'invalid.number' = '编号无效。'; 'continue.anyway' = '仍要继续吗？'; 'installed' = '已安装'
'downloading' = '正在下载...'; 'download.failed' = '下载失败：'; 'report.saved' = '已保存到：{0}'; 'log.fail' = '无法写入更改记录。'
'tv.refused' = '电视拒绝了操作：'; 'bye' = '已断开连接。为了安全，你可以在电视上再次关闭“USB 调试”（设置 > 系统 > 开发者选项）。'
'start.reconnect' = '正在重新连接上次使用的电视（{0}）...'

'adb.title' = 'ADB（Android 调试桥）'
'adb.explain' = 'ADB 是 Google 官方的 Android 设备通信工具。它是一个便携文件夹（约 7 MB），解压到本程序旁边，不会在 Windows 上安装任何东西。下载即表示你接受 Google Platform-Tools 许可协议。'
'adb.download' = '现在下载吗？'; 'adb.needed' = '此操作需要 ADB。'; 'adb.notfound' = '解压后未找到 adb.exe。'
'adb.ready' = 'ADB 已就绪。'; 'adb.sigok' = 'adb.exe 数字签名有效（{0}）。'; 'adb.signo' = '无法验证 adb.exe 的数字签名（{0}）。'

'find.nolan' = '未找到家庭网络适配器（只有 VPN / 虚拟网卡）。请手动输入电视的 IP 地址。'
'find.scanning' = '正在 {0} 中搜索 Android 设备...'
'find.none' = '未找到电视。请确认已开启“USB 调试”且电视与电脑在同一网络，或手动输入 IP。'
'find.found' = '找到：'; 'find.pick' = '要连接的编号（回车 = 1）'

'conn.title' = '连接电视'
'conn.last' = '连接上次的电视（{0}）'; 'conn.search' = '自动搜索我的网络'; 'conn.typeip' = '输入电视的 IP 地址'
'conn.pair' = '使用配对码配对（“无线调试”，较新固件）'; 'conn.usb' = '设备通过 USB 线连接'; 'conn.help' = '如何在电视上开启调试？'
'conn.ipprompt' = 'IP 地址（例如 192.168.1.23 或 192.168.1.23:5555）'; 'conn.connecting' = '正在连接 {0} ...'
'conn.unreachable' = '无法连接到该地址的电视。'; 'conn.unreachable.hint' = '请检查 IP 地址、电视是否开机以及调试是否已开启。“无线调试”使用不同的端口——请使用搜索或配对功能。'
'conn.lookattv' = '请看电视：应出现“允许 USB 调试吗？”提示框。'; 'conn.allow' = '勾选“始终允许这台计算机”并选择“允许”。最多等待 2 分钟...'
'conn.notauth' = '电视未授权这台电脑。'; 'conn.notauth.hint' = '如果没有出现提示框，请在电视上关闭再重新打开调试，然后重试。'
'conn.ok' = '已连接到 {0}。'; 'conn.lost' = '与电视的连接已断开，正在重新连接...'; 'usb.none' = '未找到 USB 设备。'
'pair.explain' = '在电视上：开发者选项 > 无线调试 >“使用配对码配对设备”。它会显示 IP:端口 和 6 位配对码。'
'pair.hostport' = '配对框中显示的 IP:端口'; 'pair.code' = '6 位配对码'; 'pair.ok' = '配对成功。'
'pair.next' = '现在请使用无线调试主界面上显示的 IP:端口（端口不同）。'; 'pair.connectport' = '无线调试主界面的 IP:端口'
'pair.fail' = '配对失败。配对码很快会过期——请重新打开配对框再试。'

'help.title' = '开启调试（只需一次）'
'help.1' = '1. 设置 > 系统 > 关于（或 设备偏好设置 > 关于）。在“版本号”/“Android TV OS 版本”上按 7 次确认键，直到提示你已成为开发者。'
'help.2' = '2. 设置 > 系统 > 开发者选项：打开“USB 调试”。在很多电视上这也会允许通过 5555 端口进行网络连接。'
'help.3' = '3. 如果显示的是“无线调试”，请将其打开并使用配对功能。'
'help.4' = '4. 电视 IP：设置 > 网络和互联网 > 你的网络。如果无法打开设置，可在路由器的已连接设备列表中查找。'
'help.5' = '5. 电脑和电视必须在同一家庭网络中。电脑上的 VPN 应用可能会阻止局域网连接——请允许局域网访问或暂停 VPN。'
'help.6' = '6. 首次连接时电视会显示“允许 USB 调试吗？”：勾选“始终允许”并选择“允许”。'
'help.7' = '完成后可以再次关闭调试——这是最安全的做法。'

'main.connected' = '已连接：{0}（{1}）Android {2}'; 'main.notconnected' = '尚未连接电视——选择 [1]，或直接选择任何功能，程序会提示你连接。'
'main.connect' = '连接电视 / 切换电视'; 'main.scan' = '扫描广告软件、恶意软件和预装垃圾应用'
'main.list' = '已安装应用——带说明的完整列表（管理应用）'; 'main.install' = '安装实用应用（由本电脑下载，无需 Play 商店）'
'main.apk' = '从本电脑安装 APK / APKS / XAPK 文件'; 'main.home' = '主屏幕：更换启动器 / 停用原厂启动器'
'main.tweaks' = '优化：拦截广告的 DNS、HDMI-CEC 唤醒、动画、缓存'; 'main.backup' = '备份应用状态和设置'
'main.undo' = '撤销本程序所做的更改'; 'main.restore' = '从备份恢复应用状态'
'main.console' = 'ADB 命令控制台（高级）'; 'main.emergency' = '紧急：没有主屏幕 / 无法打开设置'
'main.reboot' = '重启电视'; 'main.lang' = '语言'; 'main.quit' = '退出'
'reboot.confirm' = '现在重启电视吗？'; 'reboot.done' = '电视正在重启。请等待约一分钟再进行下一步操作。'

'state.enabled' = '已启用'; 'state.disabled' = '已停用'; 'state.removed' = '已为用户移除'; 'state.absent' = '未安装'
'src.preinstalled' = '预装'
'lbl.package' = '包名'; 'lbl.type' = '类型'; 'lbl.risk' = '风险'; 'lbl.state' = '状态'; 'lbl.source' = '来源'; 'lbl.version' = '版本'
'lbl.whatitis' = '这是什么：'; 'lbl.youlose' = '你将失去：'
'act.disable' = '停用'; 'act.enable' = '启用'; 'act.remove' = '为用户移除（可恢复）'; 'act.uninstall' = '完全卸载'
'act.restore' = '重新安装（出厂副本）'; 'act.skip' = '跳过'; 'act.stop' = '停止'; 'act.open' = '在电视上打开'
'act.forcestop' = '立即强行停止'; 'act.settings' = '在电视上打开其设置页面'; 'act.cleardata' = '清除其全部数据（无法撤销）'
'app.disabled' = '已停用（撤销：主菜单 9）。'; 'app.enabled' = '已启用。'; 'app.removed' = '已为此用户移除（撤销：主菜单 9）。'
'app.restored' = '已重新安装。'; 'app.uninstalled' = '已卸载。'; 'app.tryremove' = '改为“为用户移除”（同样可恢复）吗？'
'app.backupapk' = '先保存一份 APK 吗（撤销时可重新安装）？'; 'app.nolaunch' = '此应用没有可在电视上打开的界面。'
'app.opened' = '已在电视上打开。'; 'app.stopped' = '已停止。'; 'app.settingsopen' = '其设置页面已在电视上打开。'
'app.clearwarn' = '这将永久删除该应用的数据、登录信息和设置，无法撤销。'; 'app.cleared' = '数据已清除。'
'home.iscurrent' = '此应用是当前的主屏幕。在没有其他主屏幕的情况下停用它，电视将没有主屏幕（可使用“紧急”选项修复）。'

'backup.title' = '备份'; 'backup.explain' = '将完整的应用列表（哪些已启用 / 停用）和所有 Android 设置保存到本电脑的 backups\<设备>\<日期和时间> 文件夹中。主菜单 0 可将每个应用恢复到这里记录的状态。'
'backup.saved' = '已保存 {0}'; 'backup.askapk' = '同时复制你自己安装的应用的 APK 文件吗？（可能需要一些时间）'
'backup.apkok' = '已保存 {1} 的 {0} 个 APK 文件'; 'backup.apkfail' = '无法复制 {0} 的 APK。'; 'backup.done' = '备份已保存到：{0}'

'scan.title' = '扫描广告软件、恶意软件和预装垃圾应用'; 'scan.reading' = '正在读取应用列表...'; 'scan.noread' = '无法读取应用列表。'
'scan.checksec' = '正在进行安全检查...'
'scan.summary' = '应用：{0}。已知广告/垃圾应用：{1}。安全发现：{2}。可疑名称：{3}。'
'scan.sechead' = '安全检查：'; 'scan.secfinding' = '安全发现'; 'scan.unrecognised' = '未识别'
'scan.unrec.info' = '不在本程序的列表中。名称暗示与广告、跟踪或推荐有关——只有在确定时才停用。'
'scan.unrec.lose' = '未知——可能没有影响，也可能是厂商功能。'
'scan.nothing' = '没有需要处理的活动项目。'; 'scan.review' = '现在逐一检查这 {0} 个活动项目吗？'
'scan.keys' = 'D = 停用（推荐；保留在电视上但无法运行），R = 为用户移除（可恢复），U = 完全卸载（你安装的应用），回车 = 跳过，Q = 停止。'
'scan.notfactory' = '单独安装——不属于出厂软件。'; 'scan.done' = '检查完成。'
'scan.updatenote' = '大型固件更新有时会重新启用已停用的应用——更新后请再次扫描。'
'sec.fakesys' = '{0}：名称像 Android / Google 系统组件，却是单独安装的——这是恶意软件常见的伪装。'
'sec.access' = '{0} 拥有无障碍权限：可以读取屏幕上的所有内容并模拟按键。如果是你选择的启动器 / 按键映射工具则属正常。'
'sec.notif' = '{0} 可以读取所有通知。'; 'sec.admin' = '{0} 是设备管理器（可以锁定设备并阻止卸载）。'
'sec.overlay' = '{0} 可以显示在其他应用上层（常用于弹出广告）。'; 'sec.installer' = '{0} 被允许安装其他应用。'
'sec.sideload' = '{0} 是从应用商店之外安装的。'
'sec.vo1d' = '在系统分区中发现了 Android.Vo1d 电视盒子恶意软件的文件。停用应用无法清除它——请刷入厂商官方固件。'
'sec.root' = '设备已获取 root（存在“su”）。只有在你自己操作的情况下才属正常。'

'list.title' = '已安装应用'; 'list.reading' = '正在读取所有已安装应用（几秒钟）...'
'list.legend' = 'ON / OFF / DEL = 状态。SYS = 出厂应用，SYS+ = 已更新的出厂应用，USER = 后来安装的。黄色 = 广告/垃圾应用，红色 = 可疑。'
'list.status' = '显示 {1} 个应用中的 {0} 个（{2}）。已知说明：{3} 个。'; 'list.textfilter' = '文本筛选：“{0}”'
'list.f.USER' = '你安装的 + 被标记的'; 'list.f.ALL' = '全部应用'; 'list.f.SYS' = '出厂应用'; 'list.f.OFF' = '已停用 / 已移除'
'list.find' = '查找文本'; 'list.export' = '导出为 CSV'; 'list.refresh' = '刷新'
'list.prompt' = '输入应用编号查看详情/操作，或输入字母'; 'list.findprompt' = '要查找的文本（回车 = 清除）'
'list.nodesc' = '暂无此包的说明。'; 'list.essential' = '这是关键系统组件。更改它可能导致电视无法正常使用。'

'cat.launchers' = '主屏幕（启动器）'; 'cat.vpn' = 'VPN / 代理'; 'cat.browsers' = '浏览器'; 'cat.media' = '视频和媒体'; 'cat.tools' = '工具'
'inst.title' = '安装实用应用'
'inst.explain' = '本电脑会从官方来源（开发者的 GitHub、F-Droid 或官方网站）下载每个应用，并直接安装到电视上。无需 Play 商店或 Google 账号。以这种方式安装的应用不会通过 Play 商店自动更新——再次运行此功能即可更新。'
'inst.prompt' = '要安装的编号（例如 2 或 2,7,9），B = 返回'; 'inst.skiptok' = '跳过“{0}”'
'inst.already' = '已安装（{0}）。'; 'inst.update' = '再次下载并安装最新版本（更新）吗？'
'inst.abi' = '电视处理器类型：{0}'; 'inst.fdroid' = 'F-Droid：版本 {0}'; 'inst.fdroidnone' = 'F-Droid 没有适合此电视处理器的版本。'
'inst.ghrelease' = 'GitHub 版本 {0}，文件 {1}'; 'inst.noapkasset' = '最新的 GitHub 版本（{0}）没有 APK 文件。'; 'inst.kodi' = 'Kodi {0}（{1}）'
'inst.lookupfail' = '找不到下载：'; 'inst.downloading' = '正在下载 {0}'; 'inst.toosmall' = '下载的文件太小——不是应用。'
'inst.saved' = '已保存 {0}（{1} MB）SHA-256：{2}'; 'inst.installing' = '正在安装到电视...'; 'inst.failed' = '安装失败：'
'inst.ok' = '已安装：{0}'; 'inst.okupdate' = '已安装（更新了已有的应用）。'
'inst.updatenote' = '以后要更新，请再次运行此功能（设置会保留）。'; 'inst.opennow' = '现在在电视上打开吗？'
'inst.tryplay' = '改为在电视上打开 Play 商店页面吗？'; 'inst.playopen' = 'Play 商店页面已在电视上打开。'
'inst.e.sig' = '已安装了来自其他来源（例如 Play 商店）且签名不同的副本。请先卸载该副本。'
'inst.e.abi' = '此文件适用于其他类型的处理器。'; 'inst.e.sdk' = '此应用需要比电视更新的 Android 版本。'
'inst.e.space' = '电视的可用存储空间不足。请尝试“优化 > 清除缓存”或卸载应用。'; 'inst.e.downgrade' = '已安装更新的版本。'
'inst.e.parse' = '文件不是有效的应用、已损坏，或是需要以 .apks / .xapk 形式安装的安装包。'

'apk.title' = '从本电脑安装应用文件'
'apk.warn' = '只安装来自开发者官方网站或 GitHub 的文件。来自随意下载站的 APK 是广告软件进入电视最常见的途径。支持：.apk（单个或多个拆分部分一起安装）、.apks 和 .xapk 安装包。'
'apk.dialog' = '选择要安装到电视的应用文件'; 'apk.typepath' = '未在窗口中选择文件——你也可以将文件粘贴或拖到此窗口中。'
'apk.path' = '文件路径（多个：“路径1” “路径2”）'; 'apk.notfound' = '未找到文件：{0}'
'apk.apkm' = '.apkm 文件由 APKMirror 加密，无法直接安装——请下载 .apk 或 .apks 版本。'
'apk.confirm' = '现在安装到电视吗？'; 'apk.multi' = '多个 .apk 文件：将作为一个拆分应用一起安装。'
'apk.bundleparts' = '已打开安装包：正在安装适合此电视的 {0} 个部分。'; 'apk.emptybundle' = '安装包中没有找到应用文件。'
'apk.bundlefail' = '无法打开安装包：'; 'apk.obb' = '已复制额外的游戏数据（OBB）。'

'home.title' = '主屏幕（启动器）'
'home.explain' = '选择一个无广告的主屏幕。程序会在本电脑上下载并安装它，让主页键打开它；如果原厂主屏幕不肯让出主页键，还可以停用原厂主屏幕（释放内存，并带有自动安全检查）。'
'home.current' = '当前主屏幕：{0}'; 'home.currentmark' = '当前主屏幕'; 'home.nohome' = '紧急备用界面——没有真正的主屏幕！'
'home.otherinstalled' = '此电视上安装的另一个主屏幕应用。'; 'home.stockdisabled' = '已停用的原厂主屏幕：{0}'
'home.menu.disablestock' = '立即停用原厂主屏幕（保留当前启动器）'; 'home.menu.restore' = '重新启用原厂主屏幕'
'home.needother' = '请先设置一个非原厂启动器（从列表中选择）。'
'home.installing' = '正在安装 {0}...'; 'home.notinstalled' = '无法安装该启动器。'
'home.openonce' = '先打开一次，让它完成首次设置（请在电视上接受所有提示）...'
'home.setting' = '正在将其设为默认主屏幕...'; 'home.isdefault' = '{0} 现在是默认主屏幕应用。'
'home.rejected' = '系统不接受其他默认主屏幕应用（在 Google TV 上很常见）。'
'home.testing' = '测试中：正在电视上按主页键...'; 'home.works' = '主页键现在会打开新的主屏幕。'
'home.stillopens' = '主页键仍然打开：{0}'
'home.offerstock' = '原厂主屏幕仍已安装并在后台运行。停用它可以释放内存，并阻止加载其广告 / 推荐内容。'
'home.disablestock.q' = '也停用原厂主屏幕吗？'
'home.options' = '原厂主屏幕仍然占用主页键。请选择解决方法：'
'home.opt.disable' = '停用原厂主屏幕（最可靠，释放内存；带自动安全检查）'
'home.opt.override' = '保留原厂主屏幕，让新启动器接管主页键（无障碍服务）'
'home.opt.leave' = '保持现状'
'home.override.on' = '主页键服务已开启。'; 'home.override.projectivy' = '在 Projectivy 中：设置 > 常规 >“Override current launcher”必须开启。'
'home.override.tvlauncher' = '在 TV Launcher 的设置中开启“Home key override”。'; 'home.override.manual' = '打开启动器的设置，开启其接管主页键的选项，然后按主页键。'
'home.override.none' = '{0} 没有主页键服务——请改用选项 1。'
'home.notahome' = '{0} 不是主屏幕应用。'; 'home.nostock' = '没有正在使用的原厂主屏幕。'
'home.disablestock.title' = '停用原厂主屏幕'; 'home.stocklist' = '将被停用：{0}'
'home.disablestock.warn' = '你将失去原厂主屏幕的推荐、广告和厂商快捷方式（在 Google TV 上还包括个人资料选择器和“为你推荐”标签）。应用、Play 商店、信号源和语音搜索仍可正常使用。之后需要从新启动器中打开设置。'
'home.settingsvisible' = '电视设置出现在应用列表中，因此新启动器可以打开它。'
'home.settingshidden' = '电视设置没有出现在应用列表中。请使用自带设置按钮的启动器（Projectivy 有），或使用主菜单 E > 打开设置。'
'home.emergencynote' = '如果出现问题：主菜单 [E] 紧急 可重新启用原厂主屏幕。'
'home.disablestock.confirm' = '现在停用吗？'; 'home.stockoff' = '原厂主屏幕已停用（{0} 个应用）。新启动器现在是你的主屏幕。'
'home.safety' = '安全检查失败：新启动器没有接管。正在重新启用原厂主屏幕...'; 'home.restoredstock' = '原厂主屏幕已恢复。'

'emerg.title' = '紧急——没有主屏幕 / 无法打开设置'
'emerg.explain' = '当电视显示黑屏或“没有主屏幕应用”，或者无法进入设置时使用（例如手动停用原厂启动器之后）。'
'emerg.noconn' = '未连接。请在路由器的已连接设备列表中找到电视的 IP，并使用“输入电视的 IP 地址”。如果你使用的是“无线调试”，请使用网络搜索（它能找到随机端口）。无法连接时：按遥控器上的设置/齿轮键、信号源键面板，或对语音助手说“打开设置”，然后进入 设置 > 应用 > 查看所有应用 > 显示系统应用 > 你的主屏幕应用 > 启用。'
'emerg.opt.home' = '重新启用原厂主屏幕，并让主页键恢复正常'; 'emerg.opt.settings' = '立即在屏幕上打开电视设置'
'emerg.opt.undoall' = '撤销本程序所做的更改'; 'emerg.enabled' = '已重新启用：{0}'
'emerg.result' = '已重新启用 {0} 个原厂应用。当前屏幕显示：{1}'; 'emerg.settingsopen' = '设置现在应已在电视上打开。'

'tw.title' = '优化'; 'tw.dns' = '使用私人 DNS 为整台电视拦截广告'; 'tw.cec' = 'HDMI-CEC：阻止其他设备开启电视'
'tw.anim' = '动画速度（让菜单更快）'; 'tw.cache' = '清除所有应用缓存（释放空间，安全）'; 'tw.privacy' = '隐私设置检查清单'
'tw.anim.off' = '关闭'; 'tw.anim.normal' = '正常'; 'tw.anim.done' = '已更改 3 项动画设置中的 {0} 项。'; 'tw.cache.done' = '应用缓存已清除。'
'dns.old' = '私人 DNS 需要 Android 9 或更高版本。'; 'dns.current' = '当前：模式={0}，服务器={1}'
'dns.explain' = '私人 DNS 会让整台电视通过一个过滤服务器解析网址，在所有应用中拦截广告和跟踪域名。它无法拦截与视频来自同一服务器的广告（例如 YouTube）。如果有功能失效，请选择“关闭”。'
'dns.adguard' = '拦截广告和跟踪器'; 'dns.mullvad' = '拦截广告和跟踪器'; 'dns.custom' = '自定义 DNS-over-TLS 主机名'
'dns.off' = '关闭（普通 DNS）'; 'dns.hostprompt' = '主机名（例如 dns.example.com）'; 'dns.badhost' = '这不是有效的主机名。'
'dns.ok' = '私人 DNS 已设为 {0}。'; 'dns.fail' = '电视不接受该设置。'; 'dns.offok' = '私人 DNS 已关闭。'
'cec.state' = 'CEC 已启用：{0}  收到 HDMI 指令时开机：{1}（全局设置：{2} / {3}）'
'cec.explain' = '游戏机、回音壁、机顶盒和部分电脑会发送 HDMI-CEC 指令开启电视。厂商也可能有自己的相关菜单（T-Link、Bravia Sync、Anynet+ 等）——也请检查一下。'
'cec.nowake' = '保留 CEC，但阻止设备唤醒电视'; 'cec.off' = '完全关闭 HDMI-CEC'; 'cec.on' = '完全重新开启 HDMI-CEC'
'cec.done' = '完成。'; 'cec.fail' = '此电视不允许从电脑进行更改——请使用电视自己的菜单。'
'priv.1' = '1. 设置 > 隐私 > 广告：删除或重置广告 ID，并关闭个性化广告。'
'priv.2' = '2. 设置 > 隐私 > 使用情况和诊断：关闭。'
'priv.3' = '3. 设置 > 隐私 > 位置信息：如果不需要请关闭。'
'priv.4' = '4. 厂商隐私菜单（通常在 设置 > 隐私、系统 或“用户协议”中）：撤回对“观看信息”、ACR / 内容识别和“用户体验计划”的同意。'
'priv.5' = '5. Google TV：设置 > 账号 > 你的账号 >“仅限应用模式”可移除所有推荐行。'
'priv.6' = '6. 设置 > 应用 > 安全 > 未知来源：除非需要，不要允许任何应用安装其他应用。'

'undo.title' = '撤销更改'; 'undo.none' = '此电视没有可撤销的更改。'; 'undo.all' = '全部撤销'; 'undo.one' = '逐个撤销'; 'undo.pick' = '选择编号'
'undo.pickprompt' = '要撤销的编号（例如 1,3）'; 'undo.ask' = '撤销 {0} {1} 吗？'; 'undo.done' = '已撤销：{0} {1}'; 'undo.fail' = '无法撤销：{0} {1}'
'undo.noapk' = '没有 {0} 的 APK 备份——请从其来源重新安装（“安装应用”菜单或 Play 商店）。'; 'undo.restartnote' = '部分更改需要重启电视后才能完全生效。'
'restore.title' = '从备份恢复应用状态'; 'restore.none' = '未找到备份。'; 'restore.pick' = '备份编号（回车 = 取消）'
'restore.nothing' = '备份时启用的所有应用目前仍处于启用状态。'; 'restore.count' = '有 {0} 个应用在备份时是启用的，但现在已关闭：'; 'restore.confirm' = '全部重新启用吗？'

'con.title' = 'ADB 命令控制台'
'con.warn' = '警告：在这里输入的命令会直接发送到电视，没有任何安全保护。部分命令（uninstall、clear、settings put、rm、wipe 等）可能无法撤销，甚至导致电视无法使用，而且不会被记录以便撤销。请只运行你理解的命令。'
'con.help' = '输入 adb 命令（例如“shell pm list packages”、“reboot”），或直接输入电视的 shell 命令（例如“pm list packages -d”、“dumpsys battery”）。“adb”和设备会自动添加。按 Esc 可停止正在运行的命令（例如 logcat）。输入 exit 退出。'
'con.accept' = '我明白——打开控制台吗？'; 'con.nointeractive' = '这里不支持交互式 shell——请直接输入命令。'
'con.nos' = '设备会自动选择——请不要输入“-s”。'; 'con.danger' = '此命令可能会更改或删除电视上的内容，并且可能无法撤销。'
'con.runanyway' = '仍要运行吗？'; 'con.stopped' = '已停止。'
'main.files' = '将文件从本电脑发送到电视的“下载”文件夹'
'files.title' = '发送文件到电视'
'files.explain' = '将本电脑上的文件或整个文件夹复制到电视的“下载”文件夹（/sdcard/Download）。视频、音乐、图片、APK、文档——任何类型的文件都可以。在电视上可用文件管理器（例如 Material Files）或 VLC、Kodi 等播放器打开。'
'files.pickfiles' = '选择文件'
'files.pickfolder' = '选择整个文件夹'
'files.show' = '查看电视“下载”文件夹中的内容'
'files.dialog' = '选择要发送到电视的文件'
'files.folderdialog' = '选择要发送到电视的文件夹'
'files.space' = '电视可用空间：{0} GB。待发送：{1} MB。'
'files.nospace' = '电视的可用空间可能不足。'
'files.esc' = '大文件可能需要一些时间。按 Esc 可取消当前文件。'
'files.sending' = '正在发送 {0} ...'
'files.ok' = '已发送：{0}'
'files.fail' = '无法发送：{0}'
'files.done' = '现在电视的 {1} 中有 {0} 个项目。'
'files.where' = '在电视上：打开文件管理器（“安装实用应用”中的 Material Files）或 VLC / Kodi，进入 Download 文件夹。'
'files.listing' = '电视上 {0} 的内容：'
'cat.games' = '游戏和游戏串流'
'inst.matvt.setup' = '正在设置 MATVT：先允许它显示在其他应用上层，然后开启它的服务...'
'inst.matvt.ok' = 'MATVT 已就绪。按遥控器上的 Info 键（或已设置的切换键）显示或隐藏鼠标指针。如果遥控器失去响应，请使用 ATools > 撤销，或插入 USB 鼠标，在 设置 > 无障碍 中关闭 MATVT。'
'inst.matvt.fail' = '无法自动完成 MATVT 的设置。请在电视上：先进入 设置 > 应用 > 特殊应用权限 > 显示在其他应用上层 > MATVT：允许；之后再进入 设置 > 无障碍 > MATVT：开启。'
'dev.title' = '你要处理哪种设备？'
'dev.tv' = 'Android TV / Google TV（TCL、索尼、飞利浦、小米、海尔、海信 Android、NVIDIA SHIELD、Chromecast、电视盒子等）'
'dev.yaos' = 'YaOS - Yandex TV（Yandex TV Station、Hartens、DEXP、Hyundai、Leff、Novex、Starwind 等带 Alice 的电视）'
'dev.salute' = 'Salute TV - Sber（StarOS 电视、SberBox）'
'dev.fire' = 'Amazon Fire TV（Fire TV Stick、Fire TV Cube、Fire TV Edition 电视）'
'dev.phone' = 'Android 手机或平板（三星、小米 / 红米 / POCO、realme / OPPO / 一加、vivo、传音 Tecno / Infinix / itel、摩托罗拉等）'
'dev.other' = '其他电视系统（三星 Tizen、LG webOS、Roku、海信 VIDAA）——能做什么'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS（Yandex TV）'
'dev.salute.short' = 'Salute TV（Sber）'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android 手机 / 平板'
'dev.detected' = '已连接的设备看起来是：{0}。'
'dev.switch' = '将设备类型切换为它吗（推荐）？'
'main.devtype' = '设备类型：{0}'
'main.changedev' = '更改设备类型'
'other.title' = '其他电视系统'
'other.why' = '三星 Tizen、LG webOS、Roku 和海信 VIDAA 不允许电脑管理其应用（没有 ADB）。它们的开发者工具需要厂商账号，且无法删除或停用系统应用，因此 ATools 无法为它们精简。你可以在菜单中关闭跟踪和广告（菜单名称因型号和年份而异）：'
'other.tizen' = '三星（Tizen）：设置 > 支持（或 常规和隐私）> 条款和隐私：关闭“观看信息服务”、“基于兴趣的广告”和“语音识别服务”。'
'other.webos' = 'LG（webOS）：设置 > 所有设置 > 常规 > 系统 > 附加设置：关闭 Live Plus 和“主页推广”。在“用户协议”中撤回“观看信息”、“语音信息”和“基于兴趣的广告”。'
'other.roku' = 'Roku：设置 > 隐私 > 智能电视体验：关闭“使用电视输入信息”。设置 > 隐私 > 广告：开启“限制广告跟踪”。'
'other.vidaa' = '海信（VIDAA）：设置 > 系统 / 支持 > 隐私：关闭观看信息（智能内容 / ACR）和广告个性化。'
'other.router' = '这些电视最好的广告拦截方法：把路由器的 DNS 设为拦截广告的 DNS，例如 AdGuard DNS（94.140.14.14 和 94.140.15.15），或运行 Pi-hole / AdGuard Home。这样家里所有设备的广告和跟踪都会被拦截。'
'other.android' = '如果你的电视其实运行的是 Android TV / Google TV、YaOS、Salute TV 或 Fire OS，请选择对应类型——ATools 的全部功能都可使用。'
'help.phone.1' = '设置 > 关于手机：连续点击“版本号”7 次，直到提示你已成为开发者（小米：点击“MIUI 版本”/“系统版本”；三星：关于手机 > 软件信息 > 编译编号）。'
'help.phone.2' = '设置 > 系统 > 开发者选项（小米：更多设置 > 开发者选项）：开启“USB 调试”。小米安装应用还需开启“USB 调试（安全设置）”和“USB 安装”（需要小米账号和 SIM 卡）。'
'help.phone.3' = '用 USB 线连接手机（如有提示选择“文件传输”），然后使用选项 [4] USB。也可以使用“无线调试”（Android 11+）配合选项 [3]——手机和电脑需在同一 Wi-Fi。'
'help.phone.4' = '在手机上接受“允许 USB 调试吗？”，并勾选“始终允许这台计算机”。'
'help.phone.5' = '如果 Windows 无法识别手机：换一根线 / USB 接口；三星手机可能需要三星 USB 驱动，其他品牌可能需要 Google USB 驱动。'
'help.yaos.1' = '设置 > 设备 > 关于（名称可能不同）：在版本号上按 7 次确认键解锁开发者选项，然后开启“USB 调试”/“ADB”。'
'help.yaos.2' = '2025 年及以后的固件常常没有这个开关。许多 YaOS 电视（Hartens、DEXP、Hyundai、Leff、Novex、Starwind 等）使用带工程菜单的 CVTE 主板：用带 Menu 键的红外遥控器按住 Menu 约 1 秒后松开，再按 左 上 左 上，然后按返回（其他代码：Menu 1 1 4 7，或 信号源 2 5 8 0）。然后 DEBUG > ADB ENABLE > On。'
'help.yaos.3' = '危险：工程菜单里不要碰任何其他选项——Panel Type、LVDS、Shipping / Board Init 和 Aging mode 可能永久损坏画面。'
'help.yaos.4' = '开启 ADB 后拔掉电视电源约 10 秒。以订阅 / 分期方式购买的电视在付清前会阻止安装应用。'
'help.yaos.5' = '在电视网络设置或路由器中找到电视 IP，然后用 [1] 或 [2] 连接。注意：YaOS 保存停用应用有延迟——请使用 ATools 的重启功能（会等待），不要直接拔电源。'
'help.salute.1' = 'StarOS 1.71+：在 设置 > 关于 中复制设备 ID，用同一个 Sber ID 登录 developers.sber.ru/studio，在“我的设备”中添加该设备，在那里开启 ADB 并重启电视。'
'help.salute.2' = 'SberBox / 基于 Android 13 的 StarOS：连续点击版本号 7 次，然后开启 Wi-Fi 调试。每次重启后 5555 端口都会关闭——每次都需要重新开启。'
'help.salute.3' = 'Salute TV 的主屏幕绝不能停用（会无限进入恢复模式）。ATools 只通过启动器的主页键服务来替代它。'
'help.fire.1' = '设置 > 我的 Fire TV > 关于：在设备名称上按 7 次确认键，直到提示你已成为开发者。'
'help.fire.2' = '设置 > 我的 Fire TV > 开发者选项：开启“ADB 调试”。'
'help.fire.3' = 'IP 地址：设置 > 我的 Fire TV > 关于 > 网络。Fire OS 不允许停用亚马逊主屏幕；ATools 改用启动器的主页键服务。'
'privp.xiaomi' = '小米 / 红米 / POCO：设置 > 密码与安全 > 授权管理：撤销“msa”。设置 > 密码与安全 > 隐私 > 广告服务：关闭个性化广告。在文件管理、安全中心、音乐、视频、主题、下载管理和清理中打开各自设置，关闭“获取推荐”。'
'privp.samsung' = '三星：设置 > 隐私 > 自定义服务：关闭。设置 > 隐私 > 其他隐私设置 > 广告：删除广告 ID。长按主屏幕 > 向右滑：关闭 Samsung Free。在 Galaxy Store 和三星应用中关闭营销通知。'
'privp.oppo' = 'OPPO / realme / 一加：在文件管理、音乐、视频、主题商店、软件商店和浏览器的设置中关闭“获取推荐”/“内容推荐”；设置 > 隐私 > 广告：关闭。'
'privp.vivo' = 'vivo：在 i 管家、应用商店和浏览器设置中关闭推荐；设置 > 安全与隐私 > 广告：关闭。'
'privp.transsion' = 'Tecno / Infinix / itel：在 Phone Master、Palm Store 和 Phoenix 中关闭通知和推荐。传音系统遥测数据会发送到 *.shalltry.com 和 *.transsion-os.com——用 RethinkDNS（自定义拦截列表）屏蔽这些域名。'
'privp.general' = '所有手机：设置 > Google > 广告：删除广告 ID。开启拦截广告的私人 DNS（优化 > 1）——它能去除大部分无法卸载的系统应用中的广告。对于必须保留但显示广告的应用，用 RethinkDNS 的防火墙阻止其联网（安装实用应用）。'
'uad.loading' = '正在更新社区精简列表（Universal Android Debloater，约 3 MB）...'
'uad.failed' = '无法获取社区精简列表——继续使用 ATools 自带的列表。'
'uad.count' = '社区精简列表：已知 {0} 个包。'
'scan.uadcat' = '社区列表'
'scan.uadsum' = '社区精简列表：另有 {0} 个已安装应用被标记为“推荐移除”，{1} 个为“高级”。'
'scan.uadreview' = '现在检查社区列表中的 {0} 个“推荐”应用吗？'
'scan.uadadv' = '也检查 {0} 个“高级”项目吗（通常安全，但可能移除你用到的功能）？'
'lbl.repl' = '替代应用（在“安装实用应用”中）：'
'list.factory' = '服务 / 工厂菜单——切勿打开（可能更改出厂设置或导致信号源失效）。'
'home.notallowed' = '在此系统上不能停用原厂主屏幕（可能导致恢复 / 启动循环）。新启动器改为通过无障碍服务接管主页键。'
'home.wifiowner' = '已保存的 Wi-Fi 网络属于 {0}——停用它会删除这些网络。已取消。'
'reboot.sync' = '等待 15 秒，让 Android 在重启前把更改保存到存储...'
'dns.tvnote' = '在部分电视上（尤其是 YaOS / Salute TV 和一些流媒体应用）私人 DNS 会导致服务失效——如有功能失效请选择“关闭”。'
'cat.adblock' = '广告拦截'
'cat.replace' = '系统应用的无广告替代品'
'restore.thisdev' = '此设备'
'restore.showall' = '显示所有设备的备份'
'restore.nonefordev' = '还没有此设备的备份——显示所有设备的备份（只会重新启用此设备上存在的应用）。'
'main.mic' = '麦克风：哪些应用能收听，开启 / 关闭'
'mic.title' = '麦克风'
'mic.explain' = '下面的每个应用都向 Android 申请过麦克风权限。ON = 运行时可以录音；OFF 会显示无法录音的原因。所有更改都会记录，可以撤销（主菜单 9）。'
'mic.tvnote' = '大多数电视的麦克风在遥控器上：语音键把声音发送给语音助手应用（下方已标记）。阻止该应用会关闭语音搜索。'
'mic.reading' = '正在检查麦克风访问权限...'
'mic.sys.on' = '系统麦克风开关：ON'
'mic.sys.off' = '系统麦克风开关：OFF——任何应用都不能录音'
'mic.sys.turnoff' = '关闭系统麦克风开关（一次阻止所有应用）'
'mic.sys.turnon' = '打开系统麦克风开关'
'mic.summary' = '{0} 个应用可以使用麦克风，{1} 个不能。'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF（应用已停用）'
'mic.off.revoked' = 'OFF（权限已撤销）'
'mic.off.blocked' = 'OFF（已阻止）'
'mic.main' = '语音助手'
'mic.lastused' = '上次使用：{0} 前'
'mic.inuse' = '正在使用麦克风'
'mic.none' = '没有已安装的应用请求麦克风。'
'mic.prompt' = '输入应用编号查看详情，或输入字母'
'mic.allon' = '重新允许所有被阻止的应用使用麦克风（并重新启用已停用的语音助手）'
'mic.alloff' = '阻止除必要应用（通话、蓝牙）外的所有应用使用麦克风'
'mic.allow' = '允许使用麦克风'
'mic.block' = '阻止使用麦克风（应用仍可运行，只是不能录音）'
'mic.allowed' = '已允许麦克风：{0}'
'mic.blocked' = '已阻止麦克风：{0}'
'mic.failed' = '设备未接受对 {0} 的更改。'
'mic.essential' = '通话 / 蓝牙耳机需要它——保持不变。'
'mic.perm' = '权限：{0}'
'mic.op' = '阻止开关（app-ops）：{0}'
'mic.granted' = '已授予'
'mic.notgranted' = '未授予'
'mic.sys.failed' = '设备未接受更改（此型号可能不支持系统麦克风开关）。'
'mic.done' = '完成：已更改 {0} 个应用。'
'inst.tvbro.tip' = 'TV Bro：广告拦截默认开启（设置 > 广告拦截：过滤列表、开 / 关）。它会从自己的 GitHub 页面自动更新，无需 Play 商店。'
'main.wake' = '电视为什么自己开机？（开机原因检查）'
'main.remote' = '遥控器，以及用电脑键盘打字'
'main.net' = '网络使用：哪些应用在收发数据'
'main.bg' = '后台活动：不让应用在不用时运行'
'main.perms' = '权限：相机、位置、通讯录、文件、悬浮窗...'
'wake.title' = '开机原因检查：电视为什么开机了？'
'wake.reading' = '正在读取电视的电源、HDMI-CEC 和事件日志...'
'wake.uptime' = '自上次启动以来已运行 {0}。启动原因：{1}'
'wake.recentboot' = '电视在 {0} 前重启过——重启（例如夜间更新）看起来就像自己开机。'
'wake.power' = 'Android 电源服务：'
'wake.reason.hdmi' = '最近一次唤醒来自 HDMI-CEC：某个已连接的设备要求电视开机。'
'wake.reason.button' = '最近一次唤醒来自按键（遥控器或电视）。'
'wake.reason.app' = '最近一次唤醒由应用或系统服务请求（投屏、Google Home、定时器...）。'
'wake.cec' = '从已连接设备收到的 HDMI-CEC“开机”命令：'
'wake.cec.none' = '电视最近的日志里没有 HDMI-CEC“开机”命令。'
'wake.cec.from' = '{0} 条开机命令，来自：{1}'
'wake.dev.play' = '播放设备（电脑、游戏机、电视盒）'
'wake.dev.rec' = '录像设备'
'wake.dev.tuner' = '机顶盒 / 调谐器'
'wake.dev.audio' = '回音壁 / 功放'
'wake.dev.other' = '其他 HDMI 设备'
'wake.screen' = '最近的屏幕开 / 关事件：'
'wake.screen.none' = '事件日志中没有屏幕开 / 关记录（只保留最近几个小时）。'
'wake.alarms' = '最常唤醒电视处理器的应用（自启动以来）：'
'wake.tips' = '其他常见原因：家里手机的投屏或“在电视上观看”（内置 Chromecast 可以唤醒电视）、Google Home 例行操作、电视自带的定时开机、网络待机（电源设置中的“通过 Wi-Fi / 有线网络开机”）以及夜间安装的更新。'
'wake.opt.cec' = 'HDMI-CEC 设置（禁止设备开启电视）'
'wake.opt.bg' = '限制应用的后台活动'
'remote.title' = '遥控器'
'remote.help' = '方向键 = 移动，Enter = 确定，Esc / Backspace = 返回，Home 或 H = 主页，+ / - = 音量，M = 静音，空格或 P = 播放 / 暂停，I = 信息，S = 设置，T = 输入文字，Delete = 删除一个字符，Q = 退出。'
'remote.typeprompt' = '要在电视上输入的文字（Enter = 发送，留空 = 取消）'
'remote.ascii' = '电视的文字输入只接受拉丁字母、数字和符号——其他字符已跳过。'
'remote.sent' = '已输入 {0} 个字符。'
'net.title' = '各应用的网络使用'
'net.reading' = '正在读取网络统计...'
'net.none' = '此设备不提供按应用的网络统计。'
'net.since' = '数据自 {0} 起。各应用下载（v）/ 上传（^），所有网络：'
'net.explain' = '流媒体应用下载量大是正常的。你从不使用的应用或被标记（黄色）的应用在上传数据，通常是遥测或广告。'
'net.total' = '合计：下载 {0}，上传 {1}。'
'net.prompt' = '输入应用编号进行操作，或输入字母'
'net.uid' = '系统用户 {0}'
'bg.title' = '后台活动'
'bg.explain' = '受限的应用不能在后台运行服务或任务，也不能自行启动；打开时仍能正常使用。适合无法停用的出厂应用。会记录更改，可用主菜单 9 撤销。'
'bg.reading' = '正在读取后台设置...'
'bg.restricted' = '已限制'
'bg.normal' = '正常'
'bg.none' = '没有建议的应用——按 S 查找任意应用。'
'bg.restrictall' = '限制所有建议的应用'
'bg.unrestrictall' = '解除所有后台限制'
'bg.search' = '查找任意已安装的应用'
'bg.searchprompt' = '包名的一部分'
'bg.nomatch' = '没有匹配的已安装应用。'
'bg.done.on' = '已限制后台：{0}'
'bg.done.off' = '已允许后台：{0}'
'bg.failed' = '设备未接受对 {0} 的更改。'
'bg.skip' = '{0}：已跳过（主屏幕、输入法、语音助手、由 ATools 安装或必要组件）。'
'bg.count' = '已更改 {0} 个应用。'
'perm.title' = '权限'
'perm.explain' = '哪些应用可以使用敏感功能。选择一个分组查看其中的应用。阻止会撤销权限，并在 app-ops 中屏蔽，应用无法轻易重新获得。会记录更改，可用主菜单 9 撤销。'
'perm.reading' = '正在读取权限...'
'perm.g.camera' = '相机'
'perm.g.location' = '位置'
'perm.g.contacts' = '通讯录'
'perm.g.files' = '照片、视频和文件'
'perm.g.overlay' = '显示在其他应用上层'
'perm.g.install' = '安装其他应用'
'perm.g.sms' = '短信'
'perm.g.calls' = '通话记录'
'perm.g.phone' = '手机身份（IMEI、号码）'
'perm.g.mic' = '麦克风（打开麦克风页面）'
'perm.count' = '{0} 个有权限，{1} 个无权限'
'perm.access' = '有权限'
'perm.blocked' = '无权限'
'perm.none' = '没有已安装的应用请求此权限。'
'perm.allow' = '允许'
'perm.block' = '阻止'
'perm.allowed' = '已允许：{0}'
'perm.blockdone' = '已阻止：{0}'
'perm.blockall' = '对列表中除必要应用外的所有应用阻止'
'mic.rec' = '语音识别器：由哪个应用把语音转成文字'
'mic.rec.title' = '语音识别器'
'mic.rec.explain' = 'SmartTube 等应用会把你的声音交给这个应用转成文字。Google 的识别器可能需要 Google TV Home；FUTO Voice Input 这类离线识别器则不需要。会记录更改，可用主菜单 9 撤销。'
'mic.rec.current' = '当前语音识别器：{0}'
'mic.rec.none' = '此设备上没有找到语音识别器。'
'mic.rec.done' = '语音识别器已设为 {0}。'
'inst.futo.tip' = 'FUTO Voice Input：先在设备上打开一次，完成设置并下载语音模型。然后在 麦克风 > V（语音识别器）中选择它。如果 Android 询问用哪个应用进行语音输入，请选 FUTO Voice Input。如果它什么都听不到，说明电视不把遥控器的麦克风交给它——在同一处切回 Google 即可。'
'main.open' = '在电视上打开应用'
'open.title' = '打开应用'
'open.prompt' = '输入应用编号打开，或输入文字筛选列表（Enter = 返回）'
'open.filter' = '筛选：“{0}”（{1} 个应用）'
'open.none' = '没有匹配的应用。'
'con.exit' = '返回主菜单：输入 exit，或在空行时按 Esc，或按 Ctrl+C。上 / 下方向键 = 之前的命令。'
}


$Script:Strings['ru'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Д/н]'; 'yn.no' = '[д/Н]'; 'yn.invalid' = 'Ответьте д (да) или н (нет).'
'key.invalid' = 'Выберите одно из:'; 'pause' = 'Нажмите Enter, чтобы продолжить'; 'choice' = 'Ваш выбор'; 'back' = 'Назад'
'cancelled' = 'Отменено.'; 'invalid.number' = 'Неверный номер.'; 'continue.anyway' = 'Всё равно продолжить?'; 'installed' = 'установлено'
'downloading' = 'Загрузка...'; 'download.failed' = 'Ошибка загрузки:'; 'report.saved' = 'Сохранено в: {0}'; 'log.fail' = 'Не удалось записать журнал изменений.'
'tv.refused' = 'Телевизор отказал:'; 'bye' = 'Отключено. Для безопасности можно снова выключить «Отладку по USB» на телевизоре (Настройки > Система > Для разработчиков).'
'start.reconnect' = 'Повторное подключение к последнему телевизору ({0})...'

'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB — официальный инструмент Google для работы с устройствами Android. Это переносная папка (около 7 МБ), которая распаковывается рядом с программой; в Windows ничего не устанавливается. Скачивая её, вы принимаете лицензию Google Platform-Tools.'
'adb.download' = 'Скачать сейчас?'; 'adb.needed' = 'Для этого действия нужен ADB.'; 'adb.notfound' = 'После распаковки adb.exe не найден.'
'adb.ready' = 'ADB готов.'; 'adb.sigok' = 'Цифровая подпись adb.exe действительна ({0}).'; 'adb.signo' = 'Не удалось проверить подпись adb.exe ({0}).'

'find.nolan' = 'Не найден адаптер домашней сети (только VPN / виртуальные). Введите IP-адрес телевизора вручную.'
'find.scanning' = 'Поиск устройств Android в сети {0} ...'
'find.none' = 'Телевизор не найден. Проверьте, что «Отладка по USB» включена и телевизор в той же сети, или введите его IP.'
'find.found' = 'Найдено:'; 'find.pick' = 'Номер для подключения (Enter = 1)'

'conn.title' = 'Подключение к телевизору'
'conn.last' = 'Подключиться к последнему телевизору ({0})'; 'conn.search' = 'Автоматически найти в моей сети'; 'conn.typeip' = 'Ввести IP-адрес телевизора'
'conn.pair' = 'Сопряжение по коду («Беспроводная отладка», новые прошивки)'; 'conn.usb' = 'Устройство подключено USB-кабелем'; 'conn.help' = 'Как включить отладку на телевизоре?'
'conn.ipprompt' = 'IP-адрес (например 192.168.1.23 или 192.168.1.23:5555)'; 'conn.connecting' = 'Подключение к {0} ...'
'conn.unreachable' = 'Не удалось связаться с телевизором по этому адресу.'; 'conn.unreachable.hint' = 'Проверьте IP-адрес, что телевизор включён и отладка включена. «Беспроводная отладка» использует другой порт — воспользуйтесь поиском или сопряжением.'
'conn.lookattv' = 'Посмотрите на телевизор: должно появиться окно «Разрешить отладку по USB?».'; 'conn.allow' = 'Отметьте «Всегда разрешать с этого компьютера» и выберите «Разрешить». Ожидание до 2 минут...'
'conn.notauth' = 'Телевизор не разрешил подключение этого ПК.'; 'conn.notauth.hint' = 'Если окно не появилось, выключите и снова включите отладку на телевизоре и повторите.'
'conn.ok' = 'Подключено к {0}.'; 'conn.lost' = 'Связь с телевизором потеряна — переподключение...'; 'usb.none' = 'USB-устройство не найдено.'
'pair.explain' = 'На телевизоре: Для разработчиков > Беспроводная отладка > «Подключить устройство с помощью кода». Будут показаны IP:порт и 6-значный код.'
'pair.hostport' = 'IP:порт из окна сопряжения'; 'pair.code' = '6-значный код'; 'pair.ok' = 'Сопряжение выполнено.'
'pair.next' = 'Теперь используйте IP:порт с главного экрана «Беспроводной отладки» (порт другой).'; 'pair.connectport' = 'IP:порт главного экрана «Беспроводной отладки»'
'pair.fail' = 'Сопряжение не удалось. Коды быстро истекают — откройте окно сопряжения снова и повторите.'

'help.title' = 'Включение отладки (один раз)'
'help.1' = '1. Настройки > Система > Об устройстве (или Настройки устройства > Об устройстве). Нажмите OK 7 раз на «Номер сборки» / «Сборка ОС Android TV», пока не появится сообщение, что вы стали разработчиком.'
'help.2' = '2. Настройки > Система > Для разработчиков: включите «Отладку по USB». На многих телевизорах это также разрешает сетевые подключения через порт 5555.'
'help.3' = '3. Если вместо этого есть «Беспроводная отладка», включите её и используйте сопряжение по коду.'
'help.4' = '4. IP телевизора: Настройки > Сеть и Интернет > ваша сеть. Если Настройки не открываются, посмотрите список подключённых устройств в роутере.'
'help.5' = '5. ПК и телевизор должны быть в одной домашней сети. VPN-приложения на ПК могут блокировать локальные подключения — разрешите доступ к локальной сети или приостановите их.'
'help.6' = '6. При первом подключении на телевизоре появится «Разрешить отладку по USB?»: отметьте «Всегда разрешать» и выберите «Разрешить».'
'help.7' = 'После работы отладку можно снова выключить — это самый безопасный вариант.'

'main.connected' = 'Подключено: {0}  ({1})  Android {2}'; 'main.notconnected' = 'Телевизор ещё не подключён — выберите [1] или любое действие, и программа спросит.'
'main.connect' = 'Подключиться к телевизору / сменить телевизор'; 'main.scan' = 'Поиск рекламного, вредоносного и лишнего ПО'
'main.list' = 'Установленные приложения — полный список с описаниями (управление)'; 'main.install' = 'Установить полезные приложения (скачивает этот ПК, без Play Маркета)'
'main.apk' = 'Установить файл APK / APKS / XAPK с этого ПК'; 'main.home' = 'Главный экран: заменить лаунчер / отключить стандартный'
'main.tweaks' = 'Настройки: DNS с блокировкой рекламы, включение по HDMI-CEC, анимации, кэш'; 'main.backup' = 'Резервная копия состояния приложений и настроек'
'main.undo' = 'Отменить изменения, сделанные программой'; 'main.restore' = 'Восстановить состояние приложений из резервной копии'
'main.console' = 'Консоль команд ADB (для опытных)'; 'main.emergency' = 'АВАРИЙНО: нет главного экрана / не открываются Настройки'
'main.reboot' = 'Перезагрузить телевизор'; 'main.lang' = 'Язык'; 'main.quit' = 'Выход'
'reboot.confirm' = 'Перезагрузить телевизор сейчас?'; 'reboot.done' = 'Телевизор перезагружается. Подождите около минуты перед следующим действием.'

'state.enabled' = 'включено'; 'state.disabled' = 'отключено'; 'state.removed' = 'удалено для пользователя'; 'state.absent' = 'не установлено'
'src.preinstalled' = 'предустановлено'
'lbl.package' = 'Пакет'; 'lbl.type' = 'Тип'; 'lbl.risk' = 'Риск'; 'lbl.state' = 'Состояние'; 'lbl.source' = 'Источник'; 'lbl.version' = 'Версия'
'lbl.whatitis' = 'Что это:'; 'lbl.youlose' = 'Вы потеряете:'
'act.disable' = 'Отключить'; 'act.enable' = 'Включить'; 'act.remove' = 'Удалить для пользователя (обратимо)'; 'act.uninstall' = 'Удалить полностью'
'act.restore' = 'Вернуть (заводская копия)'; 'act.skip' = 'Пропустить'; 'act.stop' = 'Стоп'; 'act.open' = 'Открыть на телевизоре'
'act.forcestop' = 'Принудительно остановить'; 'act.settings' = 'Открыть его страницу настроек на телевизоре'; 'act.cleardata' = 'Стереть все его данные (нельзя отменить)'
'app.disabled' = 'Отключено (отмена: главное меню 9).'; 'app.enabled' = 'Включено.'; 'app.removed' = 'Удалено для этого пользователя (отмена: главное меню 9).'
'app.restored' = 'Возвращено.'; 'app.uninstalled' = 'Удалено.'; 'app.tryremove' = 'Попробовать «удалить для пользователя» (тоже обратимо)?'
'app.backupapk' = 'Сначала сохранить копию APK (тогда отмена сможет переустановить приложение)?'; 'app.nolaunch' = 'У этого приложения нет экрана для открытия на телевизоре.'
'app.opened' = 'Открыто на телевизоре.'; 'app.stopped' = 'Остановлено.'; 'app.settingsopen' = 'Страница настроек открыта на телевизоре.'
'app.clearwarn' = 'Данные, входы и настройки приложения будут удалены навсегда. Это нельзя отменить.'; 'app.cleared' = 'Данные стёрты.'
'home.iscurrent' = 'Это приложение — ТЕКУЩИЙ ГЛАВНЫЙ ЭКРАН. Если отключить его без другого, телевизор останется без главного экрана (исправить можно через пункт АВАРИЙНО).'

'backup.title' = 'Резервная копия'; 'backup.explain' = 'Сохраняет полный список приложений (какие включены / отключены) и все настройки Android в папку backups\<устройство>\<дата и время> на этом ПК. Пункт 0 главного меню может вернуть каждое приложение в записанное здесь состояние.'
'backup.saved' = 'сохранено {0}'; 'backup.askapk' = 'Также скопировать APK приложений, установленных вами? (может занять время)'
'backup.apkok' = 'Сохранено APK-файлов: {0} ({1})'; 'backup.apkfail' = 'Не удалось скопировать APK {0}.'; 'backup.done' = 'Резервная копия сохранена в: {0}'

'scan.title' = 'Поиск рекламного, вредоносного и лишнего ПО'; 'scan.reading' = 'Чтение списка приложений...'; 'scan.noread' = 'Не удалось прочитать список приложений.'
'scan.checksec' = 'Проверки безопасности...'
'scan.summary' = 'Приложений: {0}.  Известное рекламное / лишнее ПО: {1}.  Находки безопасности: {2}.  Подозрительные названия: {3}.'
'scan.sechead' = 'Проверки безопасности:'; 'scan.secfinding' = 'Находка безопасности'; 'scan.unrecognised' = 'Не распознано'
'scan.unrec.info' = 'Нет в списках программы. Название намекает на рекламу, слежку или рекомендации — отключайте, только если уверены.'
'scan.unrec.lose' = 'Неизвестно — возможно ничего, возможно функция производителя.'
'scan.nothing' = 'Не осталось ничего активного для обработки.'; 'scan.review' = 'Просмотреть {0} активных элемента(ов) по одному?'
'scan.keys' = 'D = отключить (рекомендуется; остаётся на ТВ, но не запускается), R = удалить для пользователя (обратимо), U = удалить полностью (установленные вами), Enter = пропустить, Q = стоп.'
'scan.notfactory' = 'Установлено отдельно — не входит в заводское ПО.'; 'scan.done' = 'Просмотр завершён.'
'scan.updatenote' = 'Крупные обновления прошивки иногда снова включают отключённые приложения — после них запустите проверку ещё раз.'
'sec.fakesys' = '{0}: назван как системный компонент Android / Google, но установлен отдельно — типичная маскировка вредоносных программ.'
'sec.access' = '{0} имеет доступ к спецвозможностям: может читать всё на экране и нажимать кнопки. Нормально для выбранных вами лаунчеров / переназначения кнопок.'
'sec.notif' = '{0} может читать все уведомления.'; 'sec.admin' = '{0} — администратор устройства (может блокировать устройство и мешать удалению).'
'sec.overlay' = '{0} может показываться поверх других приложений (частый способ показа всплывающей рекламы).'; 'sec.installer' = '{0} может устанавливать другие приложения.'
'sec.sideload' = '{0} установлено не из магазина приложений.'
'sec.vo1d' = 'В системном разделе найдены файлы вредоносной программы Android.Vo1d для ТВ-приставок. Отключение приложений её не удалит — прошейте официальную прошивку производителя.'
'sec.root' = 'На устройстве есть root (найден «su»). Это нормально, только если вы сделали это сами.'

'list.title' = 'Установленные приложения'; 'list.reading' = 'Чтение всех установленных приложений (несколько секунд)...'
'list.legend' = 'ON / OFF / DEL = состояние.  SYS = заводское, SYS+ = обновлённое заводское, USER = установлено позже.  Жёлтый = реклама/лишнее, красный = подозрительное.'
'list.status' = 'Показано {0} из {1} приложений ({2}). Описания известны для {3}.'; 'list.textfilter' = 'Фильтр по тексту: «{0}»'
'list.f.USER' = 'установленные вами + отмеченные'; 'list.f.ALL' = 'все'; 'list.f.SYS' = 'заводские'; 'list.f.OFF' = 'отключённые / удалённые'
'list.find' = 'Найти текст'; 'list.export' = 'Экспорт в CSV'; 'list.refresh' = 'Обновить'
'list.prompt' = 'Номер приложения для подробностей/действий или буква'; 'list.findprompt' = 'Текст для поиска (Enter = сбросить)'
'list.nodesc' = 'Описание для этого пакета неизвестно.'; 'list.essential' = 'Это важный системный компонент. Его изменение может нарушить работу телевизора.'

'cat.launchers' = 'Главные экраны (лаунчеры)'; 'cat.vpn' = 'VPN / прокси'; 'cat.browsers' = 'Браузеры'; 'cat.media' = 'Видео и медиа'; 'cat.tools' = 'Инструменты'
'inst.title' = 'Установка полезных приложений'
'inst.explain' = 'Этот ПК скачивает каждое приложение из официального источника (GitHub разработчика, F-Droid или официальный сайт) и устанавливает прямо на телевизор. Play Маркет и аккаунт Google не нужны. Такие приложения не обновляются автоматически через Play Маркет — для обновления запустите этот пункт снова.'
'inst.prompt' = 'Номер(а) для установки (например 2 или 2,7,9), B = назад'; 'inst.skiptok' = 'Пропуск «{0}»'
'inst.already' = 'Уже установлено ({0}).'; 'inst.update' = 'Скачать и установить последнюю версию заново (обновить)?'
'inst.abi' = 'Тип процессора телевизора: {0}'; 'inst.fdroid' = 'F-Droid: версия {0}'; 'inst.fdroidnone' = 'В F-Droid нет сборки для процессора этого телевизора.'
'inst.ghrelease' = 'Релиз GitHub {0}, файл {1}'; 'inst.noapkasset' = 'В последнем релизе GitHub ({0}) нет APK-файла.'; 'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Не удалось найти загрузку:'; 'inst.downloading' = 'Загрузка {0}'; 'inst.toosmall' = 'Скачанный файл слишком мал — это не приложение.'
'inst.saved' = 'Сохранено {0} ({1} МБ)  SHA-256: {2}'; 'inst.installing' = 'Установка на телевизор...'; 'inst.failed' = 'Установка не удалась:'
'inst.ok' = 'Установлено: {0}'; 'inst.okupdate' = 'Установлено (обновлено уже имевшееся приложение).'
'inst.updatenote' = 'Чтобы обновить позже, снова запустите этот пункт (настройки сохранятся).'; 'inst.opennow' = 'Открыть на телевизоре сейчас?'
'inst.tryplay' = 'Открыть вместо этого страницу в Play Маркете на телевизоре?'; 'inst.playopen' = 'Страница Play Маркета открыта на телевизоре.'
'inst.e.sig' = 'Установлена копия из другого источника (например Play Маркета) с другой подписью. Сначала удалите её.'
'inst.e.abi' = 'Этот файл собран для другого типа процессора.'; 'inst.e.sdk' = 'Приложению нужна более новая версия Android, чем на телевизоре.'
'inst.e.space' = 'На телевизоре недостаточно места. Попробуйте Настройки > очистить кэш или удалите приложения.'; 'inst.e.downgrade' = 'Уже установлена более новая версия.'
'inst.e.parse' = 'Файл не является корректным приложением, повреждён или это пакет, который нужно устанавливать как .apks / .xapk.'

'apk.title' = 'Установка файла приложения с этого ПК'
'apk.warn' = 'Устанавливайте только файлы с официального сайта или GitHub разработчика. APK со случайных сайтов — самый частый путь рекламного ПО на телевизоры. Поддерживаются: .apk (один или несколько частей вместе), пакеты .apks и .xapk.'
'apk.dialog' = 'Выберите файл(ы) приложения для установки на телевизор'; 'apk.typepath' = 'Файл в окне не выбран — можно вставить путь или перетащить файл в это окно.'
'apk.path' = 'Путь к файлу (несколько: "путь1" "путь2")'; 'apk.notfound' = 'Файл не найден: {0}'
'apk.apkm' = 'Файлы .apkm зашифрованы APKMirror и не устанавливаются напрямую — скачайте версию .apk или .apks.'
'apk.confirm' = 'Установить на телевизор сейчас?'; 'apk.multi' = 'Несколько .apk: устанавливаются вместе как одно разделённое приложение.'
'apk.bundleparts' = 'Пакет открыт: устанавливаются части ({0}), подходящие этому телевизору.'; 'apk.emptybundle' = 'В пакете не найдено файлов приложения.'
'apk.bundlefail' = 'Не удалось открыть пакет:'; 'apk.obb' = 'Дополнительные данные игры (OBB) скопированы.'

'home.title' = 'Главный экран (лаунчер)'
'home.explain' = 'Выберите главный экран без рекламы. Программа скачает его на этом ПК, установит, назначит на кнопку «Домой», а если стандартный экран не отдаёт кнопку «Домой» — может отключить стандартный (освобождает память, с автоматической проверкой безопасности).'
'home.current' = 'Текущий главный экран: {0}'; 'home.currentmark' = 'текущий главный экран'; 'home.nohome' = 'аварийный режим — настоящего главного экрана нет!'
'home.otherinstalled' = 'Другое приложение главного экрана, установленное на этом телевизоре.'; 'home.stockdisabled' = 'Отключённые стандартные главные экраны: {0}'
'home.menu.disablestock' = 'Отключить стандартный главный экран сейчас (текущий лаунчер остаётся)'; 'home.menu.restore' = 'Снова включить стандартный главный экран'
'home.needother' = 'Сначала настройте нестандартный лаунчер (выберите из списка).'
'home.installing' = 'Установка {0}...'; 'home.notinstalled' = 'Не удалось установить лаунчер.'
'home.openonce' = 'Открываю его один раз, чтобы он завершил первичную настройку (подтвердите запросы на телевизоре)...'
'home.setting' = 'Назначаю его главным экраном по умолчанию...'; 'home.isdefault' = '{0} теперь главный экран по умолчанию.'
'home.rejected' = 'Система не приняла другой главный экран по умолчанию (обычно для Google TV).'
'home.testing' = 'Проверка: нажимаю кнопку «Домой» на телевизоре...'; 'home.works' = 'Кнопка «Домой» открывает новый главный экран.'
'home.stillopens' = 'Кнопка «Домой» всё ещё открывает: {0}'
'home.offerstock' = 'Стандартный главный экран по-прежнему установлен и работает в фоне. Его отключение освобождает память и останавливает загрузку его рекламы / рекомендаций.'
'home.disablestock.q' = 'Отключить и стандартный главный экран?'
'home.options' = 'Стандартный главный экран удерживает кнопку «Домой». Выберите способ исправить:'
'home.opt.disable' = 'Отключить стандартный главный экран (самый надёжный способ, освобождает память; автоматическая проверка)'
'home.opt.override' = 'Оставить стандартный, а новый лаунчер пусть перехватывает кнопку «Домой» (служба спецвозможностей)'
'home.opt.leave' = 'Оставить как есть'
'home.override.on' = 'Служба кнопки «Домой» включена.'; 'home.override.projectivy' = 'В Projectivy: Настройки > Общие > «Override current launcher» должно быть ВКЛЮЧЕНО.'
'home.override.tvlauncher' = 'В настройках TV Launcher включите «Home key override».'; 'home.override.manual' = 'Откройте настройки лаунчера, включите перехват кнопки «Домой», затем нажмите «Домой».'
'home.override.none' = 'У {0} нет службы для кнопки «Домой» — используйте вариант 1.'
'home.notahome' = '{0} не является приложением главного экрана.'; 'home.nostock' = 'Активного стандартного главного экрана нет.'
'home.disablestock.title' = 'Отключение стандартного главного экрана'; 'home.stocklist' = 'Будет отключено: {0}'
'home.disablestock.warn' = 'Вы потеряете рекомендации, рекламу и ярлыки производителя стандартного экрана (на Google TV также выбор профиля и вкладку «Для вас»). Приложения, Play Маркет, источники сигнала и голосовой поиск продолжат работать. Настройки придётся открывать из нового лаунчера.'
'home.settingsvisible' = 'Настройки телевизора есть в списке приложений, поэтому новый лаунчер сможет их открыть.'
'home.settingshidden' = 'Настроек телевизора НЕТ в списке приложений. Используйте лаунчер со своей кнопкой Настроек (у Projectivy она есть) или главное меню E > открыть Настройки.'
'home.emergencynote' = 'Если что-то пойдёт не так: главное меню [E] АВАРИЙНО снова включит стандартный главный экран.'
'home.disablestock.confirm' = 'Отключить сейчас?'; 'home.stockoff' = 'Стандартный главный экран отключён (приложений: {0}). Новый лаунчер теперь ваш главный экран.'
'home.safety' = 'Проверка безопасности не пройдена: новый лаунчер не перехватил управление. Снова включаю стандартный главный экран...'; 'home.restoredstock' = 'Стандартный главный экран восстановлен.'

'emerg.title' = 'АВАРИЙНО — нет главного экрана / нет Настроек'
'emerg.explain' = 'Используйте, если телевизор показывает чёрный экран или «нет приложения главного экрана», либо не открываются Настройки (например после ручного отключения стандартного лаунчера).'
'emerg.noconn' = 'Нет подключения. Найдите IP телевизора в списке подключённых устройств роутера и выберите «Ввести IP-адрес телевизора». Если использовалась «Беспроводная отладка», воспользуйтесь поиском в сети (он находит случайный порт). Без подключения: нажмите кнопку Настроек / шестерёнку на пульте, панель кнопки «Источник» или скажите Ассистенту «открой настройки», затем Настройки > Приложения > Все приложения > Показать системные > ваш главный экран > Включить.'
'emerg.opt.home' = 'Снова включить стандартный главный экран и вернуть работу кнопки «Домой»'; 'emerg.opt.settings' = 'Открыть Настройки телевизора на экране сейчас'
'emerg.opt.undoall' = 'Отменить изменения, сделанные программой'; 'emerg.enabled' = 'Снова включено: {0}'
'emerg.result' = 'Снова включено стандартных приложений: {0}. Сейчас на экране: {1}'; 'emerg.settingsopen' = 'Настройки должны быть открыты на телевизоре.'

'tw.title' = 'Настройки'; 'tw.dns' = 'Блокировать рекламу на всём телевизоре через частный DNS'; 'tw.cec' = 'HDMI-CEC: запретить другим устройствам включать телевизор'
'tw.anim' = 'Скорость анимации (быстрее меню)'; 'tw.cache' = 'Очистить кэш всех приложений (освобождает место, безопасно)'; 'tw.privacy' = 'Список настроек конфиденциальности'
'tw.anim.off' = 'выкл.'; 'tw.anim.normal' = 'обычная'; 'tw.anim.done' = 'Изменено настроек анимации: {0} из 3.'; 'tw.cache.done' = 'Кэш приложений очищен.'
'dns.old' = 'Частный DNS требует Android 9 или новее.'; 'dns.current' = 'Сейчас: режим={0}, сервер={1}'
'dns.explain' = 'Частный DNS заставляет весь телевизор определять адреса через фильтрующий сервер, который блокирует рекламные и следящие домены во всех приложениях. Он не может блокировать рекламу, идущую с тех же серверов, что и видео (YouTube). Если что-то перестанет работать, выберите «выкл.».'
'dns.adguard' = 'блокирует рекламу и трекеры'; 'dns.mullvad' = 'блокирует рекламу и трекеры'; 'dns.custom' = 'Свой сервер DNS-over-TLS'
'dns.off' = 'Выкл. (обычный DNS)'; 'dns.hostprompt' = 'Имя хоста (например dns.example.com)'; 'dns.badhost' = 'Это неверное имя хоста.'
'dns.ok' = 'Частный DNS установлен: {0}.'; 'dns.fail' = 'Телевизор не принял настройку.'; 'dns.offok' = 'Частный DNS выключен.'
'cec.state' = 'CEC включён: {0}  включение по команде HDMI: {1}  (глобальные настройки: {2} / {3})'
'cec.explain' = 'Приставки, саундбары, ресиверы и некоторые ПК отправляют команды HDMI-CEC, которые включают телевизор. У производителя может быть своё меню (T-Link, Bravia Sync, Anynet+...) — проверьте и его.'
'cec.nowake' = 'Оставить CEC, но запретить устройствам включать телевизор'; 'cec.off' = 'Полностью выключить HDMI-CEC'; 'cec.on' = 'Полностью снова включить HDMI-CEC'
'cec.done' = 'Готово.'; 'cec.fail' = 'Этот телевизор не позволяет менять это с ПК — используйте его собственное меню.'
'priv.1' = '1. Настройки > Конфиденциальность > Реклама: удалите или сбросьте рекламный идентификатор и откажитесь от персонализированной рекламы.'
'priv.2' = '2. Настройки > Конфиденциальность > Статистика и диагностика: выключите.'
'priv.3' = '3. Настройки > Конфиденциальность > Местоположение: выключите, если не нужно.'
'priv.4' = '4. Меню конфиденциальности производителя (обычно Настройки > Конфиденциальность, Система или «Пользовательское соглашение»): отзовите согласие на «сведения о просмотре», ACR / распознавание контента и программы «улучшения качества».'
'priv.5' = '5. Google TV: Настройки > Аккаунты > ваш аккаунт > «Режим только приложений» убирает все ряды рекомендаций.'
'priv.6' = '6. Настройки > Приложения > Безопасность > Неизвестные источники: не разрешайте приложениям устанавливать другие приложения без необходимости.'

'undo.title' = 'Отмена изменений'; 'undo.none' = 'Для этого телевизора нечего отменять.'; 'undo.all' = 'Отменить всё'; 'undo.one' = 'По одному'; 'undo.pick' = 'Выбрать номера'
'undo.pickprompt' = 'Номера для отмены (например 1,3)'; 'undo.ask' = 'Отменить {0} {1}?'; 'undo.done' = 'Отменено: {0} {1}'; 'undo.fail' = 'Не удалось отменить: {0} {1}'
'undo.noapk' = 'Нет копии APK для {0} — переустановите из источника (меню «Установить приложения» или Play Маркет).'; 'undo.restartnote' = 'Некоторые изменения полностью вступают в силу только после перезагрузки телевизора.'
'restore.title' = 'Восстановление состояния приложений из резервной копии'; 'restore.none' = 'Резервные копии не найдены.'; 'restore.pick' = 'Номер копии (Enter = отмена)'
'restore.nothing' = 'Все приложения, включённые на момент копии, по-прежнему включены.'; 'restore.count' = 'Приложений, которые были включены при копировании, а сейчас выключены: {0}'; 'restore.confirm' = 'Снова включить их все?'

'con.title' = 'Консоль команд ADB'
'con.warn' = 'ВНИМАНИЕ: введённые здесь команды выполняются на телевизоре напрямую, без страховки. Некоторые (uninstall, clear, settings put, rm, wipe...) могут быть необратимы или сделать телевизор неработоспособным, и они НЕ записываются для отмены. Выполняйте только понятные вам команды.'
'con.help' = 'Введите команду adb (например «shell pm list packages», «reboot») или сразу команду оболочки телевизора (например «pm list packages -d», «dumpsys battery»). «adb» и устройство добавляются автоматически. Esc останавливает выполняющуюся команду (например logcat). Введите exit для выхода.'
'con.accept' = 'Я понимаю — открыть консоль?'; 'con.nointeractive' = 'Интерактивная оболочка здесь не поддерживается — вводите команды напрямую.'
'con.nos' = 'Устройство выбирается автоматически — не указывайте «-s».'; 'con.danger' = 'Эта команда может изменить или удалить данные на телевизоре и может быть необратимой.'
'con.runanyway' = 'Всё равно выполнить?'; 'con.stopped' = 'Остановлено.'
'main.files' = 'Отправить файлы с этого ПК в папку «Загрузки» телевизора'
'files.title' = 'Отправка файлов на телевизор'
'files.explain' = 'Копирует файлы или целые папки с этого ПК в папку «Загрузки» телевизора (/sdcard/Download). Видео, музыка, фото, APK, документы — любые файлы. Открыть их на телевизоре можно файловым менеджером (например Material Files) или плеером вроде VLC или Kodi.'
'files.pickfiles' = 'Выбрать файлы'
'files.pickfolder' = 'Выбрать целую папку'
'files.show' = 'Показать содержимое папки «Загрузки» телевизора'
'files.dialog' = 'Выберите файл(ы) для отправки на телевизор'
'files.folderdialog' = 'Выберите папку для отправки на телевизор'
'files.space' = 'Свободно на телевизоре: {0} ГБ. К отправке: {1} МБ.'
'files.nospace' = 'На телевизоре, вероятно, недостаточно свободного места.'
'files.esc' = 'Большие файлы могут копироваться долго. Esc отменяет текущий файл.'
'files.sending' = 'Отправка {0} ...'
'files.ok' = 'Отправлено: {0}'
'files.fail' = 'Не удалось отправить: {0}'
'files.done' = 'Элементов в {1} на телевизоре: {0}.'
'files.where' = 'На телевизоре: откройте файловый менеджер (Material Files из «Установить полезные приложения») или VLC / Kodi и перейдите в Download.'
'files.listing' = 'Содержимое {0} на телевизоре:'
'cat.games' = 'Игры и стриминг игр'
'inst.matvt.setup' = 'Настройка MATVT: сначала разрешаю показ поверх других приложений, затем включаю его службу...'
'inst.matvt.ok' = 'MATVT готов. Кнопка Info на пульте (или назначенная клавиша) показывает и скрывает указатель. Если пульт перестанет откликаться, используйте ATools > Отмена или подключите USB-мышь и выключите MATVT в Настройки > Спец. возможности.'
'inst.matvt.fail' = 'Не удалось автоматически завершить настройку MATVT. На телевизоре: сначала Настройки > Приложения > Специальный доступ > Поверх других приложений > MATVT: разрешить; только потом Настройки > Спец. возможности > MATVT: включить.'
'dev.title' = 'С каким устройством будем работать?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense на Android, NVIDIA SHIELD, Chromecast, ТВ-приставки...)'
'dev.yaos' = 'YaOS - Яндекс ТВ  (Яндекс ТВ Станция, Hartens, DEXP, Hyundai, Leff, Novex, Starwind и другие телевизоры с Алисой)'
'dev.salute' = 'Салют ТВ - Сбер  (телевизоры на StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, телевизоры Fire TV Edition)'
'dev.phone' = 'Android-смартфон или планшет  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Другая ТВ-система (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) — что можно сделать'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Яндекс ТВ)'
'dev.salute.short' = 'Салют ТВ (Сбер)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android-телефон / планшет'
'dev.detected' = 'Подключённое устройство похоже на: {0}.'
'dev.switch' = 'Переключить тип устройства на него (рекомендуется)?'
'main.devtype' = 'Тип устройства: {0}'
'main.changedev' = 'Сменить тип устройства'
'other.title' = 'Другие ТВ-системы'
'other.why' = 'Samsung Tizen, LG webOS, Roku и Hisense VIDAA не позволяют управлять приложениями с компьютера (у них нет ADB). Их инструменты разработчика требуют аккаунт производителя и не умеют удалять или отключать системные приложения, поэтому ATools не может их очистить. Но можно отключить слежку и рекламу в их меню (названия зависят от модели и года):'
'other.tizen' = 'Samsung (Tizen): Настройки > Поддержка (или Общие и конфиденциальность) > Условия и конфиденциальность: выключите «Службы сведений о просмотре», «Рекламу на основе интересов» и «Службы распознавания голоса».'
'other.webos' = 'LG (webOS): Настройки > Все настройки > Общие > Система > Дополнительные настройки: выключите Live Plus и «Продвижение на главном экране». В «Пользовательских соглашениях» отзовите «Сведения о просмотре», «Голосовые данные» и «Рекламу на основе интересов».'
'other.roku' = 'Roku: Settings > Privacy > Smart TV experience: выключите «Use info from TV inputs». Settings > Privacy > Advertising: включите «Limit ad tracking».'
'other.vidaa' = 'Hisense (VIDAA): Настройки > Система / Поддержка > Конфиденциальность: выключите сведения о просмотре (умный контент / ACR) и персонализацию рекламы.'
'other.router' = 'Лучшая защита от рекламы для этих телевизоров: укажите в роутере DNS с блокировкой рекламы, например AdGuard DNS (94.140.14.14 и 94.140.15.15), или используйте Pi-hole / AdGuard Home. Так реклама и слежка блокируются на всех устройствах дома.'
'other.android' = 'Если ваш телевизор на самом деле работает на Android TV / Google TV, YaOS, Салют ТВ или Fire OS — выберите этот тип, и в ATools будет работать всё.'
'help.phone.1' = 'Настройки > О телефоне: нажмите 7 раз на «Номер сборки», пока не появится сообщение, что вы стали разработчиком (Xiaomi: «Версия MIUI» / «Версия ОС»; Samsung: О телефоне > Сведения о ПО > Номер сборки).'
'help.phone.2' = 'Настройки > Система > Для разработчиков (Xiaomi: Расширенные настройки > Для разработчиков): включите «Отладку по USB». Xiaomi для установки приложений также требует «Отладку по USB (настройки безопасности)» и «Установку через USB» (нужны Mi-аккаунт и SIM-карта).'
'help.phone.3' = 'Подключите телефон USB-кабелем (если спросит — выберите «Передача файлов») и используйте пункт [4] USB. Или «Беспроводную отладку» (Android 11+) через пункт [3] — телефон и ПК в одной Wi-Fi сети.'
'help.phone.4' = 'Подтвердите на телефоне «Разрешить отладку по USB?» и отметьте «Всегда разрешать с этого компьютера».'
'help.phone.5' = 'Если Windows не видит телефон: попробуйте другой кабель / USB-порт; для Samsung может понадобиться драйвер Samsung USB, для других марок — Google USB Driver.'
'help.yaos.1' = 'Настройки > Устройство > Об устройстве (названия могут отличаться): нажмите OK 7 раз на номере сборки, чтобы открыть меню разработчика, и включите «Отладку по USB» / «ADB».'
'help.yaos.2' = 'В прошивках 2025+ этот переключатель часто убран. Многие телевизоры на YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) собраны на платах CVTE с инженерным меню: на ИК-пульте с кнопкой Menu удерживайте Menu около 1 с, отпустите, нажмите Влево Вверх Влево Вверх, затем Назад (другие коды: Menu 1 1 4 7 или Источник 2 5 8 0). Далее DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'ОПАСНО: больше ничего в инженерном меню не трогайте — Panel Type, LVDS, Shipping / Board Init и Aging mode могут навсегда испортить изображение.'
'help.yaos.4' = 'После включения ADB отключите телевизор от розетки секунд на 10. Телевизоры, купленные по подписке / в рассрочку, блокируют установку приложений до полной оплаты.'
'help.yaos.5' = 'Найдите IP телевизора в настройках сети или в роутере и подключитесь через [1] или [2]. Важно: YaOS сохраняет отключение приложений с задержкой — перезагружайте через ATools (он подождёт), а не выдёргивайте вилку.'
'help.salute.1' = 'StarOS 1.71+: скопируйте ID устройства в Настройки > Об устройстве, войдите на developers.sber.ru/studio с тем же Сбер ID, добавьте устройство в «Мои устройства», включите там ADB и перезагрузите телевизор.'
'help.salute.2' = 'SberBox / StarOS на Android 13: нажмите 7 раз на номер сборки и включите отладку по Wi-Fi. Порт 5555 закрывается после каждой перезагрузки — включайте заново каждый раз.'
'help.salute.3' = 'Главный экран Салют ТВ нельзя отключать никогда (бесконечный цикл Recovery). ATools заменяет его только через службу кнопки «Домой» лаунчера.'
'help.fire.1' = 'Settings > My Fire TV > About: нажмите OK 7 раз на названии устройства, пока не появится сообщение, что вы стали разработчиком.'
'help.fire.2' = 'Settings > My Fire TV > Developer options: включите «ADB debugging».'
'help.fire.3' = 'IP-адрес: Settings > My Fire TV > About > Network. Fire OS не позволяет отключить главный экран Amazon; ATools использует службу кнопки «Домой» лаунчера.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Настройки > Пароли и безопасность > Доступ к личным данным: отзовите доступ у «msa». Настройки > Пароли и безопасность > Конфиденциальность > Рекламные сервисы: выключите персональную рекламу. В Проводнике, Безопасности, Музыке, Видео, Темах, Загрузках и Очистке откройте их настройки и выключите «Получать рекомендации».'
'privp.samsung' = 'Samsung: Настройки > Конфиденциальность > Служба настройки: выкл. Настройки > Конфиденциальность > Другие параметры > Реклама: удалите рекламный идентификатор. Удерживайте главный экран > листайте вправо: выключите Samsung Free. Отключите маркетинговые уведомления в Galaxy Store и приложениях Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: выключите «Получать рекомендации» / «Рекомендации контента» в настройках Файлов, Музыки, Видео, Магазина тем, App Market и браузера; Настройки > Конфиденциальность > Реклама: выкл.'
'privp.vivo' = 'Vivo: выключите рекомендации в i Manager, V-Appstore и настройках браузера; Настройки > Безопасность и конфиденциальность > Реклама: выкл.'
'privp.transsion' = 'Tecno / Infinix / itel: выключите уведомления и рекомендации в Phone Master, Palm Store и Phoenix. Системная телеметрия Transsion уходит на *.shalltry.com и *.transsion-os.com — заблокируйте эти домены в RethinkDNS (свой список блокировки).'
'privp.general' = 'Все телефоны: Настройки > Google > Реклама: удалите рекламный идентификатор. Включите частный DNS с блокировкой рекламы (Настройки > 1) — он убирает большую часть рекламы внутри системных приложений, которые нельзя удалить. Если приложение нужно оставить, но оно показывает рекламу, закройте ему интернет файрволом RethinkDNS (Установить полезные приложения).'
'uad.loading' = 'Обновляю общий список для очистки (Universal Android Debloater, около 3 МБ)...'
'uad.failed' = 'Не удалось получить общий список — продолжаю со списками ATools.'
'uad.count' = 'Общий список: известно пакетов — {0}.'
'scan.uadcat' = 'Общий список'
'scan.uadsum' = 'Общий список: ещё {0} установленных приложений помечены «рекомендуется удалить», {1} — «для опытных».'
'scan.uadreview' = 'Просмотреть сейчас {0} «рекомендованных» приложений из общего списка?'
'scan.uadadv' = 'Просмотреть также {0} «для опытных» (обычно безопасно, но можно лишиться нужных функций)?'
'lbl.repl' = 'Замена (в «Установить полезные приложения»):'
'list.factory' = 'Сервисное / заводское меню — никогда не открывайте (может изменить заводские настройки или сломать входы).'
'home.notallowed' = 'На этой системе стандартный главный экран отключать нельзя (возможен цикл Recovery / загрузки). Новый лаунчер перехватывает кнопку «Домой» своей службой спецвозможностей.'
'home.wifiowner' = 'Сохранённые сети Wi-Fi принадлежат {0} — его отключение удалит их. Отменено.'
'reboot.sync' = 'Жду 15 секунд, чтобы Android записал изменения перед перезагрузкой...'
'dns.tvnote' = 'На некоторых телевизорах (особенно YaOS / Салют ТВ и некоторых стриминговых приложениях) частный DNS ломает сервисы — если что-то перестанет работать, выберите «Выкл.».'
'cat.adblock' = 'Блокировка рекламы'
'cat.replace' = 'Замены системным приложениям без рекламы'
'restore.thisdev' = 'это устройство'
'restore.showall' = 'Показать копии всех устройств'
'restore.nonefordev' = 'Копий этого устройства пока нет — показаны копии всех устройств (включаются только приложения, которые есть на этом устройстве).'
'main.mic' = 'Микрофон: какие приложения могут слушать, включить / выключить'
'mic.title' = 'Микрофон'
'mic.explain' = 'Каждое приложение ниже запрашивало у Android доступ к микрофону. ON — может записывать, когда работает; OFF — показано, почему не может. Изменения записываются и их можно отменить (главное меню 9).'
'mic.tvnote' = 'На большинстве телевизоров микрофон находится в пульте: голосовая кнопка передаёт звук приложению голосового помощника (отмечено ниже). Если его заблокировать, голосовой поиск перестанет работать.'
'mic.reading' = 'Проверка доступа к микрофону...'
'mic.sys.on' = 'Системный переключатель микрофона: ON'
'mic.sys.off' = 'Системный переключатель микрофона: OFF — ни одно приложение не может записывать'
'mic.sys.turnoff' = 'Выключить системный переключатель микрофона (блокирует все приложения сразу)'
'mic.sys.turnon' = 'Включить системный переключатель микрофона'
'mic.summary' = 'Микрофон доступен {0} прил., недоступен {1}.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (приложение отключено)'
'mic.off.revoked' = 'OFF (разрешение отозвано)'
'mic.off.blocked' = 'OFF (заблокировано)'
'mic.main' = 'голосовой помощник'
'mic.lastused' = 'последнее использование {0} назад'
'mic.inuse' = 'СЕЙЧАС ИСПОЛЬЗУЕТ МИКРОФОН'
'mic.none' = 'Ни одно установленное приложение не запрашивает микрофон.'
'mic.prompt' = 'Номер приложения для подробностей или буква'
'mic.allon' = 'Снова разрешить микрофон всем заблокированным приложениям (включает отключённых голосовых помощников)'
'mic.alloff' = 'Заблокировать микрофон всем приложениям, кроме важных (звонки, Bluetooth)'
'mic.allow' = 'Разрешить микрофон'
'mic.block' = 'Заблокировать микрофон (приложение работает, но не может записывать)'
'mic.allowed' = 'Микрофон разрешён: {0}'
'mic.blocked' = 'Микрофон заблокирован: {0}'
'mic.failed' = 'Устройство не приняло изменение для {0}.'
'mic.essential' = 'Нужно для звонков / Bluetooth-гарнитур — оставлено без изменений.'
'mic.perm' = 'Разрешение: {0}'
'mic.op' = 'Блокировка (app-ops): {0}'
'mic.granted' = 'выдано'
'mic.notgranted' = 'не выдано'
'mic.sys.failed' = 'Устройство не приняло изменение (возможно, у этой модели нет системного переключателя микрофона).'
'mic.done' = 'Готово: изменено приложений: {0}.'
'inst.tvbro.tip' = 'TV Bro: блокировка рекламы включена по умолчанию (Настройки > Блокировка рекламы: списки фильтров, вкл. / выкл.). Обновляется сам со своей страницы GitHub — Play Маркет не нужен.'
'main.wake' = 'Почему телевизор включился сам? (проверка включений)'
'main.remote' = 'Пульт и ввод текста с клавиатуры ПК'
'main.net' = 'Интернет: какие приложения отправляют и получают данные'
'main.bg' = 'Фоновая активность: не давать приложениям работать без дела'
'main.perms' = 'Разрешения: камера, геолокация, контакты, файлы, наложения...'
'wake.title' = 'Проверка включений: почему телевизор включился?'
'wake.reading' = 'Чтение журналов питания, HDMI-CEC и событий телевизора...'
'wake.uptime' = 'Работает {0} с последнего запуска. Причина запуска: {1}'
'wake.recentboot' = 'Телевизор перезагружался {0} назад — перезагрузка (например, ночное обновление) выглядит как самостоятельное включение.'
'wake.power' = 'Служба питания Android:'
'wake.reason.hdmi' = 'Последнее включение пришло по HDMI-CEC: подключённое устройство попросило телевизор включиться.'
'wake.reason.button' = 'Последнее включение — кнопкой (пульт или телевизор).'
'wake.reason.app' = 'Последнее включение запросило приложение или системная служба (трансляция, Google Home, таймер...).'
'wake.cec' = 'Команды «включить» по HDMI-CEC от подключённых устройств:'
'wake.cec.none' = 'В недавнем журнале телевизора нет команд «включить» по HDMI-CEC.'
'wake.cec.from' = 'Команд включения: {0}, от: {1}'
'wake.dev.play' = 'плеер (ПК, консоль, ТВ-приставка)'
'wake.dev.rec' = 'записывающее устройство'
'wake.dev.tuner' = 'приставка / тюнер'
'wake.dev.audio' = 'саундбар / AV-ресивер'
'wake.dev.other' = 'другое HDMI-устройство'
'wake.screen' = 'Последние включения / выключения экрана:'
'wake.screen.none' = 'В журнале событий нет записей о включении / выключении экрана (он хранит только последние часы).'
'wake.alarms' = 'Приложения, чаще всего будящие процессор телевизора (с момента запуска):'
'wake.tips' = 'Другие частые причины: трансляция или «Смотреть на телевизоре» с телефона дома (встроенный Chromecast может включить телевизор), сценарии Google Home, собственный таймер включения телевизора, сетевой режим ожидания («включение по Wi-Fi / LAN» в настройках питания) и ночные обновления.'
'wake.opt.cec' = 'Настройки HDMI-CEC (запретить устройствам включать телевизор)'
'wake.opt.bg' = 'Ограничить фоновую активность приложений'
'remote.title' = 'Пульт'
'remote.help' = 'Стрелки = перемещение, Enter = OK, Esc / Backspace = Назад, Home или H = Домой, + / - = громкость, M = без звука, Пробел или P = пуск / пауза, I = инфо, S = настройки, T = ввести текст, Delete = удалить символ, Q = выход.'
'remote.typeprompt' = 'Текст для ввода на телевизоре (Enter = отправить, пусто = отмена)'
'remote.ascii' = 'Ввод текста на телевизоре принимает только латиницу, цифры и символы — остальные символы пропущены.'
'remote.sent' = 'Введено символов: {0}.'
'net.title' = 'Использование интернета приложениями'
'net.reading' = 'Чтение сетевой статистики...'
'net.none' = 'Это устройство не выдаёт сетевую статистику по приложениям.'
'net.since' = 'Данные с {0}. Загрузка (v) / отдача (^) по приложениям, все сети:'
'net.explain' = 'Видеосервисы скачивают много — это нормально. Отдача данных приложениями, которыми вы не пользуетесь, или отмеченными (жёлтыми) обычно означает телеметрию или рекламу.'
'net.total' = 'Всего: получено {0}, отправлено {1}.'
'net.prompt' = 'Номер приложения для действий или буква'
'net.uid' = 'системный пользователь {0}'
'bg.title' = 'Фоновая активность'
'bg.explain' = 'Ограниченные приложения не могут запускать службы и задачи в фоне или стартовать сами; при открытии работают как обычно. Полезно для заводских приложений, которые нельзя отключить. Записывается — отмена через главное меню 9.'
'bg.reading' = 'Чтение фоновых настроек...'
'bg.restricted' = 'ОГРАНИЧЕНО'
'bg.normal' = 'обычно'
'bg.none' = 'Нет рекомендуемых приложений — нажмите S, чтобы найти любое.'
'bg.restrictall' = 'Ограничить все рекомендуемые приложения'
'bg.unrestrictall' = 'Снять все фоновые ограничения'
'bg.search' = 'Найти любое установленное приложение'
'bg.searchprompt' = 'Часть имени пакета'
'bg.nomatch' = 'Нет подходящих установленных приложений.'
'bg.done.on' = 'Фон ограничен: {0}'
'bg.done.off' = 'Фон разрешён: {0}'
'bg.failed' = 'Устройство не приняло изменение для {0}.'
'bg.skip' = '{0}: пропущено (главный экран, клавиатура, голосовой помощник, установлено ATools или важное).'
'bg.count' = 'Изменено приложений: {0}.'
'perm.title' = 'Разрешения'
'perm.explain' = 'Какие приложения могут пользоваться чувствительными функциями. Выберите группу, чтобы увидеть приложения. Блокировка отзывает разрешение и дополнительно запрещает его в app-ops, чтобы приложение не могло просто получить его снова. Записывается — отмена через главное меню 9.'
'perm.reading' = 'Чтение разрешений...'
'perm.g.camera' = 'Камера'
'perm.g.location' = 'Геолокация'
'perm.g.contacts' = 'Контакты'
'perm.g.files' = 'Фото, видео и файлы'
'perm.g.overlay' = 'Поверх других приложений'
'perm.g.install' = 'Установка других приложений'
'perm.g.sms' = 'SMS-сообщения'
'perm.g.calls' = 'Журнал звонков'
'perm.g.phone' = 'Данные телефона (IMEI, номер)'
'perm.g.mic' = 'Микрофон (открывает экран Микрофон)'
'perm.count' = 'с доступом: {0}, без доступа: {1}'
'perm.access' = 'ДОСТУП'
'perm.blocked' = 'нет доступа'
'perm.none' = 'Ни одно установленное приложение этого не запрашивает.'
'perm.allow' = 'Разрешить'
'perm.block' = 'Запретить'
'perm.allowed' = 'Разрешено: {0}'
'perm.blockdone' = 'Запрещено: {0}'
'perm.blockall' = 'Запретить всем приложениям в списке, кроме важных'
'mic.rec' = 'Распознавание речи: какое приложение превращает голос в текст'
'mic.rec.title' = 'Распознавание речи'
'mic.rec.explain' = 'Приложения вроде SmartTube отдают ваш голос этому приложению, чтобы получить текст. Распознаватель Google может требовать Google TV Home; офлайн-распознаватель вроде FUTO Voice Input работает без него. Записывается — отмена через главное меню 9.'
'mic.rec.current' = 'Текущий распознаватель речи: {0}'
'mic.rec.none' = 'На этом устройстве не найдено распознавателей речи.'
'mic.rec.done' = 'Распознаватель речи: {0}.'
'inst.futo.tip' = 'FUTO Voice Input: откройте его один раз на устройстве, чтобы завершить настройку и скачать модель речи. Затем выберите его в Микрофон > V (распознавание речи). Если Android спросит, какое приложение использовать для голосового ввода, выберите FUTO Voice Input. Если он ничего не слышит — телевизор не передаёт ему микрофон пульта; верните там же Google.'
'main.open' = 'Открыть приложение на телевизоре'
'open.title' = 'Открыть приложение'
'open.prompt' = 'Номер приложения, чтобы открыть, или текст для фильтра (Enter = назад)'
'open.filter' = 'Фильтр: «{0}» (приложений: {1})'
'open.none' = 'Подходящих приложений нет.'
'con.exit' = 'Вернуться в главное меню: введите exit, или нажмите Esc на пустой строке, или Ctrl+C. Стрелки вверх / вниз — предыдущие команды.'
}


$Script:Strings['bn'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'
'yn.no' = '[y/N]'
'yn.invalid' = 'y (হ্যাঁ) বা n (না) দিয়ে উত্তর দিন।'
'key.invalid' = 'এগুলোর মধ্যে থেকে বেছে নিন:'
'pause' = 'চালিয়ে যেতে Enter চাপুন'
'choice' = 'আপনার পছন্দ'
'back' = 'ফিরে যান'
'cancelled' = 'বাতিল করা হয়েছে।'
'invalid.number' = 'অবৈধ নম্বর।'
'continue.anyway' = 'তবুও চালিয়ে যাবেন?'
'installed' = 'ইনস্টল করা'
'downloading' = 'ডাউনলোড হচ্ছে...'
'download.failed' = 'ডাউনলোড ব্যর্থ:'
'report.saved' = 'এখানে সংরক্ষিত: {0}'
'log.fail' = 'পরিবর্তনের লগ লেখা যায়নি।'
'tv.refused' = 'টিভি প্রত্যাখ্যান করেছে:'
'bye' = 'সংযোগ বিচ্ছিন্ন। নিরাপত্তার জন্য টিভিতে "USB ডিবাগিং" আবার বন্ধ করতে পারেন (সেটিংস > সিস্টেম > ডেভেলপার অপশন)।'
'start.reconnect' = 'শেষ টিভির ({0}) সাথে আবার সংযোগ হচ্ছে...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB হলো Android ডিভাইসের সাথে যোগাযোগের জন্য Google-এর অফিসিয়াল টুল। এটি এই প্রোগ্রামের পাশে খোলা একটি পোর্টেবল ফোল্ডার (প্রায় 7 MB) - Windows-এ কিছুই ইনস্টল হয় না। ডাউনলোড করলে আপনি Google Platform-Tools লাইসেন্স মেনে নিচ্ছেন।'
'adb.download' = 'এখনই ডাউনলোড করবেন?'
'adb.needed' = 'এই কাজের জন্য ADB দরকার।'
'adb.notfound' = 'খোলার পর adb.exe পাওয়া যায়নি।'
'adb.ready' = 'ADB প্রস্তুত।'
'adb.sigok' = 'adb.exe-এর স্বাক্ষর বৈধ ({0})।'
'adb.signo' = 'adb.exe-এর স্বাক্ষর যাচাই করা যায়নি ({0})।'
'find.nolan' = 'বাড়ির নেটওয়ার্ক অ্যাডাপ্টার পাওয়া যায়নি (শুধু VPN / ভার্চুয়াল)। টিভির IP ঠিকানা লিখুন।'
'find.scanning' = '{0}-এ Android ডিভাইস খোঁজা হচ্ছে ...'
'find.none' = 'কোনো টিভি পাওয়া যায়নি। দেখুন "USB ডিবাগিং" চালু আছে কি না এবং টিভি একই নেটওয়ার্কে আছে কি না, অথবা IP ঠিকানা লিখুন।'
'find.found' = 'পাওয়া গেছে:'
'find.pick' = 'সংযোগের নম্বর (Enter = 1)'
'conn.title' = 'টিভিতে সংযোগ করুন'
'conn.last' = 'শেষ টিভিতে সংযোগ করুন ({0})'
'conn.search' = 'আমার নেটওয়ার্কে স্বয়ংক্রিয়ভাবে খুঁজুন'
'conn.typeip' = 'টিভির IP ঠিকানা লিখুন'
'conn.pair' = 'কোড দিয়ে পেয়ার করুন ("ওয়্যারলেস ডিবাগিং", নতুন ফার্মওয়্যার)'
'conn.usb' = 'USB তারে যুক্ত ডিভাইস'
'conn.help' = 'টিভিতে ডিবাগিং কীভাবে চালু করব?'
'conn.ipprompt' = 'IP ঠিকানা (যেমন 192.168.1.23 বা 192.168.1.23:5555)'
'conn.connecting' = '{0}-এ সংযোগ হচ্ছে ...'
'conn.unreachable' = 'সেই ঠিকানায় টিভিতে পৌঁছানো যায়নি।'
'conn.unreachable.hint' = 'IP, টিভি চালু আছে কি না এবং ডিবাগিং চালু আছে কি না দেখুন। "ওয়্যারলেস ডিবাগিং" আলাদা পোর্ট ব্যবহার করে - খোঁজা বা পেয়ারিং ব্যবহার করুন।'
'conn.lookattv' = 'টিভির দিকে তাকান: "USB ডিবাগিং অনুমতি দেবেন?" উইন্ডো আসার কথা।'
'conn.allow' = '"এই কম্পিউটার থেকে সবসময় অনুমতি দিন" চিহ্নিত করে অনুমতি দিন বেছে নিন। ২ মিনিট পর্যন্ত অপেক্ষা...'
'conn.notauth' = 'টিভি এই PC-কে অনুমতি দেয়নি।'
'conn.notauth.hint' = 'উইন্ডো না এলে টিভিতে ডিবাগিং বন্ধ করে আবার চালু করুন এবং আবার চেষ্টা করুন।'
'conn.ok' = '{0}-এ সংযুক্ত।'
'conn.lost' = 'টিভির সংযোগ হারিয়েছে - আবার সংযোগ হচ্ছে...'
'usb.none' = 'কোনো USB ডিভাইস পাওয়া যায়নি।'
'pair.explain' = 'টিভিতে: ডেভেলপার অপশন > ওয়্যারলেস ডিবাগিং > "পেয়ারিং কোড দিয়ে ডিভাইস পেয়ার করুন"। এটি IP:পোর্ট এবং ৬ অঙ্কের কোড দেখায়।'
'pair.hostport' = 'পেয়ারিং উইন্ডোতে দেখানো IP:পোর্ট'
'pair.code' = '৬ অঙ্কের কোড'
'pair.ok' = 'পেয়ার হয়েছে।'
'pair.next' = 'এখন ওয়্যারলেস ডিবাগিং-এর মূল স্ক্রিনে দেখানো IP:পোর্ট (আলাদা পোর্ট) ব্যবহার করুন।'
'pair.connectport' = 'ওয়্যারলেস ডিবাগিং-এর মূল স্ক্রিনের IP:পোর্ট'
'pair.fail' = 'পেয়ারিং ব্যর্থ। কোড দ্রুত মেয়াদোত্তীর্ণ হয় - পেয়ারিং উইন্ডো আবার খুলে চেষ্টা করুন।'
'help.title' = 'ডিবাগিং চালু করা (একবার)'
'help.1' = '1. সেটিংস > সিস্টেম > সম্পর্কে (বা ডিভাইস পছন্দ > সম্পর্কে)। "বিল্ড" / "Android TV OS বিল্ড"-এ ৭ বার OK চাপুন, যতক্ষণ না বলে আপনি ডেভেলপার।'
'help.2' = '2. সেটিংস > সিস্টেম > ডেভেলপার অপশন: "USB ডিবাগিং" চালু করুন। অনেক টিভিতে এটি পোর্ট 5555-এ নেটওয়ার্ক সংযোগও চালু করে।'
'help.3' = '3. এর বদলে "ওয়্যারলেস ডিবাগিং" থাকলে সেটি চালু করে পেয়ারিং অপশন ব্যবহার করুন।'
'help.4' = '4. টিভির IP: সেটিংস > নেটওয়ার্ক ও ইন্টারনেট > আপনার নেটওয়ার্ক। সেটিংস খুলতে না পারলে রাউটারের ডিভাইস তালিকা দেখুন।'
'help.5' = '5. PC এবং টিভি একই বাড়ির নেটওয়ার্কে থাকতে হবে। PC-র VPN অ্যাপ লোকাল সংযোগ আটকাতে পারে - LAN অ্যাক্সেস দিন বা সেগুলো থামান।'
'help.6' = '6. প্রথম সংযোগে টিভি "USB ডিবাগিং অনুমতি দেবেন?" দেখাবে: "সবসময় অনুমতি দিন" চিহ্নিত করে অনুমতি দিন বেছে নিন।'
'help.7' = 'কাজ শেষ হলে ডিবাগিং আবার বন্ধ করতে পারেন - এটাই সবচেয়ে নিরাপদ।'
'main.connected' = 'সংযুক্ত: {0}  ({1})  Android {2}'
'main.notconnected' = 'এখনও কোনো টিভি সংযুক্ত নয় - [1] বেছে নিন, বা যেকোনো কাজ বেছে নিলে জিজ্ঞাসা করা হবে।'
'main.connect' = 'টিভিতে সংযোগ / টিভি বদলান'
'main.scan' = 'অ্যাডওয়্যার, ম্যালওয়্যার ও অপ্রয়োজনীয় অ্যাপ স্ক্যান'
'main.list' = 'ইনস্টল করা অ্যাপ - বিবরণসহ পূর্ণ তালিকা (অ্যাপ পরিচালনা)'
'main.install' = 'দরকারি অ্যাপ ইনস্টল করুন (এই PC ডাউনলোড করে, Play Store ছাড়া)'
'main.apk' = 'এই PC থেকে APK / APKS / XAPK ফাইল ইনস্টল করুন'
'main.home' = 'হোম স্ক্রিন: লঞ্চার বদলান / মূল লঞ্চার বন্ধ করুন'
'main.tweaks' = 'টুইক: বিজ্ঞাপন-রোধী DNS, HDMI-CEC-এ চালু হওয়া, অ্যানিমেশন, ক্যাশ'
'main.backup' = 'অ্যাপের অবস্থা ও সেটিংসের ব্যাকআপ'
'main.undo' = 'এই প্রোগ্রামের পরিবর্তন পূর্বাবস্থায় ফেরান'
'main.restore' = 'ব্যাকআপ থেকে অ্যাপের অবস্থা ফেরান'
'main.console' = 'ADB কমান্ড কনসোল (উন্নত)'
'main.emergency' = 'জরুরি: হোম স্ক্রিন নেই / সেটিংস খোলে না'
'main.reboot' = 'টিভি রিস্টার্ট করুন'
'main.lang' = 'ভাষা'
'main.quit' = 'বেরিয়ে যান'
'reboot.confirm' = 'এখনই টিভি রিস্টার্ট করবেন?'
'reboot.done' = 'টিভি রিস্টার্ট হচ্ছে। পরের কাজের আগে প্রায় এক মিনিট অপেক্ষা করুন।'
'state.enabled' = 'চালু'
'state.disabled' = 'বন্ধ'
'state.removed' = 'ব্যবহারকারীর জন্য সরানো'
'state.absent' = 'ইনস্টল নেই'
'src.preinstalled' = 'আগে থেকে ইনস্টল'
'lbl.package' = 'প্যাকেজ'
'lbl.type' = 'ধরন'
'lbl.risk' = 'ঝুঁকি'
'lbl.state' = 'অবস্থা'
'lbl.source' = 'উৎস'
'lbl.version' = 'সংস্করণ'
'lbl.whatitis' = 'এটি কী:'
'lbl.youlose' = 'আপনি হারাবেন:'
'act.disable' = 'বন্ধ করুন'
'act.enable' = 'চালু করুন'
'act.remove' = 'ব্যবহারকারীর জন্য সরান (ফেরানো যায়)'
'act.uninstall' = 'পুরোপুরি আনইনস্টল করুন'
'act.restore' = 'আবার ইনস্টল করুন (ফ্যাক্টরি কপি)'
'act.skip' = 'এড়িয়ে যান'
'act.stop' = 'থামুন'
'act.open' = 'টিভিতে খুলুন'
'act.forcestop' = 'এখনই জোর করে থামান'
'act.settings' = 'টিভিতে এর সেটিংস পেজ খুলুন'
'act.cleardata' = 'এর সব ডেটা মুছুন (ফেরানো যায় না)'
'app.disabled' = 'বন্ধ করা হয়েছে (পূর্বাবস্থা: প্রধান মেনু 9)।'
'app.enabled' = 'চালু করা হয়েছে।'
'app.removed' = 'এই ব্যবহারকারীর জন্য সরানো হয়েছে (পূর্বাবস্থা: প্রধান মেনু 9)।'
'app.restored' = 'আবার ইনস্টল করা হয়েছে।'
'app.uninstalled' = 'আনইনস্টল করা হয়েছে।'
'app.tryremove' = 'এর বদলে "ব্যবহারকারীর জন্য সরান" চেষ্টা করবেন (এটিও ফেরানো যায়)?'
'app.backupapk' = 'আগে এর APK-র একটি কপি রাখবেন (যাতে পূর্বাবস্থায় ফেরানো আবার ইনস্টল করতে পারে)?'
'app.nolaunch' = 'এই অ্যাপের টিভিতে খোলার মতো কোনো স্ক্রিন নেই।'
'app.opened' = 'টিভিতে খোলা হয়েছে।'
'app.stopped' = 'থামানো হয়েছে।'
'app.settingsopen' = 'এর সেটিংস পেজ টিভিতে খোলা আছে।'
'app.clearwarn' = 'এতে অ্যাপের ডেটা, লগইন ও সেটিংস চিরতরে মুছে যাবে। ফেরানো যাবে না।'
'app.cleared' = 'ডেটা মুছে ফেলা হয়েছে।'
'home.iscurrent' = 'এই অ্যাপটি বর্তমান হোম স্ক্রিন। অন্য হোম স্ক্রিন ছাড়া বন্ধ করলে টিভিতে কোনো হোম স্ক্রিন থাকবে না (জরুরি অপশন দিয়ে ঠিক করুন)।'
'backup.title' = 'ব্যাকআপ'
'backup.explain' = 'পুরো অ্যাপ তালিকা (চালু / বন্ধ) এবং সব Android সেটিংস এই PC-তে backups\<ডিভাইস>\<তারিখ ও সময়>-এ সংরক্ষণ করে। প্রধান মেনু 0 প্রতিটি অ্যাপকে এখানে সংরক্ষিত অবস্থায় ফিরিয়ে দিতে পারে।'
'backup.saved' = '{0} সংরক্ষিত'
'backup.askapk' = 'আপনার নিজে ইনস্টল করা অ্যাপের APK ফাইলও কপি করবেন? (সময় লাগতে পারে)'
'backup.apkok' = '{1}টির মধ্যে {0}টি APK ফাইল সংরক্ষিত'
'backup.apkfail' = '{0}-এর APK কপি করা যায়নি।'
'backup.done' = 'ব্যাকআপ এখানে সংরক্ষিত: {0}'
'scan.title' = 'অ্যাডওয়্যার, ম্যালওয়্যার ও অপ্রয়োজনীয় অ্যাপ স্ক্যান'
'scan.reading' = 'অ্যাপ তালিকা পড়া হচ্ছে...'
'scan.noread' = 'অ্যাপ তালিকা পড়া যায়নি।'
'scan.checksec' = 'নিরাপত্তা পরীক্ষা চলছে...'
'scan.summary' = 'অ্যাপ: {0}।  পরিচিত অ্যাডওয়্যার / অপ্রয়োজনীয় অ্যাপ: {1}।  নিরাপত্তা সতর্কতা: {2}।  সন্দেহজনক নাম: {3}।'
'scan.sechead' = 'নিরাপত্তা পরীক্ষা:'
'scan.secfinding' = 'নিরাপত্তা সতর্কতা'
'scan.unrecognised' = 'অচেনা'
'scan.unrec.info' = 'এই প্রোগ্রামের তালিকায় নেই। নাম দেখে বিজ্ঞাপন, ট্র্যাকিং বা সুপারিশ মনে হয় - নিশ্চিত হলে তবেই বন্ধ করুন।'
'scan.unrec.lose' = 'অজানা - হয়তো কিছুই না, হয়তো নির্মাতার কোনো বৈশিষ্ট্য।'
'scan.nothing' = 'সামলানোর মতো চালু কিছু আর নেই।'
'scan.review' = '{0}টি চালু আইটেম এখন একে একে দেখবেন?'
'scan.keys' = 'D = বন্ধ করুন (প্রস্তাবিত; ডিভাইসে থাকে কিন্তু কখনো চলে না), R = ব্যবহারকারীর জন্য সরান (ফেরানো যায়), U = পুরোপুরি আনইনস্টল (আপনার ইনস্টল করা অ্যাপ), Enter = এড়িয়ে যান, Q = থামুন।'
'scan.notfactory' = 'আলাদাভাবে ইনস্টল করা - ফ্যাক্টরি সফটওয়্যারের অংশ নয়।'
'scan.done' = 'দেখা শেষ।'
'scan.updatenote' = 'বড় ফার্মওয়্যার আপডেট কখনো কখনো বন্ধ করা অ্যাপ আবার চালু করে - আপডেটের পর আবার স্ক্যান করুন।'
'sec.fakesys' = '{0}: Android / Google সিস্টেম উপাদানের মতো নাম, কিন্তু আলাদাভাবে ইনস্টল - ম্যালওয়্যারের সাধারণ ছদ্মবেশ।'
'sec.access' = '{0}-এর অ্যাক্সেসিবিলিটি অনুমতি আছে: স্ক্রিনের সবকিছু পড়তে ও বোতাম চাপতে পারে। আপনার বেছে নেওয়া লঞ্চার / বোতাম রিম্যাপার হলে ঠিক আছে।'
'sec.notif' = '{0} সব নোটিফিকেশন পড়তে পারে।'
'sec.admin' = '{0} ডিভাইস অ্যাডমিন (ডিভাইস লক করতে ও আনইনস্টল আটকাতে পারে)।'
'sec.overlay' = '{0} অন্য অ্যাপের ওপরে দেখাতে পারে (পপ-আপ বিজ্ঞাপনের সাধারণ উপায়)।'
'sec.installer' = '{0}-এর অন্য অ্যাপ ইনস্টলের অনুমতি আছে।'
'sec.sideload' = '{0} অ্যাপ স্টোরের বাইরে থেকে ইনস্টল হয়েছে।'
'sec.vo1d' = 'সিস্টেম পার্টিশনে টিভি বক্স ম্যালওয়্যার Android.Vo1d-এর ফাইল পাওয়া গেছে। অ্যাপ বন্ধ করলে এটি সরবে না - নির্মাতার অফিসিয়াল ফার্মওয়্যার দিন।'
'sec.root' = 'ডিভাইসটি রুট করা ("su" আছে)। নিজে করে থাকলেই কেবল ঠিক আছে।'
'list.title' = 'ইনস্টল করা অ্যাপ'
'list.reading' = 'সব ইনস্টল করা অ্যাপ পড়া হচ্ছে (কয়েক সেকেন্ড)...'
'list.legend' = 'ON / OFF / DEL = অবস্থা।  SYS = ফ্যাক্টরি অ্যাপ, SYS+ = আপডেট হওয়া ফ্যাক্টরি অ্যাপ, USER = পরে ইনস্টল।  হলুদ = অ্যাডওয়্যার/অপ্রয়োজনীয়, লাল = সন্দেহজনক।'
'list.status' = '{1}টির মধ্যে {0}টি অ্যাপ দেখানো হচ্ছে ({2})। {3}টির বিবরণ জানা।'
'list.textfilter' = 'টেক্সট ফিল্টার: "{0}"'
'list.f.USER' = 'আপনার ইনস্টল করা + চিহ্নিত'
'list.f.ALL' = 'সব অ্যাপ'
'list.f.SYS' = 'ফ্যাক্টরি অ্যাপ'
'list.f.OFF' = 'বন্ধ / সরানো'
'list.find' = 'টেক্সট খুঁজুন'
'list.export' = 'CSV-তে রপ্তানি'
'list.refresh' = 'রিফ্রেশ'
'list.prompt' = 'বিস্তারিত/কাজের জন্য অ্যাপ নম্বর, বা একটি অক্ষর'
'list.findprompt' = 'খোঁজার টেক্সট (Enter = মুছুন)'
'list.nodesc' = 'এই প্যাকেজের কোনো বিবরণ জানা নেই।'
'list.essential' = 'এটি একটি জরুরি সিস্টেম উপাদান। বদলালে ডিভাইস নষ্ট হতে পারে।'
'cat.launchers' = 'হোম স্ক্রিন (লঞ্চার)'
'cat.vpn' = 'VPN / প্রক্সি'
'cat.browsers' = 'ব্রাউজার'
'cat.media' = 'ভিডিও ও মিডিয়া'
'cat.tools' = 'টুল'
'inst.title' = 'দরকারি অ্যাপ ইনস্টল করুন'
'inst.explain' = 'এই PC প্রতিটি অ্যাপ তার অফিসিয়াল উৎস (ডেভেলপারের GitHub, F-Droid বা অফিসিয়াল সাইট) থেকে ডাউনলোড করে সরাসরি ডিভাইসে ইনস্টল করে। Play Store বা Google অ্যাকাউন্ট লাগে না। এই অ্যাপগুলো Play Store দিয়ে আপডেট হয় না - আপডেট করতে এই অপশন আবার চালান।'
'inst.prompt' = 'ইনস্টলের নম্বর (যেমন 2 বা 2,7,9), B = ফিরে যান'
'inst.skiptok' = '"{0}" এড়িয়ে যাওয়া হয়েছে'
'inst.already' = 'আগে থেকেই ইনস্টল ({0})।'
'inst.update' = 'সর্বশেষ সংস্করণ ডাউনলোড করে আবার ইনস্টল (আপডেট) করবেন?'
'inst.abi' = 'প্রসেসরের ধরন: {0}'
'inst.fdroid' = 'F-Droid: সংস্করণ {0}'
'inst.fdroidnone' = 'F-Droid-এ এই প্রসেসরের জন্য বিল্ড নেই।'
'inst.ghrelease' = 'GitHub রিলিজ {0}, ফাইল {1}'
'inst.noapkasset' = 'সর্বশেষ GitHub রিলিজে ({0}) APK ফাইল নেই।'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'ডাউনলোড পাওয়া যায়নি:'
'inst.downloading' = '{0} ডাউনলোড হচ্ছে'
'inst.toosmall' = 'ডাউনলোড করা ফাইল খুব ছোট - এটি অ্যাপ নয়।'
'inst.saved' = 'সংরক্ষিত {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'ডিভাইসে ইনস্টল হচ্ছে...'
'inst.failed' = 'ইনস্টল ব্যর্থ:'
'inst.ok' = 'ইনস্টল হয়েছে: {0}'
'inst.okupdate' = 'ইনস্টল হয়েছে (বিদ্যমান অ্যাপ আপডেট হলো)।'
'inst.updatenote' = 'পরে আপডেট করতে এই অপশন আবার চালান (সেটিংস থাকে)।'
'inst.opennow' = 'এখনই ডিভাইসে খুলবেন?'
'inst.tryplay' = 'এর বদলে ডিভাইসে Play Store পেজ খুলবেন?'
'inst.playopen' = 'ডিভাইসে Play Store পেজ খোলা আছে।'
'inst.e.sig' = 'অন্য উৎসের (যেমন Play Store) একটি কপি আলাদা স্বাক্ষরে ইনস্টল আছে। আগে সেটি আনইনস্টল করুন।'
'inst.e.abi' = 'এই ফাইলটি অন্য ধরনের প্রসেসরের জন্য।'
'inst.e.sdk' = 'অ্যাপটির জন্য ডিভাইসের চেয়ে নতুন Android দরকার।'
'inst.e.space' = 'যথেষ্ট খালি জায়গা নেই। টুইক > ক্যাশ মুছুন চেষ্টা করুন, বা অ্যাপ আনইনস্টল করুন।'
'inst.e.downgrade' = 'নতুন সংস্করণ আগে থেকেই ইনস্টল আছে।'
'inst.e.parse' = 'ফাইলটি বৈধ অ্যাপ নয়, নষ্ট, অথবা এমন প্যাকেজ যা .apks / .xapk হিসেবে ইনস্টল করতে হয়।'
'apk.title' = 'এই PC থেকে অ্যাপ ফাইল ইনস্টল করুন'
'apk.warn' = 'শুধু অফিসিয়াল সাইট বা ডেভেলপারের GitHub-এর ফাইল ইনস্টল করুন। যেকোনো ডাউনলোড সাইটের APK অ্যাডওয়্যারের প্রধান উৎস। সমর্থিত: .apk (এক বা একাধিক অংশ একসাথে), .apks ও .xapk প্যাকেজ।'
'apk.dialog' = 'ইনস্টলের জন্য অ্যাপ ফাইল বেছে নিন'
'apk.typepath' = 'উইন্ডোতে কোনো ফাইল বাছা হয়নি - ফাইলটি এই উইন্ডোতে পেস্ট বা টেনেও আনতে পারেন।'
'apk.path' = 'ফাইলের পথ (একাধিক: "পথ১" "পথ২")'
'apk.notfound' = 'ফাইল পাওয়া যায়নি: {0}'
'apk.apkm' = '.apkm ফাইল APKMirror এনক্রিপ্ট করে এবং সরাসরি ইনস্টল হয় না - .apk বা .apks সংস্করণ ডাউনলোড করুন।'
'apk.confirm' = 'এখনই ইনস্টল করবেন?'
'apk.multi' = 'একাধিক .apk ফাইল: একটি স্প্লিট অ্যাপ হিসেবে একসাথে ইনস্টল হচ্ছে।'
'apk.bundleparts' = 'প্যাকেজ খোলা হয়েছে: এই ডিভাইসের উপযোগী {0}টি অংশ ইনস্টল হচ্ছে।'
'apk.emptybundle' = 'প্যাকেজে কোনো অ্যাপ ফাইল নেই।'
'apk.bundlefail' = 'প্যাকেজ খোলা যায়নি:'
'apk.obb' = 'অতিরিক্ত গেম ডেটা (OBB) কপি হয়েছে।'
'home.title' = 'হোম স্ক্রিন (লঞ্চার)'
'home.explain' = 'বিজ্ঞাপনমুক্ত হোম স্ক্রিন বেছে নিন। প্রোগ্রাম এটি এই PC-তে ডাউনলোড করে ইনস্টল করে, হোম বোতাম দিয়ে খোলায় এবং - মূল হোম স্ক্রিন হোম বোতাম না ছাড়লে - মূলটি বন্ধ করতে পারে (মেমরি বাঁচে, স্বয়ংক্রিয় নিরাপত্তা পরীক্ষাসহ)।'
'home.current' = 'বর্তমান হোম স্ক্রিন: {0}'
'home.currentmark' = 'বর্তমান হোম'
'home.nohome' = 'জরুরি বিকল্প - আসল হোম স্ক্রিন নয়!'
'home.otherinstalled' = 'এই টিভিতে ইনস্টল করা অন্য হোম স্ক্রিন অ্যাপ।'
'home.stockdisabled' = 'বন্ধ করা মূল হোম স্ক্রিন: {0}'
'home.menu.disablestock' = 'এখনই মূল হোম স্ক্রিন বন্ধ করুন (বর্তমান লঞ্চার থাকবে)'
'home.menu.restore' = 'মূল হোম স্ক্রিন আবার চালু করুন'
'home.needother' = 'আগে অন্য একটি লঞ্চার সেট করুন (তালিকা থেকে বেছে নিন)।'
'home.installing' = '{0} ইনস্টল হচ্ছে...'
'home.notinstalled' = 'লঞ্চার ইনস্টল করা যায়নি।'
'home.openonce' = 'প্রাথমিক সেটআপ শেষ করতে একবার খোলা হচ্ছে (টিভিতে অনুরোধ মেনে নিন)...'
'home.setting' = 'ডিফল্ট হোম স্ক্রিন হিসেবে সেট করা হচ্ছে...'
'home.isdefault' = '{0} এখন ডিফল্ট হোম অ্যাপ।'
'home.rejected' = 'সিস্টেম অন্য ডিফল্ট হোম অ্যাপ গ্রহণ করেনি (Google TV-তে স্বাভাবিক)।'
'home.testing' = 'পরীক্ষা: টিভির হোম বোতাম চাপা হচ্ছে...'
'home.works' = 'হোম বোতাম নতুন হোম স্ক্রিন খোলে।'
'home.stillopens' = 'হোম বোতাম এখনও এটি খোলে: {0}'
'home.offerstock' = 'মূল হোম স্ক্রিন এখনও ইনস্টল আছে এবং ব্যাকগ্রাউন্ডে চলে। বন্ধ করলে মেমরি খালি হয় এবং এর বিজ্ঞাপন / সুপারিশ লোড হয় না।'
'home.disablestock.q' = 'মূল হোম স্ক্রিনও বন্ধ করবেন?'
'home.options' = 'মূল হোম স্ক্রিন হোম বোতাম ধরে রেখেছে। সমাধানের উপায় বেছে নিন:'
'home.opt.disable' = 'মূল হোম স্ক্রিন বন্ধ করুন (সবচেয়ে নির্ভরযোগ্য, মেমরি খালি; স্বয়ংক্রিয় পরীক্ষা)'
'home.opt.override' = 'মূলটি রাখুন এবং নতুন লঞ্চারকে হোম বোতাম ধরতে দিন (অ্যাক্সেসিবিলিটি সার্ভিস)'
'home.opt.leave' = 'যেমন আছে রাখুন'
'home.override.on' = 'হোম বোতাম সার্ভিস চালু হয়েছে।'
'home.override.projectivy' = 'Projectivy-তে: সেটিংস > সাধারণ > "Override current launcher" চালু থাকতে হবে।'
'home.override.tvlauncher' = 'TV Launcher-এর সেটিংসে "Home key override" চালু করুন।'
'home.override.manual' = 'লঞ্চারের সেটিংস খুলে হোম বোতাম ধরা চালু করুন, তারপর হোম চাপুন।'
'home.override.none' = '{0}-এর হোম বোতাম সার্ভিস নেই - অপশন 1 ব্যবহার করুন।'
'home.notahome' = '{0} হোম স্ক্রিন অ্যাপ নয়।'
'home.nostock' = 'কোনো মূল হোম স্ক্রিন চালু নেই।'
'home.disablestock.title' = 'মূল হোম স্ক্রিন বন্ধ করুন'
'home.stocklist' = 'বন্ধ হবে: {0}'
'home.disablestock.warn' = 'মূল স্ক্রিনের সুপারিশ, বিজ্ঞাপন ও নির্মাতার শর্টকাট হারাবেন (Google TV-তে প্রোফাইল বাছাই ও "আপনার জন্য" ট্যাবও)। অ্যাপ, Play Store, ইনপুট ও ভয়েস সার্চ কাজ করবে। এরপর সেটিংস নতুন লঞ্চার থেকে খুলতে হবে।'
'home.settingsvisible' = 'টিভির সেটিংস অ্যাপ তালিকায় আছে, নতুন লঞ্চার খুলতে পারবে।'
'home.settingshidden' = 'টিভির সেটিংস অ্যাপ তালিকায় নেই। নিজস্ব সেটিংস বোতামওয়ালা লঞ্চার ব্যবহার করুন (Projectivy-তে আছে), বা প্রধান মেনু E > সেটিংস খুলুন।'
'home.emergencynote' = 'কিছু ভুল হলে: প্রধান মেনু [E] জরুরি মূল হোম স্ক্রিন আবার চালু করে।'
'home.disablestock.confirm' = 'এখনই বন্ধ করবেন?'
'home.stockoff' = 'মূল হোম স্ক্রিন বন্ধ হয়েছে ({0}টি অ্যাপ)। নতুন লঞ্চার এখন আপনার হোম স্ক্রিন।'
'home.safety' = 'নিরাপত্তা পরীক্ষা ব্যর্থ: নতুন লঞ্চার দায়িত্ব নেয়নি। মূল হোম স্ক্রিন আবার চালু হচ্ছে...'
'home.restoredstock' = 'মূল হোম স্ক্রিন ফেরানো হয়েছে।'
'emerg.title' = 'জরুরি - হোম স্ক্রিন নেই / সেটিংস নেই'
'emerg.explain' = 'টিভি কালো স্ক্রিন বা "কোনো হোম অ্যাপ নেই" দেখালে, বা সেটিংস না খুললে ব্যবহার করুন (যেমন মূল লঞ্চার নিজে বন্ধ করার পর)।'
'emerg.noconn' = 'সংযুক্ত নয়। রাউটারের ডিভাইস তালিকায় টিভির IP খুঁজে "টিভির IP ঠিকানা লিখুন" ব্যবহার করুন। "ওয়্যারলেস ডিবাগিং" ব্যবহার করে থাকলে নেটওয়ার্ক খোঁজা ব্যবহার করুন (এটি এলোমেলো পোর্ট খুঁজে পায়)। সংযোগ ছাড়া: রিমোটের সেটিংস / গিয়ার বোতাম, সোর্স বোতামের প্যানেল চাপুন, বা অ্যাসিস্ট্যান্টকে "সেটিংস খোলো" বলুন, তারপর সেটিংস > অ্যাপ > সব অ্যাপ দেখুন > সিস্টেম অ্যাপ দেখান > আপনার হোম অ্যাপ > চালু করুন।'
'emerg.opt.home' = 'মূল হোম স্ক্রিন আবার চালু করুন ও হোম বোতাম ঠিক করুন'
'emerg.opt.settings' = 'এখনই স্ক্রিনে সেটিংস খুলুন'
'emerg.opt.undoall' = 'এই প্রোগ্রামের পরিবর্তন পূর্বাবস্থায় ফেরান'
'emerg.enabled' = 'আবার চালু: {0}'
'emerg.result' = '{0}টি মূল অ্যাপ আবার চালু হয়েছে। স্ক্রিনে এখন: {1}'
'emerg.settingsopen' = 'সেটিংস এখন টিভিতে খোলা থাকার কথা।'
'tw.title' = 'টুইক'
'tw.dns' = 'প্রাইভেট DNS দিয়ে পুরো ডিভাইসে বিজ্ঞাপন আটকান'
'tw.cec' = 'HDMI-CEC: অন্য ডিভাইসকে টিভি চালু করতে দেবেন না'
'tw.anim' = 'অ্যানিমেশনের গতি (দ্রুত মেনু)'
'tw.cache' = 'সব অ্যাপের ক্যাশ মুছুন (জায়গা খালি হয়, নিরাপদ)'
'tw.privacy' = 'গোপনীয়তা সেটিংসের চেকলিস্ট'
'tw.anim.off' = 'বন্ধ'
'tw.anim.normal' = 'স্বাভাবিক'
'tw.anim.done' = '৩টির মধ্যে {0}টি অ্যানিমেশন সেটিং বদলানো হয়েছে।'
'tw.cache.done' = 'অ্যাপ ক্যাশ মুছে ফেলা হয়েছে।'
'dns.old' = 'প্রাইভেট DNS-এর জন্য Android 9 বা নতুন লাগে।'
'dns.current' = 'এখন: মোড={0}, সার্ভার={1}'
'dns.explain' = 'প্রাইভেট DNS পুরো ডিভাইসের ওয়েব ঠিকানা এমন একটি ফিল্টার সার্ভার দিয়ে খোঁজায় যা বিজ্ঞাপন ও ট্র্যাকিং ডোমেন আটকায় - প্রতিটি অ্যাপে। ভিডিওর একই সার্ভার থেকে আসা বিজ্ঞাপন (YouTube) আটকায় না। কিছু কাজ না করলে "বন্ধ" বেছে নিন।'
'dns.adguard' = 'বিজ্ঞাপন ও ট্র্যাকার আটকায়'
'dns.mullvad' = 'বিজ্ঞাপন ও ট্র্যাকার আটকায়'
'dns.custom' = 'নিজস্ব DNS-over-TLS হোস্টনেম'
'dns.off' = 'বন্ধ (সাধারণ DNS)'
'dns.hostprompt' = 'হোস্টনেম (যেমন dns.example.com)'
'dns.badhost' = 'এটি বৈধ হোস্টনেম নয়।'
'dns.ok' = 'প্রাইভেট DNS {0}-এ সেট হয়েছে।'
'dns.fail' = 'ডিভাইস সেটিং গ্রহণ করেনি।'
'dns.offok' = 'প্রাইভেট DNS বন্ধ হয়েছে।'
'cec.state' = 'CEC চালু: {0}  HDMI কমান্ডে চালু হওয়া: {1}  (গ্লোবাল সেটিংস: {2} / {3})'
'cec.explain' = 'কনসোল, সাউন্ডবার, রিসিভার ও কিছু PC এমন HDMI-CEC কমান্ড পাঠায় যা টিভি চালু করে। নির্মাতাদের এর জন্য নিজস্ব মেনু থাকতে পারে (T-Link, Bravia Sync, Anynet+...) - সেটিও দেখুন।'
'cec.nowake' = 'CEC রাখুন, কিন্তু ডিভাইসকে টিভি চালু করতে দেবেন না'
'cec.off' = 'HDMI-CEC পুরোপুরি বন্ধ করুন'
'cec.on' = 'HDMI-CEC আবার পুরোপুরি চালু করুন'
'cec.done' = 'হয়ে গেছে।'
'cec.fail' = 'এই টিভি PC থেকে এই পরিবর্তন করতে দেয় না - এর নিজস্ব মেনু ব্যবহার করুন।'
'priv.1' = '1. সেটিংস > গোপনীয়তা > বিজ্ঞাপন: বিজ্ঞাপন ID মুছুন বা রিসেট করুন এবং ব্যক্তিগতকৃত বিজ্ঞাপন প্রত্যাখ্যান করুন।'
'priv.2' = '2. সেটিংস > গোপনীয়তা > ব্যবহার ও ডায়াগনস্টিক: বন্ধ করুন।'
'priv.3' = '3. সেটিংস > গোপনীয়তা > লোকেশন: দরকার না হলে বন্ধ করুন।'
'priv.4' = '4. নির্মাতার গোপনীয়তা মেনু (প্রায়ই সেটিংস > গোপনীয়তা, সিস্টেম বা "ব্যবহারকারী চুক্তি"-তে): "দেখার তথ্য", ACR / কনটেন্ট শনাক্তকরণ ও "অভিজ্ঞতা উন্নয়ন" প্রোগ্রামের সম্মতি প্রত্যাহার করুন।'
'priv.5' = '5. Google TV: সেটিংস > অ্যাকাউন্ট > আপনার অ্যাকাউন্ট > "শুধু অ্যাপ মোড" সব সুপারিশের সারি সরিয়ে দেয়।'
'priv.6' = '6. সেটিংস > অ্যাপ > নিরাপত্তা > অজানা উৎস: দরকার না হলে কোনো অ্যাপকে অন্য অ্যাপ ইনস্টল করতে দেবেন না।'
'undo.title' = 'পরিবর্তন পূর্বাবস্থায় ফেরান'
'undo.none' = 'এই ডিভাইসের জন্য ফেরানোর কিছু নেই।'
'undo.all' = 'সব ফেরান'
'undo.one' = 'একে একে'
'undo.pick' = 'নম্বর বেছে নিন'
'undo.pickprompt' = 'ফেরানোর নম্বর (যেমন 1,3)'
'undo.ask' = '{0} {1} ফেরাবেন?'
'undo.done' = 'ফেরানো হয়েছে: {0} {1}'
'undo.fail' = 'ফেরানো যায়নি: {0} {1}'
'undo.noapk' = '{0}-এর APK ব্যাকআপ নেই - এর উৎস থেকে আবার ইনস্টল করুন (অ্যাপ ইনস্টল মেনু বা Play Store)।'
'undo.restartnote' = 'কিছু পরিবর্তন রিস্টার্টের পরই পুরোপুরি কার্যকর হয়।'
'restore.title' = 'ব্যাকআপ থেকে অ্যাপের অবস্থা ফেরান'
'restore.none' = 'কোনো ব্যাকআপ পাওয়া যায়নি।'
'restore.pick' = 'ব্যাকআপ নম্বর (Enter = বাতিল)'
'restore.nothing' = 'ব্যাকআপের সময় চালু থাকা সব অ্যাপ এখনও চালু।'
'restore.count' = 'ব্যাকআপের সময় চালু থাকা {0}টি অ্যাপ এখন চালু নেই:'
'restore.confirm' = 'সবগুলো আবার চালু করবেন?'
'con.title' = 'ADB কমান্ড কনসোল'
'con.warn' = 'সতর্কতা: এখানে লেখা কমান্ড কোনো সুরক্ষা ছাড়াই সরাসরি ডিভাইসে যায়। কিছু (uninstall, clear, settings put, rm, wipe...) ফেরানো যায় না বা ডিভাইস অকেজো করতে পারে, এবং এগুলো পূর্বাবস্থায় ফেরানোর জন্য রেকর্ড হয় না। শুধু বোঝেন এমন কমান্ড চালান।'
'con.help' = 'adb কমান্ড লিখুন (যেমন "shell pm list packages", "reboot") বা সরাসরি ডিভাইসের শেল কমান্ড (যেমন "pm list packages -d", "dumpsys battery")। "adb" ও ডিভাইস স্বয়ংক্রিয়ভাবে যোগ হয়। Esc চলমান কমান্ড থামায় (যেমন logcat)। বেরোতে exit লিখুন।'
'con.accept' = 'বুঝেছি - কনসোল খুলব?'
'con.nointeractive' = 'এখানে ইন্টার‍্যাক্টিভ শেল সমর্থিত নয় - সরাসরি কমান্ড লিখুন।'
'con.nos' = 'ডিভাইস স্বয়ংক্রিয়ভাবে বাছা হয় - "-s" লিখবেন না।'
'con.danger' = 'এই কমান্ড ডিভাইসে কিছু বদলাতে বা মুছতে পারে এবং ফেরানো নাও যেতে পারে।'
'con.runanyway' = 'তবুও চালাবেন?'
'con.stopped' = 'থামানো হয়েছে।'
'main.files' = 'এই PC থেকে টিভির ডাউনলোড ফোল্ডারে ফাইল পাঠান'
'files.title' = 'টিভিতে ফাইল পাঠান'
'files.explain' = 'এই PC-র ফাইল বা পুরো ফোল্ডার ডিভাইসের ডাউনলোড ফোল্ডারে (/sdcard/Download) কপি করে। ভিডিও, গান, ছবি, APK, ডকুমেন্ট - যেকোনো ফাইল। ফাইল ম্যানেজার (যেমন Material Files) বা VLC, Kodi-এর মতো প্লেয়ার দিয়ে খুলুন।'
'files.pickfiles' = 'ফাইল বেছে নিন'
'files.pickfolder' = 'পুরো ফোল্ডার বেছে নিন'
'files.show' = 'টিভির ডাউনলোড ফোল্ডারের বিষয়বস্তু দেখান'
'files.dialog' = 'পাঠানোর ফাইল বেছে নিন'
'files.folderdialog' = 'পাঠানোর ফোল্ডার বেছে নিন'
'files.space' = 'টিভিতে খালি জায়গা: {0} GB। পাঠাতে হবে: {1} MB।'
'files.nospace' = 'সম্ভবত টিভিতে যথেষ্ট খালি জায়গা নেই।'
'files.esc' = 'বড় ফাইলে সময় লাগতে পারে। Esc বর্তমান ফাইল বাতিল করে।'
'files.sending' = '{0} পাঠানো হচ্ছে ...'
'files.ok' = 'পাঠানো হয়েছে: {0}'
'files.fail' = 'পাঠানো যায়নি: {0}'
'files.done' = '{0}টি আইটেম এখন টিভিতে {1}-এ আছে।'
'files.where' = 'টিভিতে: ফাইল ম্যানেজার ("দরকারি অ্যাপ ইনস্টল করুন"-এ Material Files) বা VLC / Kodi খুলে Download-এ যান।'
'files.listing' = 'টিভিতে {0}-এর বিষয়বস্তু:'
'cat.games' = 'গেম ও গেম স্ট্রিমিং'
'inst.matvt.setup' = 'MATVT সেট হচ্ছে: আগে অন্য অ্যাপের ওপরে দেখানোর অনুমতি, তারপর এর সার্ভিস চালু...'
'inst.matvt.ok' = 'MATVT প্রস্তুত। রিমোটের Info বোতাম (বা আপনার সেট করা কী) পয়েন্টার দেখায় / লুকায়। রিমোট সাড়া না দিলে ATools > পূর্বাবস্থা ব্যবহার করুন, অথবা USB মাউস লাগিয়ে সেটিংস > অ্যাক্সেসিবিলিটি-তে MATVT বন্ধ করুন।'
'inst.matvt.fail' = 'MATVT সেটআপ স্বয়ংক্রিয়ভাবে শেষ করা যায়নি। টিভিতে: আগে সেটিংস > অ্যাপ > বিশেষ অ্যাপ অ্যাক্সেস > অন্য অ্যাপের ওপরে দেখান > MATVT: অনুমতি দিন; তারপরই সেটিংস > অ্যাক্সেসিবিলিটি > MATVT: চালু করুন।'
'dev.title' = 'আপনি কোন ধরনের ডিভাইস নিয়ে কাজ করছেন?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV বক্স...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind ও Alice-যুক্ত অন্য TV)'
'dev.salute' = 'Salute TV - Sber  (StarOS TV, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, Fire TV Edition TV)'
'dev.phone' = 'Android স্মার্টফোন বা ট্যাবলেট  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'অন্য TV সিস্টেম (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - কী করা যায়'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android ফোন / ট্যাবলেট'
'dev.detected' = 'সংযুক্ত ডিভাইসটি দেখে মনে হচ্ছে: {0}।'
'dev.switch' = 'এই ডিভাইস ধরনে যাবেন (প্রস্তাবিত)?'
'main.devtype' = 'ডিভাইসের ধরন: {0}'
'main.changedev' = 'ডিভাইসের ধরন বদলান'
'other.title' = 'অন্য TV সিস্টেম'
'other.why' = 'Samsung Tizen, LG webOS, Roku ও Hisense VIDAA কম্পিউটার থেকে অ্যাপ পরিচালনা করতে দেয় না (ADB নেই)। এদের ডেভেলপার টুলে নির্মাতার অ্যাকাউন্ট লাগে এবং সিস্টেম অ্যাপ সরাতে বা বন্ধ করতে পারে না - তাই ATools এগুলো পরিষ্কার করতে পারে না। তবে এদের মেনুতে ট্র্যাকিং ও বিজ্ঞাপন বন্ধ করতে পারেন (নাম মডেল ও বছর অনুযায়ী আলাদা):'
'other.tizen' = 'Samsung (Tizen): সেটিংস > সহায়তা (বা সাধারণ ও গোপনীয়তা) > শর্তাবলী ও গোপনীয়তা: দেখার তথ্য পরিষেবা, আগ্রহভিত্তিক বিজ্ঞাপন ও ভয়েস শনাক্তকরণ পরিষেবা বন্ধ করুন।'
'other.webos' = 'LG (webOS): সেটিংস > সব সেটিংস > সাধারণ > সিস্টেম > অতিরিক্ত সেটিংস: Live Plus ও হোম প্রচার বন্ধ করুন। ব্যবহারকারী চুক্তিতে দেখার তথ্য, ভয়েস তথ্য ও আগ্রহভিত্তিক বিজ্ঞাপনের সম্মতি প্রত্যাহার করুন।'
'other.roku' = 'Roku: সেটিংস > গোপনীয়তা > স্মার্ট TV অভিজ্ঞতা: "TV ইনপুটের তথ্য ব্যবহার করুন" বন্ধ করুন। সেটিংস > গোপনীয়তা > বিজ্ঞাপন: "বিজ্ঞাপন ট্র্যাকিং সীমিত করুন" চালু করুন।'
'other.vidaa' = 'Hisense (VIDAA): সেটিংস > সিস্টেম / সহায়তা > গোপনীয়তা: দেখার তথ্য (স্মার্ট কনটেন্ট / ACR) ও বিজ্ঞাপন ব্যক্তিগতকরণ বন্ধ করুন।'
'other.router' = 'এই TV-গুলোর জন্য সেরা বিজ্ঞাপন রোধ: রাউটারের DNS AdGuard DNS (94.140.14.14 ও 94.140.15.15)-এর মতো বিজ্ঞাপন-রোধী DNS-এ সেট করুন, বা Pi-hole / AdGuard Home ব্যবহার করুন। এতে বাড়ির সব ডিভাইসে বিজ্ঞাপন ও ট্র্যাকিং আটকায়।'
'other.android' = 'আপনার TV আসলে Android TV / Google TV, YaOS, Salute TV বা Fire OS-এ চললে সেই ধরন বেছে নিন - ATools-এর সবকিছু কাজ করবে।'
'help.phone.1' = 'সেটিংস > ফোন সম্পর্কে: "বিল্ড নম্বর"-এ ৭ বার ট্যাপ করুন যতক্ষণ না বলে আপনি ডেভেলপার (Xiaomi: "MIUI সংস্করণ" / "OS সংস্করণ"; Samsung: ফোন সম্পর্কে > সফটওয়্যার তথ্য > বিল্ড নম্বর)।'
'help.phone.2' = 'সেটিংস > সিস্টেম > ডেভেলপার অপশন (Xiaomi: অতিরিক্ত সেটিংস > ডেভেলপার অপশন): "USB ডিবাগিং" চালু করুন। Xiaomi-তে অ্যাপ ইনস্টলের জন্য "USB ডিবাগিং (নিরাপত্তা সেটিংস)" ও "USB দিয়ে ইনস্টল" ও লাগে (Mi অ্যাকাউন্ট ও SIM কার্ড দরকার)।'
'help.phone.3' = 'ফোনটি USB তারে যুক্ত করুন (জিজ্ঞাসা করলে "ফাইল ট্রান্সফার" বেছে নিন) এবং অপশন [4] USB ব্যবহার করুন। অথবা "ওয়্যারলেস ডিবাগিং" (Android 11+) অপশন [3] দিয়ে - ফোন ও PC একই Wi-Fi-তে।'
'help.phone.4' = 'ফোনে "USB ডিবাগিং অনুমতি দেবেন?" মেনে নিন এবং "এই কম্পিউটার থেকে সবসময় অনুমতি দিন" চিহ্নিত করুন।'
'help.phone.5' = 'Windows ফোন না দেখলে: অন্য তার / USB পোর্ট চেষ্টা করুন; Samsung-এর জন্য Samsung USB ড্রাইভার, অন্য ব্র্যান্ডের জন্য Google USB ড্রাইভার লাগতে পারে।'
'help.yaos.1' = 'সেটিংস > ডিভাইস > সম্পর্কে (নাম আলাদা হতে পারে): ডেভেলপার অপশন খুলতে বিল্ড নম্বরে ৭ বার OK চাপুন, তারপর "USB ডিবাগিং" / "ADB" চালু করুন।'
'help.yaos.2' = '2025+ ফার্মওয়্যারে প্রায়ই সুইচটি থাকে না। অনেক YaOS TV (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) ইঞ্জিনিয়ারিং মেনুসহ CVTE বোর্ড ব্যবহার করে: Menu বোতামওয়ালা IR রিমোটে Menu ~১ সেকেন্ড চেপে ধরে ছেড়ে দিন, বাম উপরে বাম উপরে চাপুন, তারপর ফিরে যান (অন্য কোড: Menu 1 1 4 7, বা সোর্স 2 5 8 0)। তারপর DEBUG > ADB ENABLE > On।'
'help.yaos.3' = 'বিপদ: ইঞ্জিনিয়ারিং মেনুতে আর কিছু ছোঁবেন না - Panel Type, LVDS, Shipping / Board Init ও Aging mode ছবি স্থায়ীভাবে নষ্ট করতে পারে।'
'help.yaos.4' = 'ADB চালুর পর TV-র প্লাগ ~১০ সেকেন্ড খুলে রাখুন। সাবস্ক্রিপশন / কিস্তিতে কেনা TV পুরো টাকা শোধ না হওয়া পর্যন্ত অ্যাপ ইনস্টল আটকায়।'
'help.yaos.5' = 'নেটওয়ার্ক সেটিংস বা রাউটারে TV-র IP খুঁজে [1] বা [2] দিয়ে সংযোগ করুন। দ্রষ্টব্য: YaOS বন্ধ করা অ্যাপ দেরিতে সংরক্ষণ করে - প্লাগ খোলার বদলে ATools-এর রিস্টার্ট ব্যবহার করুন (এটি অপেক্ষা করে)।'
'help.salute.1' = 'StarOS 1.71+: সেটিংস > সম্পর্কে থেকে ডিভাইস ID কপি করুন, একই Sber ID দিয়ে developers.sber.ru/studio-তে লগইন করুন, "আমার ডিভাইস"-এ ডিভাইস যোগ করুন, সেখানে ADB চালু করে TV রিস্টার্ট করুন।'
'help.salute.2' = 'Android 13-এ SberBox / StarOS: বিল্ড নম্বরে ৭ বার ট্যাপ করে Wi-Fi ডিবাগিং চালু করুন। পোর্ট 5555 প্রতিবার রিস্টার্টে বন্ধ হয় - প্রতিবার আবার চালু করুন।'
'help.salute.3' = 'Salute TV-র হোম স্ক্রিন কখনো বন্ধ করা যাবে না (অসীম রিকভারি লুপ)। ATools এটি শুধু লঞ্চারের হোম বোতাম সার্ভিস দিয়ে বদলায়।'
'help.fire.1' = 'সেটিংস > My Fire TV > সম্পর্কে: ডিভাইসের নামে ৭ বার OK চাপুন যতক্ষণ না বলে আপনি ডেভেলপার।'
'help.fire.2' = 'সেটিংস > My Fire TV > ডেভেলপার অপশন: "ADB ডিবাগিং" চালু করুন।'
'help.fire.3' = 'IP ঠিকানা: সেটিংস > My Fire TV > সম্পর্কে > নেটওয়ার্ক। Fire OS Amazon-এর হোম স্ক্রিন বন্ধ করতে দেয় না; ATools লঞ্চারের হোম বোতাম সার্ভিস ব্যবহার করে।'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: সেটিংস > পাসওয়ার্ড ও নিরাপত্তা > অনুমোদন ও প্রত্যাহার: "msa" প্রত্যাহার করুন। সেটিংস > পাসওয়ার্ড ও নিরাপত্তা > গোপনীয়তা > বিজ্ঞাপন পরিষেবা: ব্যক্তিগতকৃত বিজ্ঞাপন বন্ধ করুন। ফাইল ম্যানেজার, নিরাপত্তা, মিউজিক, ভিডিও, থিম, ডাউনলোড ও ক্লিনার-এর সেটিংস খুলে "সুপারিশ পান" বন্ধ করুন।'
'privp.samsung' = 'Samsung: সেটিংস > গোপনীয়তা > কাস্টমাইজেশন সার্ভিস: বন্ধ। সেটিংস > গোপনীয়তা > অন্যান্য গোপনীয়তা সেটিংস > বিজ্ঞাপন: বিজ্ঞাপন ID মুছুন। হোম স্ক্রিনে দীর্ঘ চাপ > ডানে সোয়াইপ: Samsung Free বন্ধ করুন। Galaxy Store ও Samsung অ্যাপে মার্কেটিং নোটিফিকেশন বন্ধ করুন।'
'privp.oppo' = 'OPPO / Realme / OnePlus: ফাইল ম্যানেজার, মিউজিক, ভিডিও, থিম স্টোর, App Market ও ব্রাউজারের সেটিংসে "সুপারিশ পান" / "কনটেন্ট সুপারিশ" বন্ধ করুন; সেটিংস > গোপনীয়তা > বিজ্ঞাপন: বন্ধ।'
'privp.vivo' = 'Vivo: i Manager, V-Appstore ও ব্রাউজার সেটিংসে সুপারিশ বন্ধ করুন; সেটিংস > নিরাপত্তা ও গোপনীয়তা > বিজ্ঞাপন: বন্ধ।'
'privp.transsion' = 'Tecno / Infinix / itel: Phone Master, Palm Store ও Phoenix-এ নোটিফিকেশন ও সুপারিশ বন্ধ করুন। Transsion-এর সিস্টেম টেলিমেট্রি *.shalltry.com ও *.transsion-os.com-এ যায় - এই ডোমেনগুলো RethinkDNS (নিজস্ব ব্লক তালিকা) দিয়ে আটকান।'
'privp.general' = 'সব ফোন: সেটিংস > Google > বিজ্ঞাপন: বিজ্ঞাপন ID মুছুন। বিজ্ঞাপন-রোধী প্রাইভেট DNS চালু করুন (টুইক > 1) - আনইনস্টল-অযোগ্য সিস্টেম অ্যাপের বেশিরভাগ বিজ্ঞাপন সরে যায়। যে অ্যাপ রাখতেই হবে কিন্তু বিজ্ঞাপন দেখায়, RethinkDNS ফায়ারওয়াল দিয়ে তার ইন্টারনেট বন্ধ করুন (দরকারি অ্যাপ ইনস্টল করুন)।'
'uad.loading' = 'কমিউনিটির পরিষ্কার-তালিকা আপডেট হচ্ছে (Universal Android Debloater, ~3 MB)...'
'uad.failed' = 'কমিউনিটি তালিকা পাওয়া যায়নি - ATools-এর নিজস্ব তালিকা দিয়ে চলছে।'
'uad.count' = 'কমিউনিটি তালিকা: {0}টি পরিচিত প্যাকেজ।'
'scan.uadcat' = 'কমিউনিটি তালিকা'
'scan.uadsum' = 'কমিউনিটি তালিকা: আরও {0}টি ইনস্টল করা অ্যাপ "সরানোর পরামর্শ", {1}টি "উন্নত" হিসেবে চিহ্নিত।'
'scan.uadreview' = 'কমিউনিটি তালিকার {0}টি "প্রস্তাবিত" অ্যাপ এখন দেখবেন?'
'scan.uadadv' = '{0}টি "উন্নত" অ্যাপও দেখবেন (সাধারণত নিরাপদ, তবে আপনার ব্যবহৃত বৈশিষ্ট্য সরে যেতে পারে)?'
'lbl.repl' = 'বিকল্প (দরকারি অ্যাপ ইনস্টল করুন-এ):'
'list.factory' = 'সার্ভিস / ফ্যাক্টরি মেনু - কখনো খুলবেন না (ফ্যাক্টরি সেটিংস বদলাতে বা ইনপুট নষ্ট করতে পারে)।'
'home.notallowed' = 'এই সিস্টেমে মূল হোম স্ক্রিন বন্ধ করা উচিত নয় (রিকভারি / বুট লুপের ঝুঁকি)। নতুন লঞ্চার তার অ্যাক্সেসিবিলিটি সার্ভিস দিয়ে হোম বোতাম নেয়।'
'home.wifiowner' = 'সংরক্ষিত Wi-Fi নেটওয়ার্কগুলো {0}-এর - বন্ধ করলে সেগুলো মুছে যাবে। বাতিল করা হয়েছে।'
'reboot.sync' = 'রিস্টার্টের আগে Android-কে পরিবর্তন সংরক্ষণ করতে ১৫ সেকেন্ড অপেক্ষা করা হচ্ছে...'
'dns.tvnote' = 'কিছু TV-তে (বিশেষত YaOS / Salute TV ও কিছু স্ট্রিমিং অ্যাপে) প্রাইভেট DNS পরিষেবা নষ্ট করে - কিছু কাজ না করলে বন্ধ বেছে নিন।'
'cat.adblock' = 'বিজ্ঞাপন রোধ'
'cat.replace' = 'সিস্টেম অ্যাপের বিজ্ঞাপনমুক্ত বিকল্প'
'restore.thisdev' = 'এই ডিভাইস'
'restore.showall' = 'সব ডিভাইসের ব্যাকআপ দেখান'
'restore.nonefordev' = 'এই ডিভাইসের এখনও কোনো ব্যাকআপ নেই - সব ডিভাইসের ব্যাকআপ দেখানো হচ্ছে (শুধু এই ডিভাইসে থাকা অ্যাপ আবার চালু হবে)।'
'main.mic' = 'মাইক্রোফোন: কোন অ্যাপ শুনতে পারে, চালু / বন্ধ'
'mic.title' = 'মাইক্রোফোন'
'mic.explain' = 'নিচের প্রতিটি অ্যাপ Android-এর কাছে মাইক্রোফোনের অনুমতি চেয়েছে। ON = চলার সময় রেকর্ড করতে পারে; OFF দেখায় কেন পারে না। পরিবর্তন রেকর্ড হয় এবং ফেরানো যায় (প্রধান মেনু 9)।'
'mic.tvnote' = 'বেশিরভাগ টিভিতে মাইক্রোফোন রিমোটে থাকে: ভয়েস বোতাম শব্দ ভয়েস অ্যাসিস্ট্যান্ট অ্যাপে (নিচে চিহ্নিত) পাঠায়। সেই অ্যাপ আটকালে ভয়েস সার্চ বন্ধ হয়ে যায়।'
'mic.reading' = 'মাইক্রোফোন অ্যাক্সেস পরীক্ষা হচ্ছে...'
'mic.sys.on' = 'সিস্টেম মাইক্রোফোন সুইচ: ON'
'mic.sys.off' = 'সিস্টেম মাইক্রোফোন সুইচ: OFF - কোনো অ্যাপ রেকর্ড করতে পারে না'
'mic.sys.turnoff' = 'সিস্টেম মাইক্রোফোন সুইচ বন্ধ করুন (একসাথে সব অ্যাপ আটকায়)'
'mic.sys.turnon' = 'সিস্টেম মাইক্রোফোন সুইচ চালু করুন'
'mic.summary' = '{0}টি অ্যাপ মাইক্রোফোন ব্যবহার করতে পারে, {1}টি পারে না।'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (অ্যাপ বন্ধ)'
'mic.off.revoked' = 'OFF (অনুমতি সরানো)'
'mic.off.blocked' = 'OFF (আটকানো)'
'mic.main' = 'ভয়েস অ্যাসিস্ট্যান্ট'
'mic.lastused' = 'শেষ ব্যবহার {0} আগে'
'mic.inuse' = 'এখন মাইক্রোফোন ব্যবহার করছে'
'mic.none' = 'কোনো ইনস্টল করা অ্যাপ মাইক্রোফোন চায় না।'
'mic.prompt' = 'বিস্তারিতের জন্য অ্যাপ নম্বর, বা একটি অক্ষর'
'mic.allon' = 'সব আটকানো অ্যাপকে আবার মাইক্রোফোনের অনুমতি দিন (বন্ধ ভয়েস অ্যাসিস্ট্যান্ট আবার চালু হয়)'
'mic.alloff' = 'জরুরি অ্যাপ (কল, Bluetooth) ছাড়া সব অ্যাপের মাইক্রোফোন আটকান'
'mic.allow' = 'মাইক্রোফোনের অনুমতি দিন'
'mic.block' = 'মাইক্রোফোন আটকান (অ্যাপ চলবে, শুধু রেকর্ড করতে পারবে না)'
'mic.allowed' = 'মাইক্রোফোনের অনুমতি দেওয়া হয়েছে: {0}'
'mic.blocked' = 'মাইক্রোফোন আটকানো হয়েছে: {0}'
'mic.failed' = 'ডিভাইস {0}-এর পরিবর্তন গ্রহণ করেনি।'
'mic.essential' = 'কল / Bluetooth হেডসেটের জন্য দরকার - বদলানো হয়নি।'
'mic.perm' = 'অনুমতি: {0}'
'mic.op' = 'আটকানোর সুইচ (app-ops): {0}'
'mic.granted' = 'দেওয়া'
'mic.notgranted' = 'দেওয়া হয়নি'
'mic.sys.failed' = 'ডিভাইস পরিবর্তন গ্রহণ করেনি (এই মডেলে হয়তো সিস্টেম মাইক্রোফোন সুইচ নেই)।'
'mic.done' = 'হয়ে গেছে: {0}টি অ্যাপ বদলানো হয়েছে।'
'inst.tvbro.tip' = 'TV Bro: বিজ্ঞাপন রোধ ডিফল্টভাবে চালু (সেটিংস > বিজ্ঞাপন রোধ: ফিল্টার তালিকা, চালু / বন্ধ)। এটি নিজের GitHub পেজ থেকে নিজেই আপডেট হয় - Play Store লাগে না।'
'main.wake' = 'টিভি নিজে থেকে কেন চালু হলো? (চালু হওয়ার কারণ পরীক্ষা)'
'main.remote' = 'রিমোট কন্ট্রোল এবং PC কীবোর্ড থেকে টাইপ'
'main.net' = 'ইন্টারনেট ব্যবহার: কোন অ্যাপ ডেটা পাঠায় ও নেয়'
'main.bg' = 'ব্যাকগ্রাউন্ড কার্যকলাপ: ব্যবহার না হলে অ্যাপ চালানো বন্ধ'
'main.perms' = 'অনুমতি: ক্যামেরা, লোকেশন, পরিচিতি, ফাইল, ওভারলে...'
'wake.title' = 'চালু হওয়ার কারণ পরীক্ষা: টিভি কেন চালু হলো?'
'wake.reading' = 'টিভির পাওয়ার, HDMI-CEC ও ইভেন্ট লগ পড়া হচ্ছে...'
'wake.uptime' = 'শেষ চালুর পর থেকে {0} চলছে। চালুর কারণ: {1}'
'wake.recentboot' = 'টিভি {0} আগে রিস্টার্ট হয়েছে - রিস্টার্ট (যেমন রাতের আপডেট) নিজে থেকে চালু হওয়ার মতো দেখাতে পারে।'
'wake.power' = 'Android পাওয়ার সার্ভিস:'
'wake.reason.hdmi' = 'শেষবার চালু হয়েছে HDMI-CEC থেকে: একটি যুক্ত ডিভাইস টিভি চালু করতে বলেছে।'
'wake.reason.button' = 'শেষবার চালু হয়েছে বোতাম (রিমোট বা টিভি) থেকে।'
'wake.reason.app' = 'শেষবার চালু হওয়ার অনুরোধ করেছে কোনো অ্যাপ বা সিস্টেম সার্ভিস (কাস্টিং, Google Home, টাইমার...)।'
'wake.cec' = 'যুক্ত ডিভাইস থেকে পাওয়া HDMI-CEC "চালু করো" কমান্ড:'
'wake.cec.none' = 'টিভির সাম্প্রতিক লগে কোনো HDMI-CEC "চালু করো" কমান্ড নেই।'
'wake.cec.from' = '{0}টি চালুর কমান্ড, পাঠিয়েছে: {1}'
'wake.dev.play' = 'একটি প্লেয়ার (PC, কনসোল, স্ট্রিমিং বক্স)'
'wake.dev.rec' = 'একটি রেকর্ডার'
'wake.dev.tuner' = 'একটি সেট-টপ বক্স / টিউনার'
'wake.dev.audio' = 'একটি সাউন্ডবার / AV রিসিভার'
'wake.dev.other' = 'অন্য একটি HDMI ডিভাইস'
'wake.screen' = 'স্ক্রিন চালু / বন্ধের সাম্প্রতিক ঘটনা:'
'wake.screen.none' = 'ইভেন্ট লগে স্ক্রিন চালু / বন্ধের রেকর্ড নেই (এটি শুধু শেষ কয়েক ঘণ্টা রাখে)।'
'wake.alarms' = 'টিভির প্রসেসর সবচেয়ে বেশি জাগায় যে অ্যাপগুলো (চালুর পর থেকে):'
'wake.tips' = 'অন্যান্য সাধারণ কারণ: বাড়ির কোনো ফোন থেকে কাস্টিং বা "টিভিতে দেখুন" (বিল্ট-ইন Chromecast টিভি জাগাতে পারে), Google Home রুটিন, টিভির নিজস্ব অন-টাইমার, নেটওয়ার্ক স্ট্যান্ডবাই (পাওয়ার সেটিংসে "Wi-Fi / LAN দিয়ে চালু") এবং রাতে ইনস্টল হওয়া আপডেট।'
'wake.opt.cec' = 'HDMI-CEC সেটিংস (ডিভাইসকে টিভি চালু করতে দেবেন না)'
'wake.opt.bg' = 'অ্যাপের ব্যাকগ্রাউন্ড কার্যকলাপ সীমিত করুন'
'remote.title' = 'রিমোট কন্ট্রোল'
'remote.help' = 'তীর = সরান, Enter = OK, Esc / Backspace = ফিরে যান, Home বা H = হোম, + / - = ভলিউম, M = মিউট, Space বা P = চালান / থামান, I = তথ্য, S = সেটিংস, T = টেক্সট টাইপ, Delete = একটি অক্ষর মুছুন, Q = বেরোন।'
'remote.typeprompt' = 'টিভিতে টাইপ করার টেক্সট (Enter = পাঠান, ফাঁকা = বাতিল)'
'remote.ascii' = 'টিভির টেক্সট ইনপুট শুধু ইংরেজি অক্ষর, সংখ্যা ও চিহ্ন নেয় - বাকি অক্ষর বাদ দেওয়া হয়েছে।'
'remote.sent' = '{0}টি অক্ষর টাইপ হয়েছে।'
'net.title' = 'অ্যাপ অনুযায়ী ইন্টারনেট ব্যবহার'
'net.reading' = 'নেটওয়ার্ক পরিসংখ্যান পড়া হচ্ছে...'
'net.none' = 'এই ডিভাইস অ্যাপ অনুযায়ী নেটওয়ার্ক পরিসংখ্যান দেয় না।'
'net.since' = '{0} থেকে ডেটা। অ্যাপ অনুযায়ী ডাউনলোড (v) / আপলোড (^), সব নেটওয়ার্ক:'
'net.explain' = 'স্ট্রিমিং অ্যাপ অনেক ডাউনলোড করে - এটা স্বাভাবিক। যে অ্যাপ আপনি কখনো ব্যবহার করেন না, বা চিহ্নিত (হলুদ) অ্যাপের আপলোড সাধারণত টেলিমেট্রি বা বিজ্ঞাপন।'
'net.total' = 'মোট: {0} এসেছে, {1} গেছে।'
'net.prompt' = 'কাজের জন্য অ্যাপ নম্বর, বা একটি অক্ষর'
'net.uid' = 'সিস্টেম ব্যবহারকারী {0}'
'bg.title' = 'ব্যাকগ্রাউন্ড কার্যকলাপ'
'bg.explain' = 'সীমিত অ্যাপ ব্যাকগ্রাউন্ডে সার্ভিস বা কাজ চালাতে বা নিজে থেকে শুরু হতে পারে না; খুললে স্বাভাবিকভাবে চলে। যে ফ্যাক্টরি অ্যাপ বন্ধ করা যায় না তাদের জন্য কাজের। রেকর্ড হয় - প্রধান মেনু 9 দিয়ে ফেরান।'
'bg.reading' = 'ব্যাকগ্রাউন্ড সেটিংস পড়া হচ্ছে...'
'bg.restricted' = 'সীমিত'
'bg.normal' = 'স্বাভাবিক'
'bg.none' = 'কোনো প্রস্তাবিত অ্যাপ নেই - যেকোনো অ্যাপ খুঁজতে S চাপুন।'
'bg.restrictall' = 'সব প্রস্তাবিত অ্যাপ সীমিত করুন'
'bg.unrestrictall' = 'সব ব্যাকগ্রাউন্ড সীমা তুলে নিন'
'bg.search' = 'যেকোনো ইনস্টল করা অ্যাপ খুঁজুন'
'bg.searchprompt' = 'প্যাকেজ নামের অংশ'
'bg.nomatch' = 'কোনো ইনস্টল করা অ্যাপ মেলেনি।'
'bg.done.on' = 'ব্যাকগ্রাউন্ড সীমিত: {0}'
'bg.done.off' = 'ব্যাকগ্রাউন্ড অনুমোদিত: {0}'
'bg.failed' = 'ডিভাইস {0}-এর পরিবর্তন গ্রহণ করেনি।'
'bg.skip' = '{0}: বাদ দেওয়া হয়েছে (হোম স্ক্রিন, কীবোর্ড, ভয়েস অ্যাসিস্ট্যান্ট, ATools দিয়ে ইনস্টল বা জরুরি)।'
'bg.count' = '{0}টি অ্যাপ বদলানো হয়েছে।'
'perm.title' = 'অনুমতি'
'perm.explain' = 'কোন অ্যাপ সংবেদনশীল বৈশিষ্ট্য ব্যবহার করতে পারে। অ্যাপ দেখতে একটি গ্রুপ বেছে নিন। আটকালে অনুমতি সরে যায় এবং app-ops-এও আটকানো হয়, যাতে অ্যাপ সহজে তা ফিরে না পায়। রেকর্ড হয় - প্রধান মেনু 9 দিয়ে ফেরান।'
'perm.reading' = 'অনুমতি পড়া হচ্ছে...'
'perm.g.camera' = 'ক্যামেরা'
'perm.g.location' = 'লোকেশন'
'perm.g.contacts' = 'পরিচিতি'
'perm.g.files' = 'ছবি, ভিডিও ও ফাইল'
'perm.g.overlay' = 'অন্য অ্যাপের ওপরে দেখানো'
'perm.g.install' = 'অন্য অ্যাপ ইনস্টল করা'
'perm.g.sms' = 'SMS বার্তা'
'perm.g.calls' = 'কল লগ'
'perm.g.phone' = 'ফোনের পরিচয় (IMEI, নম্বর)'
'perm.g.mic' = 'মাইক্রোফোন (মাইক্রোফোন স্ক্রিন খোলে)'
'perm.count' = '{0}টির অ্যাক্সেস আছে, {1}টির নেই'
'perm.access' = 'অ্যাক্সেস'
'perm.blocked' = 'অ্যাক্সেস নেই'
'perm.none' = 'কোনো ইনস্টল করা অ্যাপ এটি চায় না।'
'perm.allow' = 'অনুমতি দিন'
'perm.block' = 'আটকান'
'perm.allowed' = 'অনুমতি দেওয়া হয়েছে: {0}'
'perm.blockdone' = 'আটকানো হয়েছে: {0}'
'perm.blockall' = 'তালিকার জরুরি অ্যাপ ছাড়া সব অ্যাপের জন্য আটকান'
'mic.rec' = 'স্পিচ রিকগনাইজার: কোন অ্যাপ কথাকে লেখায় বদলায়'
'mic.rec.title' = 'স্পিচ রিকগনাইজার'
'mic.rec.explain' = 'SmartTube-এর মতো অ্যাপ আপনার কণ্ঠ লেখায় বদলাতে এই অ্যাপে পাঠায়। Google-এর রিকগনাইজারের জন্য Google TV Home লাগতে পারে; FUTO Voice Input-এর মতো অফলাইন রিকগনাইজার তা ছাড়াই চলে। রেকর্ড হয় - প্রধান মেনু 9 দিয়ে ফেরান।'
'mic.rec.current' = 'বর্তমান স্পিচ রিকগনাইজার: {0}'
'mic.rec.none' = 'এই ডিভাইসে কোনো স্পিচ রিকগনাইজার পাওয়া যায়নি।'
'mic.rec.done' = 'স্পিচ রিকগনাইজার {0}-এ সেট হয়েছে।'
'inst.futo.tip' = 'FUTO Voice Input: সেটআপ শেষ করতে ও স্পিচ মডেল ডাউনলোড করতে ডিভাইসে একবার খুলুন। তারপর মাইক্রোফোন > V (স্পিচ রিকগনাইজার)-এ বেছে নিন। Android যদি জিজ্ঞাসা করে ভয়েস ইনপুটের জন্য কোন অ্যাপ, FUTO Voice Input বেছে নিন। কিছু না শুনলে টিভি রিমোটের মাইক্রোফোন একে দেয় না - সেখানেই Google-এ ফিরে যান।'
'main.open' = 'টিভিতে একটি অ্যাপ খুলুন'
'open.title' = 'অ্যাপ খুলুন'
'open.prompt' = 'খুলতে অ্যাপ নম্বর, বা তালিকা ছাঁকতে টেক্সট (Enter = ফিরে যান)'
'open.filter' = 'ফিল্টার: "{0}" ({1}টি অ্যাপ)'
'open.none' = 'কোনো অ্যাপ মেলেনি।'
'con.exit' = 'প্রধান মেনুতে ফিরতে: exit লিখুন, বা ফাঁকা লাইনে Esc চাপুন, বা Ctrl+C। উপর / নিচ তীর = আগের কমান্ড।'
}


$Script:Strings['de'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[J/n]'
'yn.no' = '[j/N]'
'yn.invalid' = 'Bitte mit j (ja) oder n (nein) antworten.'
'key.invalid' = 'Wählen Sie eines von:'
'pause' = 'Eingabetaste drücken, um fortzufahren'
'choice' = 'Ihre Wahl'
'back' = 'Zurück'
'cancelled' = 'Abgebrochen.'
'invalid.number' = 'Ungültige Nummer.'
'continue.anyway' = 'Trotzdem fortfahren?'
'installed' = 'installiert'
'downloading' = 'Wird heruntergeladen...'
'download.failed' = 'Download fehlgeschlagen:'
'report.saved' = 'Gespeichert unter: {0}'
'log.fail' = 'Änderungsprotokoll konnte nicht geschrieben werden.'
'tv.refused' = 'Der Fernseher hat abgelehnt:'
'bye' = 'Getrennt. Aus Sicherheitsgründen können Sie „USB-Debugging“ auf dem Fernseher wieder ausschalten (Einstellungen > System > Entwickleroptionen).'
'start.reconnect' = 'Verbinde erneut mit dem letzten Fernseher ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB ist Googles offizielles Werkzeug zur Kommunikation mit Android-Geräten. Es ist ein portabler Ordner (ca. 7 MB), der neben diesem Programm entpackt wird - in Windows wird nichts installiert. Mit dem Download akzeptieren Sie Googles Platform-Tools-Lizenz.'
'adb.download' = 'Jetzt herunterladen?'
'adb.needed' = 'Für diese Aktion wird ADB benötigt.'
'adb.notfound' = 'adb.exe wurde nach dem Entpacken nicht gefunden.'
'adb.ready' = 'ADB ist bereit.'
'adb.sigok' = 'Die Signatur von adb.exe ist gültig ({0}).'
'adb.signo' = 'Die Signatur von adb.exe konnte nicht geprüft werden ({0}).'
'find.nolan' = 'Kein Heimnetz-Adapter gefunden (nur VPN / virtuelle Adapter). Geben Sie stattdessen die IP-Adresse des Fernsehers ein.'
'find.scanning' = 'Suche nach Android-Geräten in {0} ...'
'find.none' = 'Kein Fernseher gefunden. Prüfen Sie, ob „USB-Debugging“ an ist und der Fernseher im selben Netz ist, oder geben Sie seine IP-Adresse ein.'
'find.found' = 'Gefunden:'
'find.pick' = 'Nummer zum Verbinden (Eingabe = 1)'
'conn.title' = 'Mit einem Fernseher verbinden'
'conn.last' = 'Mit dem letzten Fernseher verbinden ({0})'
'conn.search' = 'Mein Netzwerk automatisch durchsuchen'
'conn.typeip' = 'IP-Adresse des Fernsehers eingeben'
'conn.pair' = 'Mit Code koppeln („Kabelloses Debugging“, neuere Firmware)'
'conn.usb' = 'Gerät per USB-Kabel verbunden'
'conn.help' = 'Wie schalte ich das Debugging am Fernseher ein?'
'conn.ipprompt' = 'IP-Adresse (z. B. 192.168.1.23 oder 192.168.1.23:5555)'
'conn.connecting' = 'Verbinde mit {0} ...'
'conn.unreachable' = 'Der Fernseher ist unter dieser Adresse nicht erreichbar.'
'conn.unreachable.hint' = 'Prüfen Sie die IP-Adresse, ob der Fernseher an ist und Debugging aktiviert ist. „Kabelloses Debugging“ nutzt einen anderen Port - verwenden Sie die Suche oder das Koppeln.'
'conn.lookattv' = 'Schauen Sie auf den Fernseher: ein Fenster „USB-Debugging zulassen?“ sollte erscheinen.'
'conn.allow' = '„Von diesem Computer immer zulassen“ ankreuzen und Zulassen wählen. Warte bis zu 2 Minuten...'
'conn.notauth' = 'Der Fernseher hat diesen PC nicht zugelassen.'
'conn.notauth.hint' = 'Wenn kein Fenster erschien, Debugging am Fernseher aus- und wieder einschalten und erneut versuchen.'
'conn.ok' = 'Verbunden mit {0}.'
'conn.lost' = 'Verbindung zum Fernseher verloren - verbinde neu...'
'usb.none' = 'Kein USB-Gerät gefunden.'
'pair.explain' = 'Am Fernseher: Entwickleroptionen > Kabelloses Debugging > „Gerät über Kopplungscode koppeln“. Es zeigt IP:Port und einen 6-stelligen Code.'
'pair.hostport' = 'IP:Port aus dem Kopplungsfenster'
'pair.code' = '6-stelliger Code'
'pair.ok' = 'Gekoppelt.'
'pair.next' = 'Verwenden Sie jetzt IP:Port vom Hauptbildschirm „Kabelloses Debugging“ (anderer Port).'
'pair.connectport' = 'IP:Port des Hauptbildschirms „Kabelloses Debugging“'
'pair.fail' = 'Koppeln fehlgeschlagen. Codes verfallen schnell - Kopplungsfenster erneut öffnen und wiederholen.'
'help.title' = 'Debugging aktivieren (einmalig)'
'help.1' = '1. Einstellungen > System > Info (oder Geräteeinstellungen > Info). 7-mal OK auf „Build“ / „Android TV OS-Build“ drücken, bis Sie Entwickler sind.'
'help.2' = '2. Einstellungen > System > Entwickleroptionen: „USB-Debugging“ einschalten. Bei vielen Fernsehern erlaubt das auch Netzwerkverbindungen über Port 5555.'
'help.3' = '3. Gibt es stattdessen „Kabelloses Debugging“, schalten Sie es ein und nutzen die Kopplungsoption.'
'help.4' = '4. IP des Fernsehers: Einstellungen > Netzwerk und Internet > Ihr Netzwerk. Kommen Sie nicht in die Einstellungen, schauen Sie in die Geräteliste Ihres Routers.'
'help.5' = '5. PC und Fernseher müssen im selben Heimnetz sein. VPN-Apps auf dem PC können lokale Verbindungen blockieren - LAN-Zugriff erlauben oder pausieren.'
'help.6' = '6. Bei der ersten Verbindung zeigt der Fernseher „USB-Debugging zulassen?“: „Immer zulassen“ ankreuzen und Zulassen wählen.'
'help.7' = 'Wenn Sie fertig sind, können Sie Debugging wieder ausschalten - das ist am sichersten.'
'main.connected' = 'Verbunden: {0}  ({1})  Android {2}'
'main.notconnected' = 'Noch kein Fernseher verbunden - wählen Sie [1] oder eine beliebige Aktion, dann wird nachgefragt.'
'main.connect' = 'Mit Fernseher verbinden / Fernseher wechseln'
'main.scan' = 'Nach Adware, Malware und Bloatware suchen'
'main.list' = 'Installierte Apps - vollständige Liste mit Beschreibungen (Apps verwalten)'
'main.install' = 'Nützliche Apps installieren (vom PC geladen, ohne Play Store)'
'main.apk' = 'APK / APKS / XAPK-Datei von diesem PC installieren'
'main.home' = 'Startbildschirm: Launcher ersetzen / den Standard-Launcher deaktivieren'
'main.tweaks' = 'Optimierungen: Werbeblock-DNS, HDMI-CEC-Einschalten, Animationen, Cache'
'main.backup' = 'Sicherung von App-Zuständen und Einstellungen'
'main.undo' = 'Änderungen dieses Programms rückgängig machen'
'main.restore' = 'App-Zustände aus einer Sicherung wiederherstellen'
'main.console' = 'ADB-Befehlskonsole (fortgeschritten)'
'main.emergency' = 'NOTFALL: kein Startbildschirm / Einstellungen nicht erreichbar'
'main.reboot' = 'Fernseher neu starten'
'main.lang' = 'Sprache'
'main.quit' = 'Beenden'
'reboot.confirm' = 'Fernseher jetzt neu starten?'
'reboot.done' = 'Der Fernseher startet neu. Warten Sie etwa eine Minute vor der nächsten Aktion.'
'state.enabled' = 'an'
'state.disabled' = 'deaktiviert'
'state.removed' = 'für Nutzer entfernt'
'state.absent' = 'nicht installiert'
'src.preinstalled' = 'vorinstalliert'
'lbl.package' = 'Paket'
'lbl.type' = 'Art'
'lbl.risk' = 'Risiko'
'lbl.state' = 'Status'
'lbl.source' = 'Quelle'
'lbl.version' = 'Version'
'lbl.whatitis' = 'Was es ist:'
'lbl.youlose' = 'Sie verlieren:'
'act.disable' = 'Deaktivieren'
'act.enable' = 'Aktivieren'
'act.remove' = 'Für Nutzer entfernen (umkehrbar)'
'act.uninstall' = 'Vollständig deinstallieren'
'act.restore' = 'Neu installieren (Werkskopie)'
'act.skip' = 'Überspringen'
'act.stop' = 'Stopp'
'act.open' = 'Auf dem Fernseher öffnen'
'act.forcestop' = 'Jetzt erzwingen zu beenden'
'act.settings' = 'Seine Einstellungsseite auf dem Fernseher öffnen'
'act.cleardata' = 'Alle Daten löschen (nicht umkehrbar)'
'app.disabled' = 'Deaktiviert (rückgängig: Hauptmenü 9).'
'app.enabled' = 'Aktiviert.'
'app.removed' = 'Für diesen Nutzer entfernt (rückgängig: Hauptmenü 9).'
'app.restored' = 'Neu installiert.'
'app.uninstalled' = 'Deinstalliert.'
'app.tryremove' = 'Stattdessen „für Nutzer entfernen“ versuchen (ebenfalls umkehrbar)?'
'app.backupapk' = 'Zuerst eine Kopie der APK behalten (damit Rückgängig sie neu installieren kann)?'
'app.nolaunch' = 'Diese App hat keinen Bildschirm, der sich auf einem Fernseher öffnen lässt.'
'app.opened' = 'Auf dem Fernseher geöffnet.'
'app.stopped' = 'Beendet.'
'app.settingsopen' = 'Die Einstellungsseite ist auf dem Fernseher geöffnet.'
'app.clearwarn' = 'Dies löscht Daten, Anmeldungen und Einstellungen der App dauerhaft. Nicht umkehrbar.'
'app.cleared' = 'Daten gelöscht.'
'home.iscurrent' = 'Diese App ist der AKTUELLE STARTBILDSCHIRM. Ohne anderen Startbildschirm hat der Fernseher danach keinen mehr (mit der NOTFALL-Option reparieren).'
'backup.title' = 'Sicherung'
'backup.explain' = 'Speichert die vollständige App-Liste (an / aus) und alle Android-Einstellungen unter backups\<Gerät>\<Datum und Uhrzeit> auf diesem PC. Hauptmenü 0 kann jede App in den hier gespeicherten Zustand zurückversetzen.'
'backup.saved' = 'gespeichert {0}'
'backup.askapk' = 'Auch die APK-Dateien selbst installierter Apps kopieren? (kann dauern)'
'backup.apkok' = '{0} APK-Datei(en) von {1} gespeichert'
'backup.apkfail' = 'APK von {0} konnte nicht kopiert werden.'
'backup.done' = 'Sicherung gespeichert unter: {0}'
'scan.title' = 'Nach Adware, Malware und Bloatware suchen'
'scan.reading' = 'App-Liste wird gelesen...'
'scan.noread' = 'App-Liste konnte nicht gelesen werden.'
'scan.checksec' = 'Sicherheitsprüfungen laufen...'
'scan.summary' = 'Apps: {0}.  Bekannte Adware / Bloatware: {1}.  Sicherheitsfunde: {2}.  Verdächtige Namen: {3}.'
'scan.sechead' = 'Sicherheitsprüfungen:'
'scan.secfinding' = 'Sicherheitsfund'
'scan.unrecognised' = 'Unbekannt'
'scan.unrec.info' = 'Nicht in den Listen dieses Programms. Der Name deutet auf Werbung, Tracking oder Empfehlungen hin - nur deaktivieren, wenn Sie sicher sind.'
'scan.unrec.lose' = 'Unbekannt - vielleicht nichts, vielleicht eine Herstellerfunktion.'
'scan.nothing' = 'Nichts Aktives mehr zu erledigen.'
'scan.review' = 'Die {0} aktiven Einträge jetzt einzeln durchgehen?'
'scan.keys' = 'D = deaktivieren (empfohlen; bleibt auf dem Gerät, läuft aber nie), R = für Nutzer entfernen (umkehrbar), U = vollständig deinstallieren (selbst installierte Apps), Eingabe = überspringen, Q = stopp.'
'scan.notfactory' = 'Separat installiert - nicht Teil der Werkssoftware.'
'scan.done' = 'Durchsicht beendet.'
'scan.updatenote' = 'Große Firmware-Updates schalten deaktivierte Apps manchmal wieder ein - danach erneut scannen.'
'sec.fakesys' = '{0}: heißt wie eine Android- / Google-Systemkomponente, wurde aber separat installiert - eine typische Malware-Tarnung.'
'sec.access' = '{0} hat Bedienungshilfen-Zugriff: kann alles auf dem Bildschirm lesen und Tasten drücken. In Ordnung für selbst gewählte Launcher / Tastenbelegungs-Apps.'
'sec.notif' = '{0} kann alle Benachrichtigungen lesen.'
'sec.admin' = '{0} ist Geräteadministrator (kann das Gerät sperren und die Deinstallation verhindern).'
'sec.overlay' = '{0} darf über anderen Apps einblenden (übliche Methode für Pop-up-Werbung).'
'sec.installer' = '{0} darf andere Apps installieren.'
'sec.sideload' = '{0} wurde außerhalb eines App-Stores installiert.'
'sec.vo1d' = 'Dateien der TV-Box-Malware Android.Vo1d wurden in der Systempartition gefunden. Deaktivieren von Apps entfernt sie nicht - offizielle Hersteller-Firmware flashen.'
'sec.root' = 'Das Gerät ist gerootet („su“ vorhanden). Nur in Ordnung, wenn Sie das selbst gemacht haben.'
'list.title' = 'Installierte Apps'
'list.reading' = 'Alle installierten Apps werden gelesen (einige Sekunden)...'
'list.legend' = 'ON / OFF / DEL = Status.  SYS = Werks-App, SYS+ = aktualisierte Werks-App, USER = später installiert.  Gelb = Adware/Bloat, rot = verdächtig.'
'list.status' = '{0} von {1} Apps angezeigt ({2}). Beschreibungen bekannt für {3}.'
'list.textfilter' = 'Textfilter: „{0}“'
'list.f.USER' = 'von Ihnen installiert + markiert'
'list.f.ALL' = 'alle Apps'
'list.f.SYS' = 'Werks-Apps'
'list.f.OFF' = 'deaktiviert / entfernt'
'list.find' = 'Text suchen'
'list.export' = 'Als CSV exportieren'
'list.refresh' = 'Aktualisieren'
'list.prompt' = 'App-Nummer für Details/Aktionen oder ein Buchstabe'
'list.findprompt' = 'Suchtext (Eingabe = leeren)'
'list.nodesc' = 'Keine Beschreibung für dieses Paket bekannt.'
'list.essential' = 'Dies ist eine wichtige Systemkomponente. Änderungen können das Gerät unbrauchbar machen.'
'cat.launchers' = 'Startbildschirme (Launcher)'
'cat.vpn' = 'VPN / Proxy'
'cat.browsers' = 'Browser'
'cat.media' = 'Video und Medien'
'cat.tools' = 'Werkzeuge'
'inst.title' = 'Nützliche Apps installieren'
'inst.explain' = 'Dieser PC lädt jede App von ihrer offiziellen Quelle (GitHub des Entwicklers, F-Droid oder offizielle Website) und installiert sie direkt auf dem Gerät. Kein Play Store und kein Google-Konto nötig. So installierte Apps aktualisieren sich nicht über den Play Store - zum Aktualisieren diese Option erneut ausführen.'
'inst.prompt' = 'Nummer(n) zum Installieren (z. B. 2 oder 2,7,9), B = zurück'
'inst.skiptok' = '„{0}“ übersprungen'
'inst.already' = 'Bereits installiert ({0}).'
'inst.update' = 'Neueste Version erneut laden und installieren (Update)?'
'inst.abi' = 'Prozessortyp: {0}'
'inst.fdroid' = 'F-Droid: Version {0}'
'inst.fdroidnone' = 'F-Droid hat keinen Build für diesen Prozessor.'
'inst.ghrelease' = 'GitHub-Release {0}, Datei {1}'
'inst.noapkasset' = 'Das neueste GitHub-Release ({0}) enthält keine APK-Datei.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Download nicht gefunden:'
'inst.downloading' = 'Lade {0}'
'inst.toosmall' = 'Die geladene Datei ist zu klein - keine App.'
'inst.saved' = 'Gespeichert {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Installiere auf dem Gerät...'
'inst.failed' = 'Installation fehlgeschlagen:'
'inst.ok' = 'Installiert: {0}'
'inst.okupdate' = 'Installiert (vorhandene App aktualisiert).'
'inst.updatenote' = 'Zum späteren Aktualisieren diese Option erneut ausführen (Einstellungen bleiben erhalten).'
'inst.opennow' = 'Jetzt auf dem Gerät öffnen?'
'inst.tryplay' = 'Stattdessen die Play-Store-Seite auf dem Gerät öffnen?'
'inst.playopen' = 'Die Play-Store-Seite ist auf dem Gerät geöffnet.'
'inst.e.sig' = 'Eine Kopie aus einer anderen Quelle (z. B. Play Store) ist mit anderer Signatur installiert. Diese zuerst deinstallieren.'
'inst.e.abi' = 'Diese Datei ist für einen anderen Prozessortyp gebaut.'
'inst.e.sdk' = 'Die App benötigt eine neuere Android-Version als das Gerät hat.'
'inst.e.space' = 'Nicht genug freier Speicher. Optimierungen > Cache leeren versuchen oder Apps deinstallieren.'
'inst.e.downgrade' = 'Eine neuere Version ist bereits installiert.'
'inst.e.parse' = 'Die Datei ist keine gültige App, ist beschädigt oder ein Paket, das als .apks / .xapk installiert werden muss.'
'apk.title' = 'App-Datei von diesem PC installieren'
'apk.warn' = 'Nur Dateien von der offiziellen Website oder dem GitHub des Entwicklers installieren. APKs von beliebigen Download-Seiten sind der häufigste Weg für Adware. Unterstützt: .apk (eine oder mehrere Teile zusammen), .apks- und .xapk-Pakete.'
'apk.dialog' = 'App-Datei(en) zur Installation wählen'
'apk.typepath' = 'Keine Datei im Fenster gewählt - Sie können die Datei auch in dieses Fenster einfügen oder ziehen.'
'apk.path' = 'Pfad der Datei (mehrere: "Pfad1" "Pfad2")'
'apk.notfound' = 'Datei nicht gefunden: {0}'
'apk.apkm' = '.apkm-Dateien sind von APKMirror verschlüsselt und nicht direkt installierbar - laden Sie die .apk- oder .apks-Version.'
'apk.confirm' = 'Jetzt installieren?'
'apk.multi' = 'Mehrere .apk-Dateien: werden zusammen als eine geteilte App installiert.'
'apk.bundleparts' = 'Paket geöffnet: installiere {0} passende(n) Teil(e).'
'apk.emptybundle' = 'Keine App-Dateien im Paket gefunden.'
'apk.bundlefail' = 'Paket konnte nicht geöffnet werden:'
'apk.obb' = 'Zusätzliche Spieldaten (OBB) kopiert.'
'home.title' = 'Startbildschirm (Launcher)'
'home.explain' = 'Wählen Sie einen werbefreien Startbildschirm. Das Programm lädt ihn auf diesem PC, installiert ihn, lässt die Home-Taste ihn öffnen und kann - falls der Standard-Startbildschirm die Home-Taste nicht hergibt - den Standard deaktivieren (spart Speicher, mit automatischer Sicherheitsprüfung).'
'home.current' = 'Aktueller Startbildschirm: {0}'
'home.currentmark' = 'aktueller Start'
'home.nohome' = 'Notfall-Ersatz - kein echter Startbildschirm!'
'home.otherinstalled' = 'Eine andere Startbildschirm-App auf diesem Fernseher.'
'home.stockdisabled' = 'Deaktivierte Standard-Startbildschirme: {0}'
'home.menu.disablestock' = 'Standard-Startbildschirm jetzt deaktivieren (aktueller Launcher bleibt)'
'home.menu.restore' = 'Standard-Startbildschirm wieder einschalten'
'home.needother' = 'Richten Sie zuerst einen anderen Launcher ein (aus der Liste wählen).'
'home.installing' = 'Installiere {0}...'
'home.notinstalled' = 'Der Launcher konnte nicht installiert werden.'
'home.openonce' = 'Einmal öffnen, damit die Ersteinrichtung abgeschlossen wird (Abfragen am Fernseher bestätigen)...'
'home.setting' = 'Als Standard-Startbildschirm festlegen...'
'home.isdefault' = '{0} ist jetzt die Standard-Start-App.'
'home.rejected' = 'Das System hat keine andere Standard-Start-App akzeptiert (normal bei Google TV).'
'home.testing' = 'Test: Home-Taste am Fernseher wird gedrückt...'
'home.works' = 'Die Home-Taste öffnet den neuen Startbildschirm.'
'home.stillopens' = 'Die Home-Taste öffnet noch: {0}'
'home.offerstock' = 'Der Standard-Startbildschirm ist noch installiert und läuft im Hintergrund. Deaktivieren spart Speicher und verhindert das Laden seiner Werbung / Empfehlungen.'
'home.disablestock.q' = 'Den Standard-Startbildschirm auch deaktivieren?'
'home.options' = 'Der Standard-Startbildschirm behält die Home-Taste. Wählen Sie die Lösung:'
'home.opt.disable' = 'Standard-Startbildschirm deaktivieren (am zuverlässigsten, spart Speicher; automatische Prüfung)'
'home.opt.override' = 'Standard behalten und den neuen Launcher die Home-Taste abfangen lassen (Bedienungshilfen-Dienst)'
'home.opt.leave' = 'So lassen'
'home.override.on' = 'Home-Tasten-Dienst eingeschaltet.'
'home.override.projectivy' = 'In Projectivy: Einstellungen > Allgemein > „Override current launcher“ muss AN sein.'
'home.override.tvlauncher' = 'In den Einstellungen von TV Launcher „Home key override“ einschalten.'
'home.override.manual' = 'Öffnen Sie die Einstellungen des Launchers, aktivieren Sie das Abfangen der Home-Taste und drücken Sie dann Home.'
'home.override.none' = '{0} hat keinen Home-Tasten-Dienst - nutzen Sie Option 1.'
'home.notahome' = '{0} ist keine Startbildschirm-App.'
'home.nostock' = 'Kein Standard-Startbildschirm aktiv.'
'home.disablestock.title' = 'Standard-Startbildschirm deaktivieren'
'home.stocklist' = 'Wird deaktiviert: {0}'
'home.disablestock.warn' = 'Sie verlieren Empfehlungen, Werbung und Hersteller-Verknüpfungen des Standard-Startbildschirms (bei Google TV auch Profilauswahl und Tab „Für mich“). Apps, Play Store, Eingänge und Sprachsuche funktionieren weiter. Die Einstellungen müssen dann über den neuen Launcher geöffnet werden.'
'home.settingsvisible' = 'Die Fernseher-Einstellungen stehen in der App-Liste, der neue Launcher kann sie öffnen.'
'home.settingshidden' = 'Die Fernseher-Einstellungen stehen NICHT in der App-Liste. Nutzen Sie einen Launcher mit eigener Einstellungen-Schaltfläche (Projectivy hat eine) oder Hauptmenü E > Einstellungen öffnen.'
'home.emergencynote' = 'Falls etwas schiefgeht: Hauptmenü [E] NOTFALL schaltet den Standard-Startbildschirm wieder ein.'
'home.disablestock.confirm' = 'Jetzt deaktivieren?'
'home.stockoff' = 'Standard-Startbildschirm deaktiviert ({0} App(s)). Der neue Launcher ist Ihr Startbildschirm.'
'home.safety' = 'Sicherheitsprüfung fehlgeschlagen: der neue Launcher hat nicht übernommen. Standard-Startbildschirm wird wieder eingeschaltet...'
'home.restoredstock' = 'Standard-Startbildschirm wiederhergestellt.'
'emerg.title' = 'NOTFALL - kein Startbildschirm / keine Einstellungen'
'emerg.explain' = 'Verwenden, wenn der Fernseher schwarz bleibt oder „keine Start-App“ zeigt, oder die Einstellungen nicht erreichbar sind (z. B. nach manuellem Deaktivieren des Standard-Launchers).'
'emerg.noconn' = 'Nicht verbunden. Suchen Sie die IP des Fernsehers in der Geräteliste Ihres Routers und nutzen Sie „IP-Adresse eingeben“. Bei „Kabellosem Debugging“ die Netzwerksuche nutzen (findet den zufälligen Port). Ohne Verbindung: Einstellungen-/Zahnrad-Taste der Fernbedienung, das Panel der Quelle-Taste oder „Einstellungen öffnen“ zum Assistant sagen, dann Einstellungen > Apps > Alle Apps > System-Apps anzeigen > Ihre Start-App > Aktivieren.'
'emerg.opt.home' = 'Standard-Startbildschirm(e) wieder einschalten und Home-Taste reparieren'
'emerg.opt.settings' = 'Einstellungen jetzt auf dem Bildschirm öffnen'
'emerg.opt.undoall' = 'Änderungen dieses Programms rückgängig machen'
'emerg.enabled' = 'Wieder eingeschaltet: {0}'
'emerg.result' = '{0} Standard-App(s) wieder eingeschaltet. Bildschirm zeigt jetzt: {1}'
'emerg.settingsopen' = 'Die Einstellungen sollten jetzt auf dem Fernseher geöffnet sein.'
'tw.title' = 'Optimierungen'
'tw.dns' = 'Werbung für das ganze Gerät per Privatem DNS blockieren'
'tw.cec' = 'HDMI-CEC: verhindern, dass andere Geräte den Fernseher einschalten'
'tw.anim' = 'Animationsgeschwindigkeit (schnellere Menüs)'
'tw.cache' = 'Cache aller Apps leeren (gibt Speicher frei, sicher)'
'tw.privacy' = 'Checkliste Datenschutzeinstellungen'
'tw.anim.off' = 'aus'
'tw.anim.normal' = 'normal'
'tw.anim.done' = '{0} von 3 Animationseinstellungen geändert.'
'tw.cache.done' = 'App-Caches geleert.'
'dns.old' = 'Privates DNS benötigt Android 9 oder neuer.'
'dns.current' = 'Aktuell: Modus={0}, Server={1}'
'dns.explain' = 'Privates DNS lässt das ganze Gerät Webadressen über einen Filterserver auflösen, der Werbe- und Tracking-Domains blockiert - in jeder App. Werbung, die von denselben Servern wie das Video kommt (YouTube), wird nicht blockiert. Wenn etwas nicht mehr funktioniert, „aus“ wählen.'
'dns.adguard' = 'blockiert Werbung und Tracker'
'dns.mullvad' = 'blockiert Werbung und Tracker'
'dns.custom' = 'Eigener DNS-over-TLS-Hostname'
'dns.off' = 'Aus (normales DNS)'
'dns.hostprompt' = 'Hostname (z. B. dns.example.com)'
'dns.badhost' = 'Das ist kein gültiger Hostname.'
'dns.ok' = 'Privates DNS auf {0} gesetzt.'
'dns.fail' = 'Das Gerät hat die Einstellung nicht übernommen.'
'dns.offok' = 'Privates DNS ausgeschaltet.'
'cec.state' = 'CEC an: {0}  Einschalten per HDMI-Befehl: {1}  (globale Einstellungen: {2} / {3})'
'cec.explain' = 'Konsolen, Soundbars, Receiver und manche PCs senden HDMI-CEC-Befehle, die den Fernseher einschalten. Hersteller haben dafür evtl. ein eigenes Menü (T-Link, Bravia Sync, Anynet+...) - das auch prüfen.'
'cec.nowake' = 'CEC behalten, aber Geräte den Fernseher nicht mehr einschalten lassen'
'cec.off' = 'HDMI-CEC ganz ausschalten'
'cec.on' = 'HDMI-CEC wieder ganz einschalten'
'cec.done' = 'Erledigt.'
'cec.fail' = 'Dieser Fernseher erlaubt die Änderung nicht vom PC aus - das eigene Menü verwenden.'
'priv.1' = '1. Einstellungen > Datenschutz > Werbung: Werbe-ID löschen oder zurücksetzen und personalisierte Werbung ablehnen.'
'priv.2' = '2. Einstellungen > Datenschutz > Nutzung und Diagnose: ausschalten.'
'priv.3' = '3. Einstellungen > Datenschutz > Standort: ausschalten, wenn nicht benötigt.'
'priv.4' = '4. Datenschutzmenüs des Herstellers (oft unter Einstellungen > Datenschutz, System oder „Nutzungsvereinbarung“): Zustimmung zu „Sehinformationen“, ACR / Inhaltserkennung und „Nutzererfahrungs“-Programmen widerrufen.'
'priv.5' = '5. Google TV: Einstellungen > Konten > Ihr Konto > „Nur-Apps-Modus“ entfernt alle Empfehlungszeilen.'
'priv.6' = '6. Einstellungen > Apps > Sicherheit > Unbekannte Quellen: keiner App erlauben, andere Apps zu installieren, außer nötig.'
'undo.title' = 'Änderungen rückgängig machen'
'undo.none' = 'Für dieses Gerät gibt es nichts rückgängig zu machen.'
'undo.all' = 'Alles rückgängig'
'undo.one' = 'Einzeln'
'undo.pick' = 'Nummern wählen'
'undo.pickprompt' = 'Nummern zum Rückgängigmachen (z. B. 1,3)'
'undo.ask' = '{0} {1} rückgängig machen?'
'undo.done' = 'Rückgängig: {0} {1}'
'undo.fail' = 'Nicht rückgängig zu machen: {0} {1}'
'undo.noapk' = 'Keine APK-Sicherung von {0} - aus der Quelle neu installieren (Menü Apps installieren oder Play Store).'
'undo.restartnote' = 'Manche Änderungen wirken erst nach einem Neustart vollständig.'
'restore.title' = 'App-Zustände aus einer Sicherung wiederherstellen'
'restore.none' = 'Keine Sicherungen gefunden.'
'restore.pick' = 'Nummer der Sicherung (Eingabe = abbrechen)'
'restore.nothing' = 'Alle Apps, die bei der Sicherung an waren, sind noch an.'
'restore.count' = '{0} App(s) waren bei der Sicherung an, sind jetzt aber aus:'
'restore.confirm' = 'Alle wieder einschalten?'
'con.title' = 'ADB-Befehlskonsole'
'con.warn' = 'WARNUNG: Hier eingegebene Befehle gehen ohne Sicherheitsnetz direkt an das Gerät. Manche (uninstall, clear, settings put, rm, wipe...) sind nicht umkehrbar oder machen das Gerät unbrauchbar und werden NICHT für Rückgängig aufgezeichnet. Nur Befehle ausführen, die Sie verstehen.'
'con.help' = 'Geben Sie einen adb-Befehl ein (z. B. „shell pm list packages“, „reboot“) oder direkt einen Shell-Befehl des Geräts (z. B. „pm list packages -d“, „dumpsys battery“). „adb“ und das Gerät werden ergänzt. Esc stoppt einen laufenden Befehl (z. B. logcat). exit zum Verlassen.'
'con.accept' = 'Verstanden - Konsole öffnen?'
'con.nointeractive' = 'Eine interaktive Shell wird hier nicht unterstützt - Befehle direkt eingeben.'
'con.nos' = 'Das Gerät wird automatisch gewählt - „-s“ weglassen.'
'con.danger' = 'Dieser Befehl kann Dinge auf dem Gerät ändern oder löschen und ist evtl. nicht umkehrbar.'
'con.runanyway' = 'Trotzdem ausführen?'
'con.stopped' = 'Gestoppt.'
'main.files' = 'Dateien von diesem PC in den Download-Ordner des Fernsehers senden'
'files.title' = 'Dateien an den Fernseher senden'
'files.explain' = 'Kopiert Dateien oder ganze Ordner von diesem PC in den Download-Ordner des Geräts (/sdcard/Download). Videos, Musik, Bilder, APKs, Dokumente - jeder Dateityp. Öffnen mit einem Dateimanager (z. B. Material Files) oder einem Player wie VLC oder Kodi.'
'files.pickfiles' = 'Dateien wählen'
'files.pickfolder' = 'Ganzen Ordner wählen'
'files.show' = 'Inhalt des Download-Ordners des Fernsehers anzeigen'
'files.dialog' = 'Datei(en) zum Senden wählen'
'files.folderdialog' = 'Ordner zum Senden wählen'
'files.space' = 'Freier Speicher auf dem Fernseher: {0} GB. Zu senden: {1} MB.'
'files.nospace' = 'Vermutlich nicht genug freier Speicher auf dem Fernseher.'
'files.esc' = 'Große Dateien können dauern. Esc bricht die aktuelle Datei ab.'
'files.sending' = 'Sende {0} ...'
'files.ok' = 'Gesendet: {0}'
'files.fail' = 'Senden fehlgeschlagen: {0}'
'files.done' = '{0} Element(e) liegen jetzt in {1} auf dem Fernseher.'
'files.where' = 'Auf dem Fernseher: einen Dateimanager (Material Files unter „Nützliche Apps installieren“) oder VLC / Kodi öffnen und zu Download gehen.'
'files.listing' = 'Inhalt von {0} auf dem Fernseher:'
'cat.games' = 'Spiele und Spiele-Streaming'
'inst.matvt.setup' = 'MATVT wird eingerichtet: zuerst „Über anderen Apps einblenden“ erlauben, dann den Dienst einschalten...'
'inst.matvt.ok' = 'MATVT ist bereit. Die Info-Taste der Fernbedienung (oder die eingestellte Taste) blendet den Zeiger ein und aus. Reagiert die Fernbedienung nicht mehr: ATools > Rückgängig, oder eine USB-Maus anschließen und MATVT unter Einstellungen > Bedienungshilfen ausschalten.'
'inst.matvt.fail' = 'MATVT konnte nicht automatisch eingerichtet werden. Am Fernseher: zuerst Einstellungen > Apps > Spezieller App-Zugriff > Über anderen Apps einblenden > MATVT: erlauben; erst dann Einstellungen > Bedienungshilfen > MATVT: an.'
'dev.title' = 'Mit welcher Art Gerät möchten Sie arbeiten?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV-Boxen...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind und andere Fernseher mit Alice)'
'dev.salute' = 'Salute TV - Sber  (StarOS-Fernseher, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, Fire-TV-Edition-Fernseher)'
'dev.phone' = 'Android-Smartphone oder -Tablet  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Anderes TV-System (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - was man tun kann'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android-Handy / -Tablet'
'dev.detected' = 'Das verbundene Gerät sieht aus wie: {0}.'
'dev.switch' = 'Gerätetyp darauf umstellen (empfohlen)?'
'main.devtype' = 'Gerätetyp: {0}'
'main.changedev' = 'Gerätetyp ändern'
'other.title' = 'Andere TV-Systeme'
'other.why' = 'Samsung Tizen, LG webOS, Roku und Hisense VIDAA lassen ihre Apps nicht vom Computer aus verwalten (kein ADB). Ihre Entwicklerwerkzeuge brauchen ein Herstellerkonto und können System-Apps weder entfernen noch deaktivieren - ATools kann sie daher nicht entrümpeln. Sie können aber Tracking und Werbung in den Menüs ausschalten (Namen je nach Modell und Jahr):'
'other.tizen' = 'Samsung (Tizen): Einstellungen > Support (oder Allgemein & Datenschutz) > Nutzungsbedingungen & Datenschutz: Dienste für Sehinformationen, interessenbasierte Werbung und Spracherkennungsdienste ausschalten.'
'other.webos' = 'LG (webOS): Einstellungen > Alle Einstellungen > Allgemein > System > Zusätzliche Einstellungen: Live Plus und Home-Werbung ausschalten. Unter Benutzervereinbarungen Sehinformationen, Sprachinformationen und interessenbasierte Werbung widerrufen.'
'other.roku' = 'Roku: Einstellungen > Datenschutz > Smart-TV-Erlebnis: „Informationen von TV-Eingängen verwenden“ ausschalten. Einstellungen > Datenschutz > Werbung: „Anzeigen-Tracking einschränken“ einschalten.'
'other.vidaa' = 'Hisense (VIDAA): Einstellungen > System / Support > Datenschutz: Sehinformationen (Smart Content / ACR) und Werbepersonalisierung ausschalten.'
'other.router' = 'Bester Werbeblocker für diese Fernseher: im Router einen werbeblockierenden DNS wie AdGuard DNS (94.140.14.14 und 94.140.15.15) eintragen oder Pi-hole / AdGuard Home betreiben. Das blockiert Werbung und Tracking auf allen Geräten im Haus.'
'other.android' = 'Läuft Ihr Fernseher tatsächlich mit Android TV / Google TV, YaOS, Salute TV oder Fire OS, wählen Sie diesen Typ - dann funktioniert alles in ATools.'
'help.phone.1' = 'Einstellungen > Über das Telefon: 7-mal auf „Build-Nummer“ tippen, bis Sie Entwickler sind (Xiaomi: „MIUI-Version“ / „OS-Version“; Samsung: Telefoninfo > Softwareinformationen > Buildnummer).'
'help.phone.2' = 'Einstellungen > System > Entwickleroptionen (Xiaomi: Weitere Einstellungen > Entwickleroptionen): „USB-Debugging“ einschalten. Xiaomi braucht zum Installieren von Apps zusätzlich „USB-Debugging (Sicherheitseinstellungen)“ und „Über USB installieren“ (benötigen Mi-Konto und SIM-Karte).'
'help.phone.3' = 'Das Handy per USB-Kabel verbinden (bei Nachfrage „Dateiübertragung“ wählen) und Option [4] USB nutzen. Oder „Kabelloses Debugging“ (Android 11+) mit Option [3] - Handy und PC im selben WLAN.'
'help.phone.4' = '„USB-Debugging zulassen?“ am Handy bestätigen und „Von diesem Computer immer zulassen“ ankreuzen.'
'help.phone.5' = 'Erkennt Windows das Handy nicht: anderes Kabel / anderen USB-Anschluss probieren; Samsung braucht evtl. den Samsung-USB-Treiber, andere Marken den Google-USB-Treiber.'
'help.yaos.1' = 'Einstellungen > Gerät > Info (Namen variieren): 7-mal OK auf die Build-Nummer drücken, um die Entwickleroptionen freizuschalten, dann „USB-Debugging“ / „ADB“ einschalten.'
'help.yaos.2' = 'Bei Firmware ab 2025 fehlt der Schalter oft. Viele YaOS-Fernseher (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) nutzen CVTE-Platinen mit Engineering-Menü: mit einer IR-Fernbedienung mit Menu-Taste Menu ca. 1 s halten, loslassen, Links Hoch Links Hoch, dann Zurück drücken (andere Codes: Menu 1 1 4 7 oder Quelle 2 5 8 0). Dann DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'GEFAHR: im Engineering-Menü nichts anderes anfassen - Panel Type, LVDS, Shipping / Board Init und Aging mode können das Bild dauerhaft beschädigen.'
'help.yaos.4' = 'Nach dem Einschalten von ADB den Fernseher ca. 10 Sekunden vom Strom trennen. Im Abo / auf Raten gekaufte Fernseher sperren die App-Installation bis zur Abzahlung.'
'help.yaos.5' = 'IP des Fernsehers in den Netzwerkeinstellungen oder im Router suchen, dann mit [1] oder [2] verbinden. Hinweis: YaOS speichert deaktivierte Apps verzögert - den Neustart von ATools nutzen (wartet), nicht den Stecker ziehen.'
'help.salute.1' = 'StarOS 1.71+: Geräte-ID unter Einstellungen > Info kopieren, auf developers.sber.ru/studio mit derselben Sber ID anmelden, Gerät unter „Meine Geräte“ hinzufügen, dort ADB einschalten und den Fernseher neu starten.'
'help.salute.2' = 'SberBox / StarOS auf Android 13: 7-mal auf die Build-Nummer tippen, dann WLAN-Debugging einschalten. Port 5555 schließt nach jedem Neustart - jedes Mal neu einschalten.'
'help.salute.3' = 'Der Salute-TV-Startbildschirm darf nie deaktiviert werden (endlose Recovery-Schleife). ATools ersetzt ihn nur über den Home-Tasten-Dienst eines Launchers.'
'help.fire.1' = 'Einstellungen > Mein Fire TV > Info: 7-mal OK auf den Gerätenamen drücken, bis Sie Entwickler sind.'
'help.fire.2' = 'Einstellungen > Mein Fire TV > Entwickleroptionen: „ADB-Debugging“ einschalten.'
'help.fire.3' = 'IP-Adresse: Einstellungen > Mein Fire TV > Info > Netzwerk. Fire OS erlaubt kein Deaktivieren des Amazon-Startbildschirms; ATools nutzt stattdessen den Home-Tasten-Dienst eines Launchers.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Einstellungen > Passwörter & Sicherheit > Autorisierung & Widerruf: „msa“ widerrufen. Einstellungen > Passwörter & Sicherheit > Datenschutz > Werbedienste: personalisierte Werbung aus. In Dateimanager, Sicherheit, Musik, Video, Designs, Downloads und Bereinigen jeweils die Einstellungen öffnen und „Empfehlungen erhalten“ ausschalten.'
'privp.samsung' = 'Samsung: Einstellungen > Datenschutz > Anpassungsservice: aus. Einstellungen > Datenschutz > Weitere Datenschutzeinstellungen > Werbung: Werbe-ID löschen. Startbildschirm lange drücken > nach rechts wischen: Samsung Free ausschalten. Marketing-Benachrichtigungen in Galaxy Store und Samsung-Apps abschalten.'
'privp.oppo' = 'OPPO / Realme / OnePlus: „Empfehlungen erhalten“ / „Inhaltsempfehlungen“ in den Einstellungen von Dateimanager, Musik, Video, Design-Store, App Market und Browser ausschalten; Einstellungen > Datenschutz > Werbung: aus.'
'privp.vivo' = 'Vivo: Empfehlungen in i Manager, V-Appstore und Browser-Einstellungen ausschalten; Einstellungen > Sicherheit & Datenschutz > Werbung: aus.'
'privp.transsion' = 'Tecno / Infinix / itel: Benachrichtigungen und Empfehlungen in Phone Master, Palm Store und Phoenix abschalten. Transsion-Systemtelemetrie geht an *.shalltry.com und *.transsion-os.com - diese Domains mit RethinkDNS (eigene Sperrliste) blockieren.'
'privp.general' = 'Alle Handys: Einstellungen > Google > Werbung: Werbe-ID löschen. Werbeblockendes Privates DNS einschalten (Optimierungen > 1) - entfernt die meiste Werbung in nicht deinstallierbaren System-Apps. Muss eine App bleiben, zeigt aber Werbung, sperren Sie ihr Internet mit der Firewall von RethinkDNS (Nützliche Apps installieren).'
'uad.loading' = 'Aktualisiere die Community-Entrümpelungsliste (Universal Android Debloater, ca. 3 MB)...'
'uad.failed' = 'Community-Liste nicht verfügbar - fahre mit den eigenen Listen von ATools fort.'
'uad.count' = 'Community-Liste: {0} bekannte Pakete.'
'scan.uadcat' = 'Community-Liste'
'scan.uadsum' = 'Community-Liste: weitere {0} installierte Apps sind als „Entfernen empfohlen“ markiert, {1} als „fortgeschritten“.'
'scan.uadreview' = 'Die {0} „empfohlenen“ Apps der Community-Liste jetzt durchgehen?'
'scan.uadadv' = 'Auch die {0} „fortgeschrittenen“ durchgehen (meist sicher, können aber genutzte Funktionen entfernen)?'
'lbl.repl' = 'Ersatz (unter Nützliche Apps installieren):'
'list.factory' = 'Service-/Werksmenü - niemals öffnen (kann Werkseinstellungen ändern oder Eingänge stören).'
'home.notallowed' = 'Auf diesem System darf der Standard-Startbildschirm nicht deaktiviert werden (Recovery-/Boot-Schleife möglich). Der neue Launcher übernimmt die Home-Taste über seinen Bedienungshilfen-Dienst.'
'home.wifiowner' = 'Die gespeicherten WLAN-Netze gehören zu {0} - Deaktivieren würde sie löschen. Abgebrochen.'
'reboot.sync' = 'Warte 15 Sekunden, damit Android die Änderungen vor dem Neustart speichert...'
'dns.tvnote' = 'Auf manchen Fernsehern (besonders YaOS / Salute TV und einigen Streaming-Apps) stört Privates DNS Dienste - wenn etwas nicht mehr geht, „Aus“ wählen.'
'cat.adblock' = 'Werbeblocker'
'cat.replace' = 'Werbefreier Ersatz für System-Apps'
'restore.thisdev' = 'dieses Gerät'
'restore.showall' = 'Sicherungen aller Geräte anzeigen'
'restore.nonefordev' = 'Noch keine Sicherungen dieses Geräts - Sicherungen aller Geräte werden gezeigt (nur auf diesem Gerät vorhandene Apps werden wieder eingeschaltet).'
'main.mic' = 'Mikrofon: welche Apps zuhören können, ein- / ausschalten'
'mic.title' = 'Mikrofon'
'mic.explain' = 'Jede App unten hat bei Android Zugriff auf das Mikrofon angefordert. ON = sie kann aufnehmen, wenn sie läuft; OFF zeigt, warum nicht. Änderungen werden protokolliert und sind umkehrbar (Hauptmenü 9).'
'mic.tvnote' = 'Bei den meisten Fernsehern steckt das Mikrofon in der Fernbedienung: die Sprachtaste schickt den Ton an die Sprachassistenten-App (unten markiert). Wird sie blockiert, ist die Sprachsuche aus.'
'mic.reading' = 'Mikrofonzugriff wird geprüft...'
'mic.sys.on' = 'System-Mikrofonschalter: ON'
'mic.sys.off' = 'System-Mikrofonschalter: OFF - keine App kann aufnehmen'
'mic.sys.turnoff' = 'System-Mikrofonschalter ausschalten (blockiert alle Apps auf einmal)'
'mic.sys.turnon' = 'System-Mikrofonschalter einschalten'
'mic.summary' = '{0} App(s) können das Mikrofon nutzen, {1} nicht.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (App deaktiviert)'
'mic.off.revoked' = 'OFF (Berechtigung entzogen)'
'mic.off.blocked' = 'OFF (blockiert)'
'mic.main' = 'Sprachassistent'
'mic.lastused' = 'zuletzt genutzt vor {0}'
'mic.inuse' = 'NUTZT GERADE DAS MIKROFON'
'mic.none' = 'Keine installierte App fordert das Mikrofon an.'
'mic.prompt' = 'App-Nummer für Details oder ein Buchstabe'
'mic.allon' = 'Mikrofon für alle blockierten Apps wieder erlauben (schaltet deaktivierte Sprachassistenten wieder ein)'
'mic.alloff' = 'Mikrofon für alle Apps außer wichtigen (Anrufe, Bluetooth) blockieren'
'mic.allow' = 'Mikrofon erlauben'
'mic.block' = 'Mikrofon blockieren (die App läuft weiter, kann nur nicht aufnehmen)'
'mic.allowed' = 'Mikrofon erlaubt: {0}'
'mic.blocked' = 'Mikrofon blockiert: {0}'
'mic.failed' = 'Das Gerät hat die Änderung für {0} nicht übernommen.'
'mic.essential' = 'Für Anrufe / Bluetooth-Headsets nötig - unverändert gelassen.'
'mic.perm' = 'Berechtigung: {0}'
'mic.op' = 'Sperre (app-ops): {0}'
'mic.granted' = 'erteilt'
'mic.notgranted' = 'nicht erteilt'
'mic.sys.failed' = 'Das Gerät hat die Änderung nicht übernommen (dieses Modell hat evtl. keinen System-Mikrofonschalter).'
'mic.done' = 'Fertig: {0} App(s) geändert.'
'inst.tvbro.tip' = 'TV Bro: Werbeblocker ist standardmäßig an (Einstellungen > Werbeblocker: Filterlisten, an / aus). Aktualisiert sich selbst von seiner GitHub-Seite - kein Play Store nötig.'
'main.wake' = 'Warum hat sich der Fernseher von selbst eingeschaltet? (Einschalt-Prüfung)'
'main.remote' = 'Fernbedienung und Tippen mit der PC-Tastatur'
'main.net' = 'Internetnutzung: welche Apps Daten senden und empfangen'
'main.bg' = 'Hintergrundaktivität: Apps nicht laufen lassen, wenn sie nicht genutzt werden'
'main.perms' = 'Berechtigungen: Kamera, Standort, Kontakte, Dateien, Overlays...'
'wake.title' = 'Einschalt-Prüfung: warum hat sich der Fernseher eingeschaltet?'
'wake.reading' = 'Strom-, HDMI-CEC- und Ereignisprotokolle des Fernsehers werden gelesen...'
'wake.uptime' = 'Läuft seit {0} (letzter Start). Startgrund: {1}'
'wake.recentboot' = 'Der Fernseher wurde vor {0} neu gestartet - ein Neustart (z. B. ein nächtliches Update) sieht aus wie Einschalten von selbst.'
'wake.power' = 'Android-Stromdienst:'
'wake.reason.hdmi' = 'Das letzte Einschalten kam über HDMI-CEC: ein angeschlossenes Gerät hat den Fernseher eingeschaltet.'
'wake.reason.button' = 'Das letzte Einschalten kam über eine Taste (Fernbedienung oder Fernseher).'
'wake.reason.app' = 'Das letzte Einschalten hat eine App oder ein Systemdienst angefordert (Streaming, Google Home, Timer...).'
'wake.cec' = 'HDMI-CEC-Befehle „Einschalten“ von angeschlossenen Geräten:'
'wake.cec.none' = 'Keine HDMI-CEC-Befehle „Einschalten“ im aktuellen Protokoll des Fernsehers.'
'wake.cec.from' = '{0} Einschaltbefehl(e) von: {1}'
'wake.dev.play' = 'einem Abspielgerät (PC, Konsole, Streaming-Box)'
'wake.dev.rec' = 'einem Rekorder'
'wake.dev.tuner' = 'einem Receiver / Tuner'
'wake.dev.audio' = 'einer Soundbar / einem AV-Receiver'
'wake.dev.other' = 'einem anderen HDMI-Gerät'
'wake.screen' = 'Letzte Bildschirm-Ein / Aus-Ereignisse:'
'wake.screen.none' = 'Das Ereignisprotokoll enthält keine Bildschirm-Ein / Aus-Einträge (es hält nur die letzten Stunden).'
'wake.alarms' = 'Apps, die den Prozessor des Fernsehers am häufigsten wecken (seit dem Start):'
'wake.tips' = 'Weitere häufige Ursachen: Streamen oder „Auf dem Fernseher ansehen“ von einem Handy im Haushalt (Chromecast built-in kann den Fernseher einschalten), Google-Home-Routinen, der Einschalt-Timer des Fernsehers, Netzwerk-Standby („über WLAN / LAN einschalten“ in den Energieeinstellungen) und nachts installierte Updates.'
'wake.opt.cec' = 'HDMI-CEC-Einstellungen (Geräte dürfen den Fernseher nicht einschalten)'
'wake.opt.bg' = 'Hintergrundaktivität von Apps einschränken'
'remote.title' = 'Fernbedienung'
'remote.help' = 'Pfeile = bewegen, Eingabe = OK, Esc / Rücktaste = Zurück, Pos1 oder H = Home, + / - = Lautstärke, M = Stumm, Leertaste oder P = Wiedergabe / Pause, I = Info, S = Einstellungen, T = Text tippen, Entf = Zeichen löschen, Q = beenden.'
'remote.typeprompt' = 'Text, der auf dem Fernseher getippt wird (Eingabe = senden, leer = abbrechen)'
'remote.ascii' = 'Die Texteingabe des Fernsehers akzeptiert nur lateinische Buchstaben, Ziffern und Symbole - andere Zeichen wurden übersprungen.'
'remote.sent' = '{0} Zeichen getippt.'
'net.title' = 'Internetnutzung pro App'
'net.reading' = 'Netzwerkstatistik wird gelesen...'
'net.none' = 'Dieses Gerät liefert keine Netzwerkstatistik pro App.'
'net.since' = 'Daten seit {0}. Download (v) / Upload (^) pro App, alle Netze:'
'net.explain' = 'Streaming-Apps laden viel herunter - das ist normal. Uploads von Apps, die Sie nie benutzen, oder von markierten (gelben) Apps bedeuten meist Telemetrie oder Werbung.'
'net.total' = 'Gesamt: {0} empfangen, {1} gesendet.'
'net.prompt' = 'App-Nummer für Aktionen oder ein Buchstabe'
'net.uid' = 'Systembenutzer {0}'
'bg.title' = 'Hintergrundaktivität'
'bg.explain' = 'Eingeschränkte Apps können im Hintergrund keine Dienste oder Aufgaben ausführen und nicht von selbst starten; geöffnet funktionieren sie normal. Nützlich für Werks-Apps, die sich nicht deaktivieren lassen. Protokolliert - rückgängig über Hauptmenü 9.'
'bg.reading' = 'Hintergrundeinstellungen werden gelesen...'
'bg.restricted' = 'EINGESCHRÄNKT'
'bg.normal' = 'normal'
'bg.none' = 'Keine vorgeschlagenen Apps - mit S eine beliebige App suchen.'
'bg.restrictall' = 'Alle vorgeschlagenen Apps einschränken'
'bg.unrestrictall' = 'Alle Hintergrund-Einschränkungen aufheben'
'bg.search' = 'Beliebige installierte App suchen'
'bg.searchprompt' = 'Teil des Paketnamens'
'bg.nomatch' = 'Keine passende installierte App.'
'bg.done.on' = 'Hintergrund eingeschränkt: {0}'
'bg.done.off' = 'Hintergrund erlaubt: {0}'
'bg.failed' = 'Das Gerät hat die Änderung für {0} nicht übernommen.'
'bg.skip' = '{0}: übersprungen (Startbildschirm, Tastatur, Sprachassistent, von ATools installiert oder wichtig).'
'bg.count' = '{0} App(s) geändert.'
'perm.title' = 'Berechtigungen'
'perm.explain' = 'Welche Apps sensible Funktionen nutzen dürfen. Wählen Sie eine Gruppe, um ihre Apps zu sehen. Blockieren entzieht die Berechtigung und sperrt sie zusätzlich in app-ops, damit die App sie nicht einfach zurückbekommt. Protokolliert - rückgängig über Hauptmenü 9.'
'perm.reading' = 'Berechtigungen werden gelesen...'
'perm.g.camera' = 'Kamera'
'perm.g.location' = 'Standort'
'perm.g.contacts' = 'Kontakte'
'perm.g.files' = 'Fotos, Videos und Dateien'
'perm.g.overlay' = 'Über anderen Apps einblenden'
'perm.g.install' = 'Andere Apps installieren'
'perm.g.sms' = 'SMS'
'perm.g.calls' = 'Anrufliste'
'perm.g.phone' = 'Telefonidentität (IMEI, Nummer)'
'perm.g.mic' = 'Mikrofon (öffnet den Mikrofon-Bildschirm)'
'perm.count' = '{0} mit Zugriff, {1} ohne'
'perm.access' = 'ZUGRIFF'
'perm.blocked' = 'kein Zugriff'
'perm.none' = 'Keine installierte App fordert das an.'
'perm.allow' = 'Erlauben'
'perm.block' = 'Blockieren'
'perm.allowed' = 'Erlaubt: {0}'
'perm.blockdone' = 'Blockiert: {0}'
'perm.blockall' = 'Für alle Apps der Liste außer wichtigen blockieren'
'mic.rec' = 'Spracherkennung: welche App Sprache in Text umwandelt'
'mic.rec.title' = 'Spracherkennung'
'mic.rec.explain' = 'Apps wie SmartTube schicken Ihre Stimme an diese App, um Text daraus zu machen. Googles Erkennung braucht evtl. Google TV Home; eine Offline-Erkennung wie FUTO Voice Input funktioniert ohne. Protokolliert - rückgängig über Hauptmenü 9.'
'mic.rec.current' = 'Aktuelle Spracherkennung: {0}'
'mic.rec.none' = 'Auf diesem Gerät wurde keine Spracherkennung gefunden.'
'mic.rec.done' = 'Spracherkennung auf {0} gesetzt.'
'inst.futo.tip' = 'FUTO Voice Input: einmal auf dem Gerät öffnen, um die Einrichtung abzuschließen und das Sprachmodell zu laden. Danach unter Mikrofon > V (Spracherkennung) auswählen. Fragt Android, welche App für Spracheingabe genutzt werden soll, FUTO Voice Input wählen. Hört sie nichts, gibt der Fernseher das Mikrofon der Fernbedienung nicht an sie weiter - dort wieder Google wählen.'
'main.open' = 'App auf dem Fernseher öffnen'
'open.title' = 'App öffnen'
'open.prompt' = 'App-Nummer zum Öffnen oder Text zum Filtern der Liste (Eingabe = zurück)'
'open.filter' = 'Filter: „{0}“ ({1} Apps)'
'open.none' = 'Keine passende App.'
'con.exit' = 'Zurück zum Hauptmenü: exit eingeben, auf leerer Zeile Esc drücken oder Strg+C. Pfeil hoch / runter = frühere Befehle.'
}


$Script:Strings['fr'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[O/n]'
'yn.no' = '[o/N]'
'yn.invalid' = 'Répondez o (oui) ou n (non).'
'key.invalid' = 'Choisissez parmi :'
'pause' = 'Appuyez sur Entrée pour continuer'
'choice' = 'Votre choix'
'back' = 'Retour'
'cancelled' = 'Annulé.'
'invalid.number' = 'Numéro non valide.'
'continue.anyway' = 'Continuer quand même ?'
'installed' = 'installée'
'downloading' = 'Téléchargement...'
'download.failed' = 'Échec du téléchargement :'
'report.saved' = 'Enregistré dans : {0}'
'log.fail' = 'Impossible d''écrire le journal des modifications.'
'tv.refused' = 'Le téléviseur a refusé :'
'bye' = 'Déconnecté. Par sécurité, vous pouvez désactiver à nouveau le « Débogage USB » sur le téléviseur (Paramètres > Système > Options pour les développeurs).'
'start.reconnect' = 'Reconnexion au dernier téléviseur ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB est l''outil officiel de Google pour communiquer avec les appareils Android. C''est un dossier portable (environ 7 Mo) décompressé à côté de ce programme : rien n''est installé dans Windows. En le téléchargeant, vous acceptez la licence Platform-Tools de Google.'
'adb.download' = 'Le télécharger maintenant ?'
'adb.needed' = 'Cette action nécessite ADB.'
'adb.notfound' = 'adb.exe introuvable après la décompression.'
'adb.ready' = 'ADB est prêt.'
'adb.sigok' = 'La signature de adb.exe est valide ({0}).'
'adb.signo' = 'Impossible de vérifier la signature de adb.exe ({0}).'
'find.nolan' = 'Aucune carte réseau domestique trouvée (seulement VPN / virtuelles). Saisissez plutôt l''adresse IP du téléviseur.'
'find.scanning' = 'Recherche d''appareils Android sur {0} ...'
'find.none' = 'Aucun téléviseur trouvé. Vérifiez que le « Débogage USB » est activé et que le téléviseur est sur le même réseau, ou saisissez son adresse IP.'
'find.found' = 'Trouvé :'
'find.pick' = 'Numéro auquel se connecter (Entrée = 1)'
'conn.title' = 'Se connecter à un téléviseur'
'conn.last' = 'Se connecter au dernier téléviseur ({0})'
'conn.search' = 'Rechercher automatiquement sur mon réseau'
'conn.typeip' = 'Saisir l''adresse IP du téléviseur'
'conn.pair' = 'Associer avec un code (« Débogage sans fil », micrologiciel récent)'
'conn.usb' = 'Appareil branché avec un câble USB'
'conn.help' = 'Comment activer le débogage sur le téléviseur ?'
'conn.ipprompt' = 'Adresse IP (ex. 192.168.1.23 ou 192.168.1.23:5555)'
'conn.connecting' = 'Connexion à {0} ...'
'conn.unreachable' = 'Impossible de joindre le téléviseur à cette adresse.'
'conn.unreachable.hint' = 'Vérifiez l''adresse IP, que le téléviseur est allumé et que le débogage est activé. Le « Débogage sans fil » utilise un autre port : utilisez la recherche ou l''association.'
'conn.lookattv' = 'Regardez le téléviseur : une fenêtre « Autoriser le débogage USB ? » devrait apparaître.'
'conn.allow' = 'Cochez « Toujours autoriser cet ordinateur » et choisissez Autoriser. Attente jusqu''à 2 minutes...'
'conn.notauth' = 'Le téléviseur n''a pas autorisé ce PC.'
'conn.notauth.hint' = 'Si aucune fenêtre n''est apparue, désactivez puis réactivez le débogage sur le téléviseur et réessayez.'
'conn.ok' = 'Connecté à {0}.'
'conn.lost' = 'Connexion au téléviseur perdue - reconnexion...'
'usb.none' = 'Aucun appareil USB trouvé.'
'pair.explain' = 'Sur le téléviseur : Options pour les développeurs > Débogage sans fil > « Associer l''appareil avec un code d''association ». Il affiche une IP:port et un code à 6 chiffres.'
'pair.hostport' = 'IP:port affichée dans la fenêtre d''association'
'pair.code' = 'Code à 6 chiffres'
'pair.ok' = 'Associé.'
'pair.next' = 'Utilisez maintenant l''IP:port affichée sur l''écran principal du Débogage sans fil (un autre port).'
'pair.connectport' = 'IP:port de l''écran principal du Débogage sans fil'
'pair.fail' = 'Échec de l''association. Les codes expirent vite : rouvrez la fenêtre d''association et réessayez.'
'help.title' = 'Activer le débogage (une seule fois)'
'help.1' = '1. Paramètres > Système > À propos (ou Préférences de l''appareil > À propos). Appuyez 7 fois sur OK sur « Build » / « Version d''Android TV OS » jusqu''à ce qu''il indique que vous êtes développeur.'
'help.2' = '2. Paramètres > Système > Options pour les développeurs : activez « Débogage USB ». Sur beaucoup de téléviseurs, cela autorise aussi les connexions réseau sur le port 5555.'
'help.3' = '3. S''il y a « Débogage sans fil » à la place, activez-le et utilisez l''option d''association.'
'help.4' = '4. IP du téléviseur : Paramètres > Réseau et Internet > votre réseau. Si vous ne pouvez pas ouvrir les Paramètres, regardez la liste des appareils connectés de votre box / routeur.'
'help.5' = '5. Le PC et le téléviseur doivent être sur le même réseau domestique. Les applis VPN du PC peuvent bloquer les connexions locales : autorisez l''accès LAN ou mettez-les en pause.'
'help.6' = '6. À la première connexion, le téléviseur affiche « Autoriser le débogage USB ? » : cochez « Toujours autoriser » et choisissez Autoriser.'
'help.7' = 'Une fois terminé, vous pouvez désactiver à nouveau le débogage : c''est le plus sûr.'
'main.connected' = 'Connecté : {0}  ({1})  Android {2}'
'main.notconnected' = 'Aucun téléviseur connecté pour l''instant - choisissez [1], ou n''importe quelle action et la question sera posée.'
'main.connect' = 'Se connecter à un téléviseur / changer de téléviseur'
'main.scan' = 'Rechercher les adwares, malwares et bloatwares'
'main.list' = 'Applis installées - liste complète avec descriptions (gérer les applis)'
'main.install' = 'Installer des applis utiles (téléchargées par ce PC, sans Play Store)'
'main.apk' = 'Installer un fichier APK / APKS / XAPK depuis ce PC'
'main.home' = 'Écran d''accueil : remplacer le launcher / désactiver celui d''origine'
'main.tweaks' = 'Réglages : DNS anti-pub, réveil HDMI-CEC, animations, cache'
'main.backup' = 'Sauvegarde de l''état des applis et des paramètres'
'main.undo' = 'Annuler les modifications faites par ce programme'
'main.restore' = 'Restaurer l''état des applis depuis une sauvegarde'
'main.console' = 'Console de commandes ADB (avancé)'
'main.emergency' = 'URGENCE : pas d''écran d''accueil / Paramètres inaccessibles'
'main.reboot' = 'Redémarrer le téléviseur'
'main.lang' = 'Langue'
'main.quit' = 'Quitter'
'reboot.confirm' = 'Redémarrer le téléviseur maintenant ?'
'reboot.done' = 'Le téléviseur redémarre. Attendez environ une minute avant l''action suivante.'
'state.enabled' = 'activée'
'state.disabled' = 'désactivée'
'state.removed' = 'supprimée pour l''utilisateur'
'state.absent' = 'non installée'
'src.preinstalled' = 'préinstallée'
'lbl.package' = 'Paquet'
'lbl.type' = 'Type'
'lbl.risk' = 'Risque'
'lbl.state' = 'État'
'lbl.source' = 'Origine'
'lbl.version' = 'Version'
'lbl.whatitis' = 'Ce que c''est :'
'lbl.youlose' = 'Vous perdez :'
'act.disable' = 'Désactiver'
'act.enable' = 'Activer'
'act.remove' = 'Supprimer pour l''utilisateur (réversible)'
'act.uninstall' = 'Désinstaller complètement'
'act.restore' = 'Réinstaller (copie d''usine)'
'act.skip' = 'Passer'
'act.stop' = 'Arrêter'
'act.open' = 'Ouvrir sur le téléviseur'
'act.forcestop' = 'Forcer l''arrêt'
'act.settings' = 'Ouvrir sa page de paramètres sur le téléviseur'
'act.cleardata' = 'Effacer toutes ses données (irréversible)'
'app.disabled' = 'Désactivée (annuler : menu principal 9).'
'app.enabled' = 'Activée.'
'app.removed' = 'Supprimée pour cet utilisateur (annuler : menu principal 9).'
'app.restored' = 'Réinstallée.'
'app.uninstalled' = 'Désinstallée.'
'app.tryremove' = 'Essayer « supprimer pour l''utilisateur » à la place (également réversible) ?'
'app.backupapk' = 'Garder d''abord une copie de son APK (permet à l''annulation de la réinstaller) ?'
'app.nolaunch' = 'Cette appli n''a pas d''écran à ouvrir sur un téléviseur.'
'app.opened' = 'Ouverte sur le téléviseur.'
'app.stopped' = 'Arrêtée.'
'app.settingsopen' = 'Sa page de paramètres est ouverte sur le téléviseur.'
'app.clearwarn' = 'Cela supprime définitivement les données, connexions et paramètres de l''appli. Impossible d''annuler.'
'app.cleared' = 'Données effacées.'
'home.iscurrent' = 'Cette appli est l''ÉCRAN D''ACCUEIL ACTUEL. La désactiver sans autre écran d''accueil laisse le téléviseur sans écran d''accueil (option URGENCE pour réparer).'
'backup.title' = 'Sauvegarde'
'backup.explain' = 'Enregistre la liste complète des applis (activées / désactivées) et tous les paramètres Android dans backups\<appareil>\<date et heure> sur ce PC. Le menu principal 0 peut remettre chaque appli dans l''état enregistré ici.'
'backup.saved' = 'enregistré {0}'
'backup.askapk' = 'Copier aussi les fichiers APK des applis que vous avez installées ? (peut prendre du temps)'
'backup.apkok' = '{0} fichier(s) APK de {1} enregistré(s)'
'backup.apkfail' = 'Impossible de copier l''APK de {0}.'
'backup.done' = 'Sauvegarde enregistrée dans : {0}'
'scan.title' = 'Rechercher les adwares, malwares et bloatwares'
'scan.reading' = 'Lecture de la liste des applis...'
'scan.noread' = 'Impossible de lire la liste des applis.'
'scan.checksec' = 'Vérifications de sécurité...'
'scan.summary' = 'Applis : {0}.  Adwares / bloatwares connus : {1}.  Alertes de sécurité : {2}.  Noms suspects : {3}.'
'scan.sechead' = 'Vérifications de sécurité :'
'scan.secfinding' = 'Alerte de sécurité'
'scan.unrecognised' = 'Inconnue'
'scan.unrec.info' = 'Absente des listes du programme. Le nom évoque de la pub, du pistage ou des recommandations : ne la désactivez que si vous êtes sûr.'
'scan.unrec.lose' = 'Inconnu - peut-être rien, peut-être une fonction du fabricant.'
'scan.nothing' = 'Plus rien d''actif à traiter.'
'scan.review' = 'Examiner maintenant les {0} élément(s) actif(s) un par un ?'
'scan.keys' = 'D = désactiver (recommandé ; reste sur l''appareil mais ne s''exécute jamais), R = supprimer pour l''utilisateur (réversible), U = désinstaller complètement (applis installées par vous), Entrée = passer, Q = arrêter.'
'scan.notfactory' = 'Installée séparément - ne fait pas partie du logiciel d''usine.'
'scan.done' = 'Examen terminé.'
'scan.updatenote' = 'Les grosses mises à jour du micrologiciel réactivent parfois des applis désactivées : relancez l''analyse ensuite.'
'sec.fakesys' = '{0} : nommée comme un composant système Android / Google mais installée séparément - un déguisement typique de malware.'
'sec.access' = '{0} a l''accès d''accessibilité : elle peut lire tout l''écran et appuyer sur des boutons. Normal pour les launchers / remappeurs que vous avez choisis.'
'sec.notif' = '{0} peut lire toutes les notifications.'
'sec.admin' = '{0} est administrateur de l''appareil (peut le verrouiller et résister à la désinstallation).'
'sec.overlay' = '{0} peut s''afficher par-dessus les autres applis (moyen courant d''afficher des pubs).'
'sec.installer' = '{0} est autorisée à installer d''autres applis.'
'sec.sideload' = '{0} a été installée hors d''une boutique d''applis.'
'sec.vo1d' = 'Des fichiers du malware Android.Vo1d pour box TV ont été trouvés dans la partition système. Désactiver des applis ne peut pas le supprimer : flashez le micrologiciel officiel du fabricant.'
'sec.root' = 'L''appareil est rooté (un binaire « su » existe). Normal seulement si vous l''avez fait vous-même.'
'list.title' = 'Applis installées'
'list.reading' = 'Lecture de toutes les applis installées (quelques secondes)...'
'list.legend' = 'ON / OFF / DEL = état.  SYS = appli d''usine, SYS+ = appli d''usine mise à jour, USER = installée ensuite.  Jaune = adware/bloat, rouge = suspecte.'
'list.status' = '{0} applis affichées sur {1} ({2}). Descriptions connues pour {3}.'
'list.textfilter' = 'Filtre texte : « {0} »'
'list.f.USER' = 'installées par vous + signalées'
'list.f.ALL' = 'toutes les applis'
'list.f.SYS' = 'applis d''usine'
'list.f.OFF' = 'désactivées / supprimées'
'list.find' = 'Chercher un texte'
'list.export' = 'Exporter en CSV'
'list.refresh' = 'Actualiser'
'list.prompt' = 'Numéro d''appli pour détails/actions, ou une lettre'
'list.findprompt' = 'Texte à chercher (Entrée = effacer)'
'list.nodesc' = 'Aucune description connue pour ce paquet.'
'list.essential' = 'C''est un composant système essentiel. Le modifier peut casser l''appareil.'
'cat.launchers' = 'Écrans d''accueil (launchers)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Navigateurs'
'cat.media' = 'Vidéo et médias'
'cat.tools' = 'Outils'
'inst.title' = 'Installer des applis utiles'
'inst.explain' = 'Ce PC télécharge chaque appli depuis sa source officielle (GitHub du développeur, F-Droid ou site officiel) et l''installe directement sur l''appareil. Ni Play Store ni compte Google nécessaires. Ces applis ne se mettent pas à jour via le Play Store : relancez cette option pour les mettre à jour.'
'inst.prompt' = 'Numéro(s) à installer (ex. 2 ou 2,7,9), B = retour'
'inst.skiptok' = '« {0} » ignoré'
'inst.already' = 'Déjà installée ({0}).'
'inst.update' = 'Télécharger et réinstaller la dernière version (mise à jour) ?'
'inst.abi' = 'Type de processeur : {0}'
'inst.fdroid' = 'F-Droid : version {0}'
'inst.fdroidnone' = 'F-Droid n''a pas de version pour ce processeur.'
'inst.ghrelease' = 'Version GitHub {0}, fichier {1}'
'inst.noapkasset' = 'La dernière version GitHub ({0}) n''a pas de fichier APK.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Téléchargement introuvable :'
'inst.downloading' = 'Téléchargement de {0}'
'inst.toosmall' = 'Le fichier téléchargé est trop petit : ce n''est pas une appli.'
'inst.saved' = 'Enregistré {0} ({1} Mo)  SHA-256 : {2}'
'inst.installing' = 'Installation sur l''appareil...'
'inst.failed' = 'Échec de l''installation :'
'inst.ok' = 'Installée : {0}'
'inst.okupdate' = 'Installée (mise à jour d''une appli déjà présente).'
'inst.updatenote' = 'Pour mettre à jour plus tard, relancez cette option (les paramètres sont conservés).'
'inst.opennow' = 'L''ouvrir maintenant sur l''appareil ?'
'inst.tryplay' = 'Ouvrir plutôt la page du Play Store sur l''appareil ?'
'inst.playopen' = 'La page du Play Store est ouverte sur l''appareil.'
'inst.e.sig' = 'Une copie d''une autre source (ex. Play Store) est installée avec une autre signature. Désinstallez-la d''abord.'
'inst.e.abi' = 'Ce fichier est prévu pour un autre type de processeur.'
'inst.e.sdk' = 'L''appli nécessite une version d''Android plus récente que celle de l''appareil.'
'inst.e.space' = 'Pas assez d''espace libre. Essayez Réglages > vider les caches, ou désinstallez des applis.'
'inst.e.downgrade' = 'Une version plus récente est déjà installée.'
'inst.e.parse' = 'Le fichier n''est pas une appli valide, est endommagé, ou est un paquet à installer en .apks / .xapk.'
'apk.title' = 'Installer un fichier d''appli depuis ce PC'
'apk.warn' = 'N''installez que des fichiers du site officiel ou du GitHub du développeur. Les APK de sites de téléchargement quelconques sont la principale source d''adwares. Formats pris en charge : .apk (un ou plusieurs morceaux ensemble), paquets .apks et .xapk.'
'apk.dialog' = 'Choisissez le(s) fichier(s) d''appli à installer'
'apk.typepath' = 'Aucun fichier choisi dans la fenêtre - vous pouvez aussi coller ou glisser le fichier dans cette fenêtre.'
'apk.path' = 'Chemin du fichier (plusieurs : "chemin1" "chemin2")'
'apk.notfound' = 'Fichier introuvable : {0}'
'apk.apkm' = 'Les fichiers .apkm sont chiffrés par APKMirror et ne s''installent pas directement : téléchargez plutôt la version .apk ou .apks.'
'apk.confirm' = 'Installer maintenant ?'
'apk.multi' = 'Plusieurs fichiers .apk : installation groupée comme une seule appli fractionnée.'
'apk.bundleparts' = 'Paquet ouvert : installation de {0} partie(s) adaptée(s) à cet appareil.'
'apk.emptybundle' = 'Aucun fichier d''appli dans le paquet.'
'apk.bundlefail' = 'Impossible d''ouvrir le paquet :'
'apk.obb' = 'Données de jeu supplémentaires (OBB) copiées.'
'home.title' = 'Écran d''accueil (launcher)'
'home.explain' = 'Choisissez un écran d''accueil sans pub. Le programme le télécharge sur ce PC, l''installe, fait ouvrir le bouton Accueil dessus et - si l''écran d''origine refuse de céder le bouton Accueil - peut désactiver celui d''origine (libère de la mémoire, avec vérification de sécurité automatique).'
'home.current' = 'Écran d''accueil actuel : {0}'
'home.currentmark' = 'accueil actuel'
'home.nohome' = 'secours d''urgence - pas de vrai écran d''accueil !'
'home.otherinstalled' = 'Autre appli d''écran d''accueil installée sur ce téléviseur.'
'home.stockdisabled' = 'Écran(s) d''accueil d''origine désactivé(s) : {0}'
'home.menu.disablestock' = 'Désactiver maintenant l''écran d''accueil d''origine (le launcher actuel reste)'
'home.menu.restore' = 'Réactiver l''écran d''accueil d''origine'
'home.needother' = 'Configurez d''abord un autre launcher (choisissez-en un dans la liste).'
'home.installing' = 'Installation de {0}...'
'home.notinstalled' = 'Le launcher n''a pas pu être installé.'
'home.openonce' = 'Ouverture une première fois pour terminer sa configuration (acceptez les demandes sur le téléviseur)...'
'home.setting' = 'Définition comme écran d''accueil par défaut...'
'home.isdefault' = '{0} est maintenant l''appli d''accueil par défaut.'
'home.rejected' = 'Le système n''a pas accepté une autre appli d''accueil par défaut (normal sur Google TV).'
'home.testing' = 'Test : appui sur le bouton Accueil du téléviseur...'
'home.works' = 'Le bouton Accueil ouvre le nouvel écran d''accueil.'
'home.stillopens' = 'Le bouton Accueil ouvre toujours : {0}'
'home.offerstock' = 'L''écran d''accueil d''origine est toujours installé et tourne en arrière-plan. Le désactiver libère de la mémoire et empêche le chargement de ses pubs / recommandations.'
'home.disablestock.q' = 'Désactiver aussi l''écran d''accueil d''origine ?'
'home.options' = 'L''écran d''accueil d''origine garde le bouton Accueil. Choisissez comment corriger :'
'home.opt.disable' = 'Désactiver l''écran d''accueil d''origine (le plus fiable, libère de la mémoire ; vérification automatique)'
'home.opt.override' = 'Garder celui d''origine et laisser le nouveau launcher intercepter le bouton Accueil (service d''accessibilité)'
'home.opt.leave' = 'Laisser tel quel'
'home.override.on' = 'Service du bouton Accueil activé.'
'home.override.projectivy' = 'Dans Projectivy : Paramètres > Général > « Override current launcher » doit être ACTIVÉ.'
'home.override.tvlauncher' = 'Dans les paramètres de TV Launcher, activez « Home key override ».'
'home.override.manual' = 'Ouvrez les paramètres du launcher, activez l''interception du bouton Accueil, puis appuyez sur Accueil.'
'home.override.none' = '{0} n''a pas de service pour le bouton Accueil - utilisez l''option 1.'
'home.notahome' = '{0} n''est pas une appli d''écran d''accueil.'
'home.nostock' = 'Aucun écran d''accueil d''origine actif.'
'home.disablestock.title' = 'Désactiver l''écran d''accueil d''origine'
'home.stocklist' = 'Sera désactivé : {0}'
'home.disablestock.warn' = 'Vous perdez les recommandations, pubs et raccourcis du fabricant de l''écran d''origine (sur Google TV aussi le choix du profil et l''onglet « Pour vous »). Les applis, le Play Store, les entrées et la recherche vocale continuent de fonctionner. Les Paramètres devront ensuite être ouverts depuis le nouveau launcher.'
'home.settingsvisible' = 'Les Paramètres du téléviseur figurent dans la liste des applis : le nouveau launcher peut les ouvrir.'
'home.settingshidden' = 'Les Paramètres du téléviseur NE figurent PAS dans la liste des applis. Utilisez un launcher avec son propre bouton Paramètres (Projectivy en a un), ou le menu principal E > ouvrir les Paramètres.'
'home.emergencynote' = 'En cas de problème : le menu principal [E] URGENCE réactive l''écran d''accueil d''origine.'
'home.disablestock.confirm' = 'Le désactiver maintenant ?'
'home.stockoff' = 'Écran d''accueil d''origine désactivé ({0} appli(s)). Le nouveau launcher est votre écran d''accueil.'
'home.safety' = 'Échec de la vérification : le nouveau launcher n''a pas pris le relais. Réactivation de l''écran d''accueil d''origine...'
'home.restoredstock' = 'Écran d''accueil d''origine restauré.'
'emerg.title' = 'URGENCE - pas d''écran d''accueil / pas de Paramètres'
'emerg.explain' = 'À utiliser si le téléviseur affiche un écran noir ou « aucune appli d''accueil », ou si les Paramètres sont inaccessibles (par exemple après avoir désactivé le launcher d''origine à la main).'
'emerg.noconn' = 'Non connecté. Trouvez l''IP du téléviseur dans la liste des appareils connectés de votre box / routeur et utilisez « Saisir l''adresse IP ». Si vous utilisiez le « Débogage sans fil », utilisez la recherche réseau (elle trouve le port aléatoire). Sans connexion : appuyez sur le bouton Paramètres / roue dentée de la télécommande, le panneau du bouton Source, ou dites « ouvre les paramètres » à l''Assistant, puis Paramètres > Applis > Voir toutes les applis > Afficher les applis système > votre appli d''accueil > Activer.'
'emerg.opt.home' = 'Réactiver le(s) écran(s) d''accueil d''origine et rétablir le bouton Accueil'
'emerg.opt.settings' = 'Ouvrir maintenant les Paramètres à l''écran'
'emerg.opt.undoall' = 'Annuler les modifications faites par ce programme'
'emerg.enabled' = 'Réactivé : {0}'
'emerg.result' = '{0} appli(s) d''origine réactivée(s). L''écran affiche maintenant : {1}'
'emerg.settingsopen' = 'Les Paramètres devraient maintenant être ouverts sur le téléviseur.'
'tw.title' = 'Réglages'
'tw.dns' = 'Bloquer les pubs sur tout l''appareil avec le DNS privé'
'tw.cec' = 'HDMI-CEC : empêcher les autres appareils d''allumer le téléviseur'
'tw.anim' = 'Vitesse des animations (menus plus rapides)'
'tw.cache' = 'Vider le cache de toutes les applis (libère de l''espace, sans risque)'
'tw.privacy' = 'Liste de contrôle de confidentialité'
'tw.anim.off' = 'désactivées'
'tw.anim.normal' = 'normale'
'tw.anim.done' = '{0} réglage(s) d''animation sur 3 modifié(s).'
'tw.cache.done' = 'Caches des applis vidés.'
'dns.old' = 'Le DNS privé nécessite Android 9 ou plus récent.'
'dns.current' = 'Actuel : mode={0}, serveur={1}'
'dns.explain' = 'Le DNS privé fait résoudre toutes les adresses web de l''appareil par un serveur filtrant qui bloque les domaines de pub et de pistage - dans toutes les applis. Il ne bloque pas les pubs servies par les mêmes serveurs que la vidéo (YouTube). Si quelque chose ne fonctionne plus, choisissez « désactivé ».'
'dns.adguard' = 'bloque pubs et traqueurs'
'dns.mullvad' = 'bloque pubs et traqueurs'
'dns.custom' = 'Nom d''hôte DNS-over-TLS personnalisé'
'dns.off' = 'Désactivé (DNS normal)'
'dns.hostprompt' = 'Nom d''hôte (ex. dns.example.com)'
'dns.badhost' = 'Ce n''est pas un nom d''hôte valide.'
'dns.ok' = 'DNS privé réglé sur {0}.'
'dns.fail' = 'L''appareil n''a pas accepté le réglage.'
'dns.offok' = 'DNS privé désactivé.'
'cec.state' = 'CEC activé : {0}  allumage par commande HDMI : {1}  (réglages globaux : {2} / {3})'
'cec.explain' = 'Consoles, barres de son, décodeurs et certains PC envoient des commandes HDMI-CEC qui allument le téléviseur. Les fabricants ont parfois leur propre menu pour cela (T-Link, Bravia Sync, Anynet+...) : vérifiez-le aussi.'
'cec.nowake' = 'Garder le CEC mais empêcher les appareils d''allumer le téléviseur'
'cec.off' = 'Désactiver complètement le HDMI-CEC'
'cec.on' = 'Réactiver complètement le HDMI-CEC'
'cec.done' = 'Fait.'
'cec.fail' = 'Ce téléviseur ne permet pas ce changement depuis un PC : utilisez son propre menu.'
'priv.1' = '1. Paramètres > Confidentialité > Annonces : supprimez ou réinitialisez l''identifiant publicitaire et refusez les annonces personnalisées.'
'priv.2' = '2. Paramètres > Confidentialité > Utilisation et diagnostics : désactivez.'
'priv.3' = '3. Paramètres > Confidentialité > Localisation : désactivez si vous n''en avez pas besoin.'
'priv.4' = '4. Menus de confidentialité du fabricant (souvent sous Paramètres > Confidentialité, Système ou « Contrat d''utilisation ») : retirez votre consentement aux « informations de visionnage », à l''ACR / reconnaissance de contenu et aux programmes « d''amélioration de l''expérience ».'
'priv.5' = '5. Google TV : Paramètres > Comptes > votre compte > « Mode Applis uniquement » supprime toutes les lignes de recommandations.'
'priv.6' = '6. Paramètres > Applis > Sécurité > Sources inconnues : n''autorisez aucune appli à en installer d''autres sauf si nécessaire.'
'undo.title' = 'Annuler des modifications'
'undo.none' = 'Rien à annuler pour cet appareil.'
'undo.all' = 'Tout annuler'
'undo.one' = 'Une par une'
'undo.pick' = 'Choisir des numéros'
'undo.pickprompt' = 'Numéros à annuler (ex. 1,3)'
'undo.ask' = 'Annuler {0} {1} ?'
'undo.done' = 'Annulé : {0} {1}'
'undo.fail' = 'Impossible d''annuler : {0} {1}'
'undo.noapk' = 'Pas de sauvegarde APK de {0} - réinstallez-la depuis sa source (menu Installer des applis ou Play Store).'
'undo.restartnote' = 'Certaines modifications ne prennent pleinement effet qu''après redémarrage.'
'restore.title' = 'Restaurer l''état des applis depuis une sauvegarde'
'restore.none' = 'Aucune sauvegarde trouvée.'
'restore.pick' = 'Numéro de sauvegarde (Entrée = annuler)'
'restore.nothing' = 'Toutes les applis actives lors de la sauvegarde le sont toujours.'
'restore.count' = '{0} appli(s) étaient actives lors de la sauvegarde mais ne le sont plus :'
'restore.confirm' = 'Les réactiver toutes ?'
'con.title' = 'Console de commandes ADB'
'con.warn' = 'ATTENTION : les commandes saisies ici vont directement à l''appareil, sans filet de sécurité. Certaines (uninstall, clear, settings put, rm, wipe...) peuvent être irréversibles ou rendre l''appareil inutilisable, et elles ne sont PAS enregistrées pour l''annulation. N''exécutez que des commandes que vous comprenez.'
'con.help' = 'Saisissez une commande adb (ex. « shell pm list packages », « reboot ») ou directement une commande shell de l''appareil (ex. « pm list packages -d », « dumpsys battery »). « adb » et l''appareil sont ajoutés automatiquement. Échap arrête une commande en cours (ex. logcat). Tapez exit pour quitter.'
'con.accept' = 'J''ai compris - ouvrir la console ?'
'con.nointeractive' = 'Un shell interactif n''est pas pris en charge ici - saisissez les commandes directement.'
'con.nos' = 'L''appareil est choisi automatiquement - omettez « -s ».'
'con.danger' = 'Cette commande peut modifier ou supprimer des choses sur l''appareil et peut être irréversible.'
'con.runanyway' = 'L''exécuter quand même ?'
'con.stopped' = 'Arrêté.'
'main.files' = 'Envoyer des fichiers de ce PC vers le dossier Téléchargements du téléviseur'
'files.title' = 'Envoyer des fichiers au téléviseur'
'files.explain' = 'Copie des fichiers ou des dossiers entiers de ce PC dans le dossier Téléchargements de l''appareil (/sdcard/Download). Vidéos, musique, photos, APK, documents - tout type de fichier. Ouvrez-les avec un gestionnaire de fichiers (ex. Material Files) ou un lecteur comme VLC ou Kodi.'
'files.pickfiles' = 'Choisir des fichiers'
'files.pickfolder' = 'Choisir un dossier entier'
'files.show' = 'Afficher le contenu du dossier Téléchargements du téléviseur'
'files.dialog' = 'Choisissez le(s) fichier(s) à envoyer'
'files.folderdialog' = 'Choisissez le dossier à envoyer'
'files.space' = 'Espace libre sur le téléviseur : {0} Go. À envoyer : {1} Mo.'
'files.nospace' = 'Il n''y a probablement pas assez d''espace libre sur le téléviseur.'
'files.esc' = 'Les gros fichiers peuvent prendre du temps. Échap annule le fichier en cours.'
'files.sending' = 'Envoi de {0} ...'
'files.ok' = 'Envoyé : {0}'
'files.fail' = 'Impossible d''envoyer : {0}'
'files.done' = '{0} élément(s) sont maintenant dans {1} sur le téléviseur.'
'files.where' = 'Sur le téléviseur : ouvrez un gestionnaire de fichiers (Material Files dans « Installer des applis utiles ») ou VLC / Kodi et allez dans Download.'
'files.listing' = 'Contenu de {0} sur le téléviseur :'
'cat.games' = 'Jeux et streaming de jeux'
'inst.matvt.setup' = 'Configuration de MATVT : d''abord l''autorisation d''affichage par-dessus les autres applis, puis activation de son service...'
'inst.matvt.ok' = 'MATVT est prêt. Le bouton Info de la télécommande (ou la touche configurée) affiche ou masque le pointeur. Si la télécommande ne répond plus, utilisez ATools > Annuler, ou branchez une souris USB et désactivez MATVT dans Paramètres > Accessibilité.'
'inst.matvt.fail' = 'Impossible de terminer automatiquement la configuration de MATVT. Sur le téléviseur : d''abord Paramètres > Applis > Accès spécial des applis > Superposition à d''autres applis > MATVT : autoriser ; ensuite seulement Paramètres > Accessibilité > MATVT : activer.'
'dev.title' = 'Avec quel type d''appareil voulez-vous travailler ?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, box TV...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind et autres TV avec Alice)'
'dev.salute' = 'Salute TV - Sber  (TV StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, TV Fire TV Edition)'
'dev.phone' = 'Smartphone ou tablette Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Autre système TV (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - ce qu''on peut faire'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Téléphone / tablette Android'
'dev.detected' = 'L''appareil connecté ressemble à : {0}.'
'dev.switch' = 'Passer à ce type d''appareil (recommandé) ?'
'main.devtype' = 'Type d''appareil : {0}'
'main.changedev' = 'Changer le type d''appareil'
'other.title' = 'Autres systèmes TV'
'other.why' = 'Samsung Tizen, LG webOS, Roku et Hisense VIDAA ne permettent pas de gérer leurs applis depuis un ordinateur (pas d''ADB). Leurs outils de développement exigent un compte fabricant et ne peuvent ni supprimer ni désactiver les applis système : ATools ne peut donc pas les nettoyer. Vous pouvez en revanche désactiver le pistage et les pubs dans leurs menus (les noms varient selon le modèle et l''année) :'
'other.tizen' = 'Samsung (Tizen) : Paramètres > Assistance (ou Général et confidentialité) > Conditions et confidentialité : désactivez les Services d''informations de visionnage, la Publicité basée sur les centres d''intérêt et les Services de reconnaissance vocale.'
'other.webos' = 'LG (webOS) : Paramètres > Tous les paramètres > Général > Système > Paramètres supplémentaires : désactivez Live Plus et la Promotion de l''accueil. Dans les Contrats d''utilisation, retirez Informations de visionnage, Informations vocales et Publicité basée sur les centres d''intérêt.'
'other.roku' = 'Roku : Paramètres > Confidentialité > Expérience Smart TV : désactivez « Utiliser les infos des entrées TV ». Paramètres > Confidentialité > Publicité : activez « Limiter le suivi publicitaire ».'
'other.vidaa' = 'Hisense (VIDAA) : Paramètres > Système / Assistance > Confidentialité : désactivez les informations de visionnage (contenu intelligent / ACR) et la personnalisation des pubs.'
'other.router' = 'Meilleur bloqueur de pubs pour ces TV : réglez les serveurs DNS de votre box / routeur sur un DNS anti-pub comme AdGuard DNS (94.140.14.14 et 94.140.15.15), ou utilisez Pi-hole / AdGuard Home. Cela bloque pubs et pistage sur tous les appareils de la maison.'
'other.android' = 'Si votre TV fonctionne en réalité sous Android TV / Google TV, YaOS, Salute TV ou Fire OS, choisissez ce type : tout ATools fonctionne alors.'
'help.phone.1' = 'Paramètres > À propos du téléphone : appuyez 7 fois sur « Numéro de build » jusqu''à ce qu''il indique que vous êtes développeur (Xiaomi : « Version de MIUI » / « Version de l''OS » ; Samsung : À propos du téléphone > Informations sur le logiciel > Numéro de version).'
'help.phone.2' = 'Paramètres > Système > Options pour les développeurs (Xiaomi : Paramètres supplémentaires > Options pour les développeurs) : activez « Débogage USB ». Xiaomi exige aussi « Débogage USB (paramètres de sécurité) » et « Installer via USB » pour installer des applis (nécessitent un compte Mi et une carte SIM).'
'help.phone.3' = 'Branchez le téléphone avec un câble USB (choisissez « Transfert de fichiers » si demandé) et utilisez l''option [4] USB. Ou utilisez le « Débogage sans fil » (Android 11+) avec l''option [3] - téléphone et PC sur le même Wi-Fi.'
'help.phone.4' = 'Acceptez « Autoriser le débogage USB ? » sur le téléphone et cochez « Toujours autoriser cet ordinateur ».'
'help.phone.5' = 'Si Windows ne voit pas le téléphone : essayez un autre câble / port USB ; les Samsung peuvent nécessiter le pilote USB Samsung, les autres marques le pilote USB Google.'
'help.yaos.1' = 'Paramètres > Appareil > À propos (les noms varient) : appuyez 7 fois sur OK sur le numéro de build pour débloquer les options pour les développeurs, puis activez « Débogage USB » / « ADB ».'
'help.yaos.2' = 'Sur les micrologiciels 2025+, l''interrupteur manque souvent. Beaucoup de TV YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) utilisent des cartes CVTE avec un menu d''ingénierie : avec une télécommande IR ayant un bouton Menu, maintenez Menu environ 1 s, relâchez, appuyez sur Gauche Haut Gauche Haut, puis Retour (autres codes : Menu 1 1 4 7, ou Source 2 5 8 0). Puis DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'DANGER : ne touchez à rien d''autre dans le menu d''ingénierie - Panel Type, LVDS, Shipping / Board Init et Aging mode peuvent abîmer l''image définitivement.'
'help.yaos.4' = 'Après avoir activé ADB, débranchez la TV environ 10 secondes. Les TV achetées par abonnement / à crédit bloquent l''installation d''applis jusqu''au paiement complet.'
'help.yaos.5' = 'Trouvez l''IP de la TV dans ses paramètres réseau ou votre routeur, puis connectez-vous avec [1] ou [2]. Note : YaOS enregistre les applis désactivées avec un délai - utilisez Redémarrer d''ATools (il attend) au lieu de débrancher.'
'help.salute.1' = 'StarOS 1.71+ : copiez l''ID de l''appareil dans Paramètres > À propos, connectez-vous sur developers.sber.ru/studio avec le même Sber ID, ajoutez l''appareil dans « Mes appareils », activez ADB et redémarrez la TV.'
'help.salute.2' = 'SberBox / StarOS sous Android 13 : appuyez 7 fois sur le numéro de build, puis activez le débogage Wi-Fi. Le port 5555 se ferme à chaque redémarrage - réactivez-le à chaque fois.'
'help.salute.3' = 'L''écran d''accueil de Salute TV ne doit jamais être désactivé (boucle de récupération sans fin). ATools le remplace uniquement via le service du bouton Accueil d''un launcher.'
'help.fire.1' = 'Paramètres > Ma Fire TV > À propos : appuyez 7 fois sur OK sur le nom de l''appareil jusqu''à ce qu''il indique que vous êtes développeur.'
'help.fire.2' = 'Paramètres > Ma Fire TV > Options pour les développeurs : activez « Débogage ADB ».'
'help.fire.3' = 'Adresse IP : Paramètres > Ma Fire TV > À propos > Réseau. Fire OS ne permet pas de désactiver l''écran d''accueil d''Amazon ; ATools utilise le service du bouton Accueil d''un launcher.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO : Paramètres > Mots de passe et sécurité > Autorisations et révocations : révoquez « msa ». Paramètres > Mots de passe et sécurité > Confidentialité > Services publicitaires : désactivez les pubs personnalisées. Dans Gestionnaire de fichiers, Sécurité, Musique, Vidéo, Thèmes, Téléchargements et Nettoyeur, ouvrez leurs paramètres et désactivez « Recevoir des recommandations ».'
'privp.samsung' = 'Samsung : Paramètres > Confidentialité > Service de personnalisation : désactivé. Paramètres > Confidentialité > Autres paramètres de confidentialité > Publicités : supprimez l''identifiant publicitaire. Appui long sur l''écran d''accueil > balayez à droite : désactivez Samsung Free. Désactivez les notifications marketing dans Galaxy Store et les applis Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus : désactivez « Obtenir des recommandations » / « Recommandations de contenu » dans les paramètres de Gestionnaire de fichiers, Musique, Vidéo, Boutique de thèmes, App Market et du navigateur ; Paramètres > Confidentialité > Annonces : désactivé.'
'privp.vivo' = 'Vivo : désactivez les recommandations dans i Manager, V-Appstore et les paramètres du navigateur ; Paramètres > Sécurité et confidentialité > Annonces : désactivé.'
'privp.transsion' = 'Tecno / Infinix / itel : désactivez notifications et recommandations dans Phone Master, Palm Store et Phoenix. La télémétrie système de Transsion part vers *.shalltry.com et *.transsion-os.com - bloquez ces domaines avec RethinkDNS (liste de blocage personnalisée).'
'privp.general' = 'Tous les téléphones : Paramètres > Google > Annonces : supprimez l''identifiant publicitaire. Activez le DNS privé anti-pub (Réglages > 1) : il supprime la plupart des pubs dans les applis système non désinstallables. Pour une appli à garder mais qui affiche des pubs, coupez son accès Internet avec le pare-feu de RethinkDNS (Installer des applis utiles).'
'uad.loading' = 'Mise à jour de la liste communautaire de nettoyage (Universal Android Debloater, environ 3 Mo)...'
'uad.failed' = 'Impossible d''obtenir la liste communautaire - poursuite avec les listes d''ATools.'
'uad.count' = 'Liste communautaire : {0} paquets connus.'
'scan.uadcat' = 'Liste communautaire'
'scan.uadsum' = 'Liste communautaire : {0} autres applis installées sont marquées « suppression recommandée », {1} « avancé ».'
'scan.uadreview' = 'Examiner maintenant les {0} applis « recommandées » de la liste communautaire ?'
'scan.uadadv' = 'Examiner aussi les {0} « avancées » (généralement sans risque, mais peuvent retirer des fonctions que vous utilisez) ?'
'lbl.repl' = 'Remplacement (dans Installer des applis utiles) :'
'list.factory' = 'Menu de service / d''usine - ne l''ouvrez jamais (il peut modifier les réglages d''usine ou casser les entrées).'
'home.notallowed' = 'Sur ce système, l''écran d''accueil d''origine ne doit pas être désactivé (risque de boucle de récupération / démarrage). Le nouveau launcher prend le bouton Accueil via son service d''accessibilité.'
'home.wifiowner' = 'Les réseaux Wi-Fi enregistrés appartiennent à {0} - le désactiver les supprimerait. Annulé.'
'reboot.sync' = 'Attente de 15 secondes pour qu''Android enregistre les modifications avant le redémarrage...'
'dns.tvnote' = 'Sur certaines TV (surtout YaOS / Salute TV et certaines applis de streaming), le DNS privé casse des services - si quelque chose ne fonctionne plus, choisissez Désactivé.'
'cat.adblock' = 'Blocage des pubs'
'cat.replace' = 'Remplacements sans pub des applis système'
'restore.thisdev' = 'cet appareil'
'restore.showall' = 'Afficher les sauvegardes de tous les appareils'
'restore.nonefordev' = 'Aucune sauvegarde de cet appareil pour l''instant - affichage des sauvegardes de tous les appareils (seules les applis présentes sur cet appareil sont réactivées).'
'main.mic' = 'Microphone : quelles applis peuvent écouter, l''activer / le couper'
'mic.title' = 'Microphone'
'mic.explain' = 'Chaque appli ci-dessous a demandé à Android l''accès au microphone. ON = elle peut enregistrer quand elle tourne ; OFF indique pourquoi elle ne peut pas. Les modifications sont enregistrées et annulables (menu principal 9).'
'mic.tvnote' = 'Sur la plupart des téléviseurs, le microphone est dans la télécommande : le bouton vocal envoie le son à l''appli d''assistant vocal (marquée ci-dessous). La bloquer coupe la recherche vocale.'
'mic.reading' = 'Vérification de l''accès au microphone...'
'mic.sys.on' = 'Interrupteur système du microphone : ON'
'mic.sys.off' = 'Interrupteur système du microphone : OFF - aucune appli ne peut enregistrer'
'mic.sys.turnoff' = 'Mettre l''interrupteur système du microphone sur OFF (bloque toutes les applis d''un coup)'
'mic.sys.turnon' = 'Mettre l''interrupteur système du microphone sur ON'
'mic.summary' = '{0} appli(s) peuvent utiliser le microphone, {1} non.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (appli désactivée)'
'mic.off.revoked' = 'OFF (autorisation retirée)'
'mic.off.blocked' = 'OFF (bloquée)'
'mic.main' = 'assistant vocal'
'mic.lastused' = 'dernière utilisation il y a {0}'
'mic.inuse' = 'UTILISE LE MICROPHONE MAINTENANT'
'mic.none' = 'Aucune appli installée ne demande le microphone.'
'mic.prompt' = 'Numéro d''appli pour les détails, ou une lettre'
'mic.allon' = 'Réautoriser le microphone pour toutes les applis bloquées (réactive les assistants vocaux désactivés)'
'mic.alloff' = 'Bloquer le microphone pour toutes les applis sauf les essentielles (appels, Bluetooth)'
'mic.allow' = 'Autoriser le microphone'
'mic.block' = 'Bloquer le microphone (l''appli fonctionne toujours, elle ne peut juste plus enregistrer)'
'mic.allowed' = 'Microphone autorisé : {0}'
'mic.blocked' = 'Microphone bloqué : {0}'
'mic.failed' = 'L''appareil n''a pas accepté la modification pour {0}.'
'mic.essential' = 'Nécessaire aux appels / casques Bluetooth - laissé tel quel.'
'mic.perm' = 'Autorisation : {0}'
'mic.op' = 'Blocage (app-ops) : {0}'
'mic.granted' = 'accordée'
'mic.notgranted' = 'non accordée'
'mic.sys.failed' = 'L''appareil n''a pas accepté la modification (ce modèle n''a peut-être pas d''interrupteur système du microphone).'
'mic.done' = 'Fait : {0} appli(s) modifiée(s).'
'inst.tvbro.tip' = 'TV Bro : le blocage des pubs est activé par défaut (Paramètres > Blocage des publicités : listes de filtres, activer / désactiver). Il se met à jour tout seul depuis sa page GitHub - pas besoin du Play Store.'
'main.wake' = 'Pourquoi le téléviseur s''est-il allumé tout seul ? (vérification du réveil)'
'main.remote' = 'Télécommande et saisie au clavier du PC'
'main.net' = 'Utilisation d''Internet : quelles applis envoient et reçoivent des données'
'main.bg' = 'Activité en arrière-plan : empêcher les applis de tourner sans être utilisées'
'main.perms' = 'Autorisations : caméra, position, contacts, fichiers, superpositions...'
'wake.title' = 'Vérification du réveil : pourquoi le téléviseur s''est-il allumé ?'
'wake.reading' = 'Lecture des journaux d''alimentation, HDMI-CEC et d''événements du téléviseur...'
'wake.uptime' = 'Allumé depuis {0} (dernier démarrage). Raison du démarrage : {1}'
'wake.recentboot' = 'Le téléviseur a redémarré il y a {0} - un redémarrage (par exemple une mise à jour nocturne) peut ressembler à un allumage tout seul.'
'wake.power' = 'Service d''alimentation d''Android :'
'wake.reason.hdmi' = 'Le dernier réveil vient du HDMI-CEC : un appareil connecté a demandé au téléviseur de s''allumer.'
'wake.reason.button' = 'Le dernier réveil vient d''un bouton (télécommande ou téléviseur).'
'wake.reason.app' = 'Le dernier réveil a été demandé par une appli ou un service système (diffusion, Google Home, minuterie...).'
'wake.cec' = 'Commandes HDMI-CEC « allumer » reçues des appareils connectés :'
'wake.cec.none' = 'Aucune commande HDMI-CEC « allumer » dans le journal récent du téléviseur.'
'wake.cec.from' = '{0} commande(s) d''allumage de : {1}'
'wake.dev.play' = 'un lecteur (PC, console, box multimédia)'
'wake.dev.rec' = 'un enregistreur'
'wake.dev.tuner' = 'un décodeur / tuner'
'wake.dev.audio' = 'une barre de son / un ampli AV'
'wake.dev.other' = 'un autre appareil HDMI'
'wake.screen' = 'Derniers allumages / extinctions de l''écran :'
'wake.screen.none' = 'Le journal d''événements ne contient pas d''allumage / extinction de l''écran (il ne garde que les dernières heures).'
'wake.alarms' = 'Applis qui réveillent le plus souvent le processeur du téléviseur (depuis le démarrage) :'
'wake.tips' = 'Autres causes fréquentes : diffusion ou « Regarder sur la TV » depuis un téléphone de la maison (Chromecast intégré peut réveiller le téléviseur), routines Google Home, la minuterie d''allumage du téléviseur, la veille réseau (« allumer via Wi-Fi / LAN » dans les paramètres d''alimentation) et les mises à jour installées la nuit.'
'wake.opt.cec' = 'Réglages HDMI-CEC (empêcher les appareils d''allumer le téléviseur)'
'wake.opt.bg' = 'Limiter l''activité en arrière-plan des applis'
'remote.title' = 'Télécommande'
'remote.help' = 'Flèches = déplacer, Entrée = OK, Échap / Retour arrière = Retour, Origine ou H = Accueil, + / - = volume, M = muet, Espace ou P = lecture / pause, I = infos, S = paramètres, T = saisir du texte, Suppr = effacer un caractère, Q = quitter.'
'remote.typeprompt' = 'Texte à saisir sur le téléviseur (Entrée = envoyer, vide = annuler)'
'remote.ascii' = 'La saisie de texte du téléviseur n''accepte que les lettres latines, chiffres et symboles - les autres caractères ont été ignorés.'
'remote.sent' = '{0} caractère(s) saisi(s).'
'net.title' = 'Utilisation d''Internet par appli'
'net.reading' = 'Lecture des statistiques réseau...'
'net.none' = 'Cet appareil ne fournit pas de statistiques réseau par appli.'
'net.since' = 'Données depuis le {0}. Téléchargement (v) / envoi (^) par appli, tous réseaux :'
'net.explain' = 'Les applis de streaming téléchargent beaucoup : c''est normal. Les envois de données par des applis que vous n''utilisez jamais, ou par des applis signalées (jaune), indiquent souvent de la télémétrie ou de la pub.'
'net.total' = 'Total : {0} reçus, {1} envoyés.'
'net.prompt' = 'Numéro d''appli pour les actions, ou une lettre'
'net.uid' = 'utilisateur système {0}'
'bg.title' = 'Activité en arrière-plan'
'bg.explain' = 'Les applis limitées ne peuvent ni lancer de services ou de tâches en arrière-plan, ni démarrer seules ; elles fonctionnent normalement quand vous les ouvrez. Utile pour les applis d''usine impossibles à désactiver. Enregistré - annulation via le menu principal 9.'
'bg.reading' = 'Lecture des réglages d''arrière-plan...'
'bg.restricted' = 'LIMITÉE'
'bg.normal' = 'normale'
'bg.none' = 'Aucune appli suggérée - utilisez S pour trouver n''importe quelle appli.'
'bg.restrictall' = 'Limiter toutes les applis suggérées'
'bg.unrestrictall' = 'Lever toutes les limitations d''arrière-plan'
'bg.search' = 'Trouver une appli installée'
'bg.searchprompt' = 'Partie du nom de paquet'
'bg.nomatch' = 'Aucune appli installée ne correspond.'
'bg.done.on' = 'Arrière-plan limité : {0}'
'bg.done.off' = 'Arrière-plan autorisé : {0}'
'bg.failed' = 'L''appareil n''a pas accepté la modification pour {0}.'
'bg.skip' = '{0} : ignorée (écran d''accueil, clavier, assistant vocal, installée par ATools ou essentielle).'
'bg.count' = '{0} appli(s) modifiée(s).'
'perm.title' = 'Autorisations'
'perm.explain' = 'Quelles applis peuvent utiliser des fonctions sensibles. Choisissez un groupe pour voir ses applis. Bloquer retire l''autorisation et la bloque aussi dans app-ops, pour que l''appli ne puisse pas simplement la récupérer. Enregistré - annulation via le menu principal 9.'
'perm.reading' = 'Lecture des autorisations...'
'perm.g.camera' = 'Caméra'
'perm.g.location' = 'Position'
'perm.g.contacts' = 'Contacts'
'perm.g.files' = 'Photos, vidéos et fichiers'
'perm.g.overlay' = 'Affichage par-dessus les autres applis'
'perm.g.install' = 'Installation d''autres applis'
'perm.g.sms' = 'SMS'
'perm.g.calls' = 'Journal d''appels'
'perm.g.phone' = 'Identité du téléphone (IMEI, numéro)'
'perm.g.mic' = 'Microphone (ouvre l''écran Microphone)'
'perm.count' = '{0} avec accès, {1} sans accès'
'perm.access' = 'ACCÈS'
'perm.blocked' = 'pas d''accès'
'perm.none' = 'Aucune appli installée ne demande cela.'
'perm.allow' = 'Autoriser'
'perm.block' = 'Bloquer'
'perm.allowed' = 'Autorisé : {0}'
'perm.blockdone' = 'Bloqué : {0}'
'perm.blockall' = 'Bloquer pour toutes les applis de la liste sauf les essentielles'
'mic.rec' = 'Reconnaissance vocale : quelle appli transforme la voix en texte'
'mic.rec.title' = 'Reconnaissance vocale'
'mic.rec.explain' = 'Les applis comme SmartTube envoient votre voix à cette appli pour la transformer en texte. Celle de Google peut nécessiter Google TV Home ; une reconnaissance hors ligne comme FUTO Voice Input fonctionne sans. Enregistré - annulation via le menu principal 9.'
'mic.rec.current' = 'Reconnaissance vocale actuelle : {0}'
'mic.rec.none' = 'Aucune reconnaissance vocale trouvée sur cet appareil.'
'mic.rec.done' = 'Reconnaissance vocale réglée sur {0}.'
'inst.futo.tip' = 'FUTO Voice Input : ouvrez-la une fois sur l''appareil pour terminer la configuration et télécharger le modèle vocal. Choisissez-la ensuite dans Microphone > V (reconnaissance vocale). Si Android demande quelle appli utiliser pour la saisie vocale, choisissez FUTO Voice Input. Si elle n''entend rien, le téléviseur ne lui transmet pas le micro de la télécommande - revenez à Google au même endroit.'
'main.open' = 'Ouvrir une appli sur le téléviseur'
'open.title' = 'Ouvrir une appli'
'open.prompt' = 'Numéro d''appli à ouvrir, ou texte pour filtrer la liste (Entrée = retour)'
'open.filter' = 'Filtre : « {0} » ({1} applis)'
'open.none' = 'Aucune appli ne correspond.'
'con.exit' = 'Pour revenir au menu principal : tapez exit, ou appuyez sur Échap sur une ligne vide, ou Ctrl+C. Flèches haut / bas = commandes précédentes.'
}


$Script:Strings['hi'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'
'yn.no' = '[y/N]'
'yn.invalid' = 'y (हाँ) या n (नहीं) से जवाब दें।'
'key.invalid' = 'इनमें से चुनें:'
'pause' = 'जारी रखने के लिए Enter दबाएँ'
'choice' = 'आपका चुनाव'
'back' = 'वापस'
'cancelled' = 'रद्द किया गया।'
'invalid.number' = 'अमान्य संख्या।'
'continue.anyway' = 'फिर भी जारी रखें?'
'installed' = 'इंस्टॉल है'
'downloading' = 'डाउनलोड हो रहा है...'
'download.failed' = 'डाउनलोड विफल:'
'report.saved' = 'यहाँ सहेजा गया: {0}'
'log.fail' = 'बदलाव लॉग नहीं लिखा जा सका।'
'tv.refused' = 'टीवी ने मना कर दिया:'
'bye' = 'कनेक्शन बंद। सुरक्षा के लिए आप टीवी पर "USB डीबगिंग" फिर से बंद कर सकते हैं (सेटिंग्स > सिस्टम > डेवलपर विकल्प)।'
'start.reconnect' = 'पिछले टीवी ({0}) से फिर से जुड़ रहे हैं...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB, Android डिवाइस से बात करने का Google का आधिकारिक टूल है। यह इस प्रोग्राम के बगल में खुलने वाला पोर्टेबल फ़ोल्डर (लगभग 7 MB) है - Windows में कुछ भी इंस्टॉल नहीं होता। डाउनलोड करके आप Google Platform-Tools लाइसेंस स्वीकार करते हैं।'
'adb.download' = 'अभी डाउनलोड करें?'
'adb.needed' = 'इस काम के लिए ADB चाहिए।'
'adb.notfound' = 'खोलने के बाद adb.exe नहीं मिला।'
'adb.ready' = 'ADB तैयार है।'
'adb.sigok' = 'adb.exe का हस्ताक्षर मान्य है ({0})।'
'adb.signo' = 'adb.exe का हस्ताक्षर जाँचा नहीं जा सका ({0})।'
'find.nolan' = 'घरेलू नेटवर्क एडैप्टर नहीं मिला (सिर्फ़ VPN / वर्चुअल)। टीवी का IP पता लिखें।'
'find.scanning' = '{0} में Android डिवाइस खोज रहे हैं ...'
'find.none' = 'कोई टीवी नहीं मिला। देखें कि "USB डीबगिंग" चालू है और टीवी उसी नेटवर्क पर है, या उसका IP पता लिखें।'
'find.found' = 'मिले:'
'find.pick' = 'जुड़ने के लिए संख्या (Enter = 1)'
'conn.title' = 'टीवी से जुड़ें'
'conn.last' = 'पिछले टीवी से जुड़ें ({0})'
'conn.search' = 'मेरे नेटवर्क में अपने-आप खोजें'
'conn.typeip' = 'टीवी का IP पता लिखें'
'conn.pair' = 'कोड से पेयर करें ("वायरलेस डीबगिंग", नया फ़र्मवेयर)'
'conn.usb' = 'USB केबल से जुड़ा डिवाइस'
'conn.help' = 'टीवी पर डीबगिंग कैसे चालू करें?'
'conn.ipprompt' = 'IP पता (जैसे 192.168.1.23 या 192.168.1.23:5555)'
'conn.connecting' = '{0} से जुड़ रहे हैं ...'
'conn.unreachable' = 'उस पते पर टीवी तक नहीं पहुँच सके।'
'conn.unreachable.hint' = 'IP, टीवी चालू है या नहीं, और डीबगिंग चालू है या नहीं - जाँचें। "वायरलेस डीबगिंग" अलग पोर्ट इस्तेमाल करता है - खोज या पेयरिंग का उपयोग करें।'
'conn.lookattv' = 'टीवी देखें: "USB डीबगिंग की अनुमति दें?" विंडो दिखनी चाहिए।'
'conn.allow' = '"इस कंप्यूटर से हमेशा अनुमति दें" चुनें और अनुमति दें दबाएँ। 2 मिनट तक इंतज़ार...'
'conn.notauth' = 'टीवी ने इस PC को अनुमति नहीं दी।'
'conn.notauth.hint' = 'अगर विंडो नहीं आई, तो टीवी पर डीबगिंग बंद करके फिर चालू करें और दोबारा कोशिश करें।'
'conn.ok' = '{0} से जुड़ गए।'
'conn.lost' = 'टीवी से कनेक्शन टूट गया - फिर से जुड़ रहे हैं...'
'usb.none' = 'कोई USB डिवाइस नहीं मिला।'
'pair.explain' = 'टीवी पर: डेवलपर विकल्प > वायरलेस डीबगिंग > "पेयरिंग कोड से डिवाइस पेयर करें"। यह IP:पोर्ट और 6 अंकों का कोड दिखाता है।'
'pair.hostport' = 'पेयरिंग विंडो में दिखा IP:पोर्ट'
'pair.code' = '6 अंकों का कोड'
'pair.ok' = 'पेयर हो गया।'
'pair.next' = 'अब वायरलेस डीबगिंग की मुख्य स्क्रीन पर दिखा IP:पोर्ट (अलग पोर्ट) इस्तेमाल करें।'
'pair.connectport' = 'वायरलेस डीबगिंग की मुख्य स्क्रीन का IP:पोर्ट'
'pair.fail' = 'पेयरिंग विफल। कोड जल्दी खत्म हो जाते हैं - पेयरिंग विंडो फिर खोलें और दोबारा कोशिश करें।'
'help.title' = 'डीबगिंग चालू करना (एक बार)'
'help.1' = '1. सेटिंग्स > सिस्टम > जानकारी (या डिवाइस प्राथमिकताएँ > जानकारी)। "बिल्ड" / "Android TV OS बिल्ड" पर 7 बार OK दबाएँ, जब तक यह न कहे कि आप डेवलपर हैं।'
'help.2' = '2. सेटिंग्स > सिस्टम > डेवलपर विकल्प: "USB डीबगिंग" चालू करें। कई टीवी पर इससे पोर्ट 5555 पर नेटवर्क कनेक्शन भी चालू हो जाते हैं।'
'help.3' = '3. अगर इसकी जगह "वायरलेस डीबगिंग" है, तो उसे चालू करें और पेयरिंग विकल्प इस्तेमाल करें।'
'help.4' = '4. टीवी का IP: सेटिंग्स > नेटवर्क और इंटरनेट > आपका नेटवर्क। अगर सेटिंग्स नहीं खुलतीं, तो राउटर की डिवाइस सूची देखें।'
'help.5' = '5. PC और टीवी एक ही घरेलू नेटवर्क पर होने चाहिए। PC के VPN ऐप लोकल कनेक्शन रोक सकते हैं - LAN एक्सेस की अनुमति दें या उन्हें रोकें।'
'help.6' = '6. पहली बार जुड़ने पर टीवी "USB डीबगिंग की अनुमति दें?" दिखाएगा: "हमेशा अनुमति दें" चुनें और अनुमति दें दबाएँ।'
'help.7' = 'काम पूरा होने पर आप डीबगिंग फिर से बंद कर सकते हैं - यही सबसे सुरक्षित है।'
'main.connected' = 'जुड़ा है: {0}  ({1})  Android {2}'
'main.notconnected' = 'अभी कोई टीवी नहीं जुड़ा - [1] चुनें, या कोई भी काम चुनें, आपसे पूछा जाएगा।'
'main.connect' = 'टीवी से जुड़ें / टीवी बदलें'
'main.scan' = 'एडवेयर, मैलवेयर और फ़ालतू ऐप की जाँच'
'main.list' = 'इंस्टॉल ऐप - विवरण सहित पूरी सूची (ऐप प्रबंधन)'
'main.install' = 'उपयोगी ऐप इंस्टॉल करें (यह PC डाउनलोड करता है, Play Store के बिना)'
'main.apk' = 'इस PC से APK / APKS / XAPK फ़ाइल इंस्टॉल करें'
'main.home' = 'होम स्क्रीन: लॉन्चर बदलें / मूल लॉन्चर बंद करें'
'main.tweaks' = 'ट्वीक: विज्ञापन-रोधी DNS, HDMI-CEC से चालू होना, एनिमेशन, कैश'
'main.backup' = 'ऐप की स्थिति और सेटिंग्स का बैकअप'
'main.undo' = 'इस प्रोग्राम के बदलाव पूर्ववत करें'
'main.restore' = 'बैकअप से ऐप की स्थिति वापस लाएँ'
'main.console' = 'ADB कमांड कंसोल (उन्नत)'
'main.emergency' = 'आपात स्थिति: होम स्क्रीन नहीं / सेटिंग्स नहीं खुलतीं'
'main.reboot' = 'टीवी रीस्टार्ट करें'
'main.lang' = 'भाषा'
'main.quit' = 'बाहर निकलें'
'reboot.confirm' = 'अभी टीवी रीस्टार्ट करें?'
'reboot.done' = 'टीवी रीस्टार्ट हो रहा है। अगले काम से पहले लगभग एक मिनट रुकें।'
'state.enabled' = 'चालू'
'state.disabled' = 'बंद'
'state.removed' = 'उपयोगकर्ता के लिए हटाया गया'
'state.absent' = 'इंस्टॉल नहीं'
'src.preinstalled' = 'पहले से इंस्टॉल'
'lbl.package' = 'पैकेज'
'lbl.type' = 'प्रकार'
'lbl.risk' = 'जोखिम'
'lbl.state' = 'स्थिति'
'lbl.source' = 'स्रोत'
'lbl.version' = 'संस्करण'
'lbl.whatitis' = 'यह क्या है:'
'lbl.youlose' = 'आप खोएँगे:'
'act.disable' = 'बंद करें'
'act.enable' = 'चालू करें'
'act.remove' = 'उपयोगकर्ता के लिए हटाएँ (वापस हो सकता है)'
'act.uninstall' = 'पूरी तरह अनइंस्टॉल करें'
'act.restore' = 'फिर से इंस्टॉल करें (फ़ैक्टरी कॉपी)'
'act.skip' = 'छोड़ें'
'act.stop' = 'रोकें'
'act.open' = 'टीवी पर खोलें'
'act.forcestop' = 'अभी ज़बरदस्ती रोकें'
'act.settings' = 'टीवी पर इसका सेटिंग्स पेज खोलें'
'act.cleardata' = 'इसका सारा डेटा मिटाएँ (वापस नहीं होगा)'
'app.disabled' = 'बंद किया गया (पूर्ववत: मुख्य मेनू 9)।'
'app.enabled' = 'चालू किया गया।'
'app.removed' = 'इस उपयोगकर्ता के लिए हटाया गया (पूर्ववत: मुख्य मेनू 9)।'
'app.restored' = 'फिर से इंस्टॉल किया गया।'
'app.uninstalled' = 'अनइंस्टॉल किया गया।'
'app.tryremove' = 'इसकी जगह "उपयोगकर्ता के लिए हटाएँ" आज़माएँ (यह भी वापस हो सकता है)?'
'app.backupapk' = 'पहले इसके APK की कॉपी रखें (ताकि पूर्ववत इसे फिर इंस्टॉल कर सके)?'
'app.nolaunch' = 'इस ऐप की कोई स्क्रीन टीवी पर नहीं खुलती।'
'app.opened' = 'टीवी पर खोला गया।'
'app.stopped' = 'रोका गया।'
'app.settingsopen' = 'इसका सेटिंग्स पेज टीवी पर खुला है।'
'app.clearwarn' = 'इससे ऐप का डेटा, लॉगिन और सेटिंग्स हमेशा के लिए मिट जाएँगे। वापस नहीं हो सकता।'
'app.cleared' = 'डेटा मिटाया गया।'
'home.iscurrent' = 'यह ऐप मौजूदा होम स्क्रीन है। दूसरी होम स्क्रीन के बिना इसे बंद करने पर टीवी पर कोई होम स्क्रीन नहीं रहेगी (आपात विकल्प से ठीक करें)।'
'backup.title' = 'बैकअप'
'backup.explain' = 'पूरी ऐप सूची (चालू / बंद) और सभी Android सेटिंग्स इस PC पर backups\<डिवाइस>\<तारीख और समय> में सहेजता है। मुख्य मेनू 0 हर ऐप को यहाँ सहेजी गई स्थिति में लौटा सकता है।'
'backup.saved' = '{0} सहेजा'
'backup.askapk' = 'आपके इंस्टॉल किए ऐप की APK फ़ाइलें भी कॉपी करें? (समय लग सकता है)'
'backup.apkok' = '{1} में से {0} APK फ़ाइलें सहेजी गईं'
'backup.apkfail' = '{0} का APK कॉपी नहीं हो सका।'
'backup.done' = 'बैकअप यहाँ सहेजा गया: {0}'
'scan.title' = 'एडवेयर, मैलवेयर और फ़ालतू ऐप की जाँच'
'scan.reading' = 'ऐप सूची पढ़ रहे हैं...'
'scan.noread' = 'ऐप सूची नहीं पढ़ी जा सकी।'
'scan.checksec' = 'सुरक्षा जाँच चल रही है...'
'scan.summary' = 'ऐप: {0}।  ज्ञात एडवेयर / फ़ालतू ऐप: {1}।  सुरक्षा चेतावनियाँ: {2}।  संदिग्ध नाम: {3}।'
'scan.sechead' = 'सुरक्षा जाँच:'
'scan.secfinding' = 'सुरक्षा चेतावनी'
'scan.unrecognised' = 'अज्ञात'
'scan.unrec.info' = 'इस प्रोग्राम की सूचियों में नहीं है। नाम से विज्ञापन, ट्रैकिंग या सुझाव लगता है - पक्का होने पर ही बंद करें।'
'scan.unrec.lose' = 'अज्ञात - शायद कुछ नहीं, शायद निर्माता की कोई सुविधा।'
'scan.nothing' = 'संभालने के लिए कुछ भी सक्रिय नहीं बचा।'
'scan.review' = '{0} सक्रिय आइटम अभी एक-एक करके देखें?'
'scan.keys' = 'D = बंद करें (सुझावित; डिवाइस पर रहता है पर कभी नहीं चलता), R = उपयोगकर्ता के लिए हटाएँ (वापस हो सकता है), U = पूरी तरह अनइंस्टॉल (आपके इंस्टॉल किए ऐप), Enter = छोड़ें, Q = रोकें।'
'scan.notfactory' = 'अलग से इंस्टॉल किया गया - फ़ैक्टरी सॉफ़्टवेयर का हिस्सा नहीं।'
'scan.done' = 'जाँच पूरी हुई।'
'scan.updatenote' = 'बड़े फ़र्मवेयर अपडेट कभी-कभी बंद किए ऐप फिर चालू कर देते हैं - अपडेट के बाद फिर से जाँचें।'
'sec.fakesys' = '{0}: Android / Google सिस्टम घटक जैसा नाम, पर अलग से इंस्टॉल - मैलवेयर का आम छलावा।'
'sec.access' = '{0} के पास एक्सेसिबिलिटी अनुमति है: यह स्क्रीन पर सब कुछ पढ़ और बटन दबा सकता है। आपके चुने लॉन्चर / बटन रीमैपर के लिए ठीक है।'
'sec.notif' = '{0} सभी सूचनाएँ पढ़ सकता है।'
'sec.admin' = '{0} डिवाइस एडमिन है (डिवाइस लॉक कर सकता है और अनइंस्टॉल रोक सकता है)।'
'sec.overlay' = '{0} दूसरे ऐप के ऊपर दिख सकता है (पॉप-अप विज्ञापनों का आम तरीका)।'
'sec.installer' = '{0} को दूसरे ऐप इंस्टॉल करने की अनुमति है।'
'sec.sideload' = '{0} ऐप स्टोर के बाहर से इंस्टॉल किया गया।'
'sec.vo1d' = 'सिस्टम पार्टिशन में टीवी बॉक्स मैलवेयर Android.Vo1d की फ़ाइलें मिलीं। ऐप बंद करने से यह नहीं हटेगा - निर्माता का आधिकारिक फ़र्मवेयर डालें।'
'sec.root' = 'डिवाइस रूट है ("su" मौजूद है)। ठीक तभी जब आपने खुद किया हो।'
'list.title' = 'इंस्टॉल ऐप'
'list.reading' = 'सभी इंस्टॉल ऐप पढ़ रहे हैं (कुछ सेकंड)...'
'list.legend' = 'ON / OFF / DEL = स्थिति।  SYS = फ़ैक्टरी ऐप, SYS+ = अपडेट हुआ फ़ैक्टरी ऐप, USER = बाद में इंस्टॉल।  पीला = एडवेयर/फ़ालतू, लाल = संदिग्ध।'
'list.status' = '{1} में से {0} ऐप दिख रहे हैं ({2})। {3} का विवरण ज्ञात है।'
'list.textfilter' = 'टेक्स्ट फ़िल्टर: "{0}"'
'list.f.USER' = 'आपके इंस्टॉल किए + चिह्नित'
'list.f.ALL' = 'सभी ऐप'
'list.f.SYS' = 'फ़ैक्टरी ऐप'
'list.f.OFF' = 'बंद / हटाए गए'
'list.find' = 'टेक्स्ट खोजें'
'list.export' = 'CSV में निर्यात करें'
'list.refresh' = 'ताज़ा करें'
'list.prompt' = 'विवरण/काम के लिए ऐप संख्या, या एक अक्षर'
'list.findprompt' = 'खोजने का टेक्स्ट (Enter = साफ़ करें)'
'list.nodesc' = 'इस पैकेज का कोई विवरण ज्ञात नहीं।'
'list.essential' = 'यह ज़रूरी सिस्टम घटक है। इसे बदलने से डिवाइस खराब हो सकता है।'
'cat.launchers' = 'होम स्क्रीन (लॉन्चर)'
'cat.vpn' = 'VPN / प्रॉक्सी'
'cat.browsers' = 'ब्राउज़र'
'cat.media' = 'वीडियो और मीडिया'
'cat.tools' = 'टूल'
'inst.title' = 'उपयोगी ऐप इंस्टॉल करें'
'inst.explain' = 'यह PC हर ऐप को उसके आधिकारिक स्रोत (डेवलपर का GitHub, F-Droid या आधिकारिक साइट) से डाउनलोड करके सीधे डिवाइस पर इंस्टॉल करता है। Play Store या Google खाते की ज़रूरत नहीं। ये ऐप Play Store से अपडेट नहीं होते - अपडेट के लिए यह विकल्प फिर चलाएँ।'
'inst.prompt' = 'इंस्टॉल करने की संख्या (जैसे 2 या 2,7,9), B = वापस'
'inst.skiptok' = '"{0}" छोड़ा गया'
'inst.already' = 'पहले से इंस्टॉल ({0})।'
'inst.update' = 'नवीनतम संस्करण डाउनलोड करके फिर इंस्टॉल करें (अपडेट)?'
'inst.abi' = 'प्रोसेसर प्रकार: {0}'
'inst.fdroid' = 'F-Droid: संस्करण {0}'
'inst.fdroidnone' = 'F-Droid पर इस प्रोसेसर के लिए बिल्ड नहीं है।'
'inst.ghrelease' = 'GitHub रिलीज़ {0}, फ़ाइल {1}'
'inst.noapkasset' = 'नवीनतम GitHub रिलीज़ ({0}) में APK फ़ाइल नहीं है।'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'डाउनलोड नहीं मिला:'
'inst.downloading' = '{0} डाउनलोड हो रहा है'
'inst.toosmall' = 'डाउनलोड की गई फ़ाइल बहुत छोटी है - यह ऐप नहीं है।'
'inst.saved' = 'सहेजा {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'डिवाइस पर इंस्टॉल हो रहा है...'
'inst.failed' = 'इंस्टॉल विफल:'
'inst.ok' = 'इंस्टॉल हुआ: {0}'
'inst.okupdate' = 'इंस्टॉल हुआ (मौजूदा ऐप अपडेट हुआ)।'
'inst.updatenote' = 'बाद में अपडेट करने के लिए यह विकल्प फिर चलाएँ (सेटिंग्स बनी रहती हैं)।'
'inst.opennow' = 'अभी डिवाइस पर खोलें?'
'inst.tryplay' = 'इसकी जगह डिवाइस पर Play Store पेज खोलें?'
'inst.playopen' = 'डिवाइस पर Play Store पेज खुला है।'
'inst.e.sig' = 'दूसरे स्रोत (जैसे Play Store) की कॉपी अलग हस्ताक्षर के साथ इंस्टॉल है। पहले उसे अनइंस्टॉल करें।'
'inst.e.abi' = 'यह फ़ाइल दूसरे प्रकार के प्रोसेसर के लिए है।'
'inst.e.sdk' = 'ऐप को डिवाइस से नया Android चाहिए।'
'inst.e.space' = 'पर्याप्त खाली जगह नहीं। ट्वीक > कैश साफ़ करें आज़माएँ, या ऐप अनइंस्टॉल करें।'
'inst.e.downgrade' = 'नया संस्करण पहले से इंस्टॉल है।'
'inst.e.parse' = 'फ़ाइल मान्य ऐप नहीं है, खराब है, या ऐसा पैकेज है जिसे .apks / .xapk के रूप में इंस्टॉल करना होता है।'
'apk.title' = 'इस PC से ऐप फ़ाइल इंस्टॉल करें'
'apk.warn' = 'सिर्फ़ आधिकारिक साइट या डेवलपर के GitHub की फ़ाइलें इंस्टॉल करें। किसी भी डाउनलोड साइट के APK एडवेयर का मुख्य स्रोत हैं। समर्थित: .apk (एक या कई हिस्से साथ में), .apks और .xapk पैकेज।'
'apk.dialog' = 'इंस्टॉल करने के लिए ऐप फ़ाइल चुनें'
'apk.typepath' = 'विंडो में कोई फ़ाइल नहीं चुनी - आप फ़ाइल को इस विंडो में पेस्ट या खींचकर भी डाल सकते हैं।'
'apk.path' = 'फ़ाइल का पथ (कई: "पथ1" "पथ2")'
'apk.notfound' = 'फ़ाइल नहीं मिली: {0}'
'apk.apkm' = '.apkm फ़ाइलें APKMirror द्वारा एन्क्रिप्ट होती हैं और सीधे इंस्टॉल नहीं होतीं - .apk या .apks संस्करण डाउनलोड करें।'
'apk.confirm' = 'अभी इंस्टॉल करें?'
'apk.multi' = 'कई .apk फ़ाइलें: एक ही स्प्लिट ऐप के रूप में साथ इंस्टॉल हो रही हैं।'
'apk.bundleparts' = 'पैकेज खुला: इस डिवाइस के लिए सही {0} हिस्से इंस्टॉल हो रहे हैं।'
'apk.emptybundle' = 'पैकेज में कोई ऐप फ़ाइल नहीं।'
'apk.bundlefail' = 'पैकेज नहीं खुल सका:'
'apk.obb' = 'अतिरिक्त गेम डेटा (OBB) कॉपी किया गया।'
'home.title' = 'होम स्क्रीन (लॉन्चर)'
'home.explain' = 'विज्ञापन-रहित होम स्क्रीन चुनें। प्रोग्राम इसे इस PC पर डाउनलोड करके इंस्टॉल करता है, होम बटन से इसे खुलवाता है और - अगर मूल होम स्क्रीन होम बटन नहीं छोड़ती - मूल को बंद कर सकता है (मेमोरी बचती है, अपने-आप सुरक्षा जाँच के साथ)।'
'home.current' = 'मौजूदा होम स्क्रीन: {0}'
'home.currentmark' = 'मौजूदा होम'
'home.nohome' = 'आपात विकल्प - असली होम स्क्रीन नहीं!'
'home.otherinstalled' = 'इस टीवी पर इंस्टॉल दूसरा होम स्क्रीन ऐप।'
'home.stockdisabled' = 'बंद की गई मूल होम स्क्रीन: {0}'
'home.menu.disablestock' = 'मूल होम स्क्रीन अभी बंद करें (मौजूदा लॉन्चर रहेगा)'
'home.menu.restore' = 'मूल होम स्क्रीन फिर चालू करें'
'home.needother' = 'पहले कोई दूसरा लॉन्चर सेट करें (सूची से चुनें)।'
'home.installing' = '{0} इंस्टॉल हो रहा है...'
'home.notinstalled' = 'लॉन्चर इंस्टॉल नहीं हो सका।'
'home.openonce' = 'पहला सेटअप पूरा करने के लिए एक बार खोल रहे हैं (टीवी पर अनुरोध स्वीकार करें)...'
'home.setting' = 'डिफ़ॉल्ट होम स्क्रीन के रूप में सेट कर रहे हैं...'
'home.isdefault' = '{0} अब डिफ़ॉल्ट होम ऐप है।'
'home.rejected' = 'सिस्टम ने दूसरा डिफ़ॉल्ट होम ऐप स्वीकार नहीं किया (Google TV पर सामान्य)।'
'home.testing' = 'जाँच: टीवी का होम बटन दबा रहे हैं...'
'home.works' = 'होम बटन नई होम स्क्रीन खोलता है।'
'home.stillopens' = 'होम बटन अब भी यह खोलता है: {0}'
'home.offerstock' = 'मूल होम स्क्रीन अब भी इंस्टॉल है और पृष्ठभूमि में चलती है। इसे बंद करने से मेमोरी खाली होती है और इसके विज्ञापन / सुझाव लोड नहीं होते।'
'home.disablestock.q' = 'मूल होम स्क्रीन भी बंद करें?'
'home.options' = 'मूल होम स्क्रीन होम बटन नहीं छोड़ रही। ठीक करने का तरीका चुनें:'
'home.opt.disable' = 'मूल होम स्क्रीन बंद करें (सबसे भरोसेमंद, मेमोरी खाली; अपने-आप जाँच)'
'home.opt.override' = 'मूल रखें और नए लॉन्चर को होम बटन पकड़ने दें (एक्सेसिबिलिटी सेवा)'
'home.opt.leave' = 'जैसा है वैसा छोड़ें'
'home.override.on' = 'होम बटन सेवा चालू की गई।'
'home.override.projectivy' = 'Projectivy में: सेटिंग्स > सामान्य > "Override current launcher" चालू होना चाहिए।'
'home.override.tvlauncher' = 'TV Launcher की सेटिंग्स में "Home key override" चालू करें।'
'home.override.manual' = 'लॉन्चर की सेटिंग्स खोलें, होम बटन पकड़ना चालू करें, फिर होम दबाएँ।'
'home.override.none' = '{0} में होम बटन सेवा नहीं है - विकल्प 1 इस्तेमाल करें।'
'home.notahome' = '{0} होम स्क्रीन ऐप नहीं है।'
'home.nostock' = 'कोई मूल होम स्क्रीन चालू नहीं।'
'home.disablestock.title' = 'मूल होम स्क्रीन बंद करें'
'home.stocklist' = 'बंद होगा: {0}'
'home.disablestock.warn' = 'मूल स्क्रीन के सुझाव, विज्ञापन और निर्माता के शॉर्टकट चले जाएँगे (Google TV पर प्रोफ़ाइल चुनना और "आपके लिए" टैब भी)। ऐप, Play Store, इनपुट और वॉइस सर्च चलते रहेंगे। इसके बाद सेटिंग्स नए लॉन्चर से खोलनी होंगी।'
'home.settingsvisible' = 'टीवी की सेटिंग्स ऐप सूची में हैं, नया लॉन्चर उन्हें खोल सकता है।'
'home.settingshidden' = 'टीवी की सेटिंग्स ऐप सूची में नहीं हैं। अपने सेटिंग्स बटन वाला लॉन्चर इस्तेमाल करें (Projectivy में है), या मुख्य मेनू E > सेटिंग्स खोलें।'
'home.emergencynote' = 'अगर कुछ गड़बड़ हो: मुख्य मेनू [E] आपात स्थिति मूल होम स्क्रीन फिर चालू करता है।'
'home.disablestock.confirm' = 'अभी बंद करें?'
'home.stockoff' = 'मूल होम स्क्रीन बंद की गई ({0} ऐप)। नया लॉन्चर अब आपकी होम स्क्रीन है।'
'home.safety' = 'सुरक्षा जाँच विफल: नए लॉन्चर ने काम नहीं संभाला। मूल होम स्क्रीन फिर चालू कर रहे हैं...'
'home.restoredstock' = 'मूल होम स्क्रीन वापस आ गई।'
'emerg.title' = 'आपात स्थिति - होम स्क्रीन नहीं / सेटिंग्स नहीं'
'emerg.explain' = 'तब इस्तेमाल करें जब टीवी काली स्क्रीन या "कोई होम ऐप नहीं" दिखाए, या सेटिंग्स न खुलें (जैसे मूल लॉन्चर हाथ से बंद करने के बाद)।'
'emerg.noconn' = 'जुड़ा नहीं है। राउटर की डिवाइस सूची में टीवी का IP ढूँढें और "टीवी का IP पता लिखें" इस्तेमाल करें। अगर "वायरलेस डीबगिंग" इस्तेमाल किया था, तो नेटवर्क खोज इस्तेमाल करें (यह रैंडम पोर्ट ढूँढता है)। बिना कनेक्शन: रिमोट का सेटिंग्स / गियर बटन, सोर्स बटन का पैनल दबाएँ, या असिस्टेंट से "सेटिंग्स खोलो" कहें, फिर सेटिंग्स > ऐप > सभी ऐप देखें > सिस्टम ऐप दिखाएँ > आपका होम ऐप > चालू करें।'
'emerg.opt.home' = 'मूल होम स्क्रीन फिर चालू करें और होम बटन ठीक करें'
'emerg.opt.settings' = 'अभी स्क्रीन पर सेटिंग्स खोलें'
'emerg.opt.undoall' = 'इस प्रोग्राम के बदलाव पूर्ववत करें'
'emerg.enabled' = 'फिर चालू किया: {0}'
'emerg.result' = '{0} मूल ऐप फिर चालू किए। स्क्रीन पर अब: {1}'
'emerg.settingsopen' = 'सेटिंग्स अब टीवी पर खुली होनी चाहिए।'
'tw.title' = 'ट्वीक'
'tw.dns' = 'निजी DNS से पूरे डिवाइस पर विज्ञापन रोकें'
'tw.cec' = 'HDMI-CEC: दूसरे डिवाइस को टीवी चालू करने से रोकें'
'tw.anim' = 'एनिमेशन की गति (तेज़ मेनू)'
'tw.cache' = 'सभी ऐप का कैश साफ़ करें (जगह खाली होती है, सुरक्षित)'
'tw.privacy' = 'गोपनीयता सेटिंग्स चेकलिस्ट'
'tw.anim.off' = 'बंद'
'tw.anim.normal' = 'सामान्य'
'tw.anim.done' = '3 में से {0} एनिमेशन सेटिंग्स बदलीं।'
'tw.cache.done' = 'ऐप कैश साफ़ किए गए।'
'dns.old' = 'निजी DNS के लिए Android 9 या नया चाहिए।'
'dns.current' = 'अभी: मोड={0}, सर्वर={1}'
'dns.explain' = 'निजी DNS पूरे डिवाइस के वेब पते एक फ़िल्टर सर्वर से हल करवाता है जो विज्ञापन और ट्रैकिंग डोमेन रोकता है - हर ऐप में। वीडियो वाले सर्वर से ही आने वाले विज्ञापन (YouTube) नहीं रुकते। अगर कुछ काम करना बंद करे, तो "बंद" चुनें।'
'dns.adguard' = 'विज्ञापन और ट्रैकर रोकता है'
'dns.mullvad' = 'विज्ञापन और ट्रैकर रोकता है'
'dns.custom' = 'अपना DNS-over-TLS होस्टनेम'
'dns.off' = 'बंद (सामान्य DNS)'
'dns.hostprompt' = 'होस्टनेम (जैसे dns.example.com)'
'dns.badhost' = 'यह मान्य होस्टनेम नहीं है।'
'dns.ok' = 'निजी DNS {0} पर सेट किया।'
'dns.fail' = 'डिवाइस ने सेटिंग स्वीकार नहीं की।'
'dns.offok' = 'निजी DNS बंद किया।'
'cec.state' = 'CEC चालू: {0}  HDMI कमांड से चालू होना: {1}  (वैश्विक सेटिंग्स: {2} / {3})'
'cec.explain' = 'कंसोल, साउंडबार, रिसीवर और कुछ PC ऐसे HDMI-CEC कमांड भेजते हैं जो टीवी चालू कर देते हैं। निर्माताओं का इसके लिए अपना मेनू हो सकता है (T-Link, Bravia Sync, Anynet+...) - उसे भी देखें।'
'cec.nowake' = 'CEC रखें, पर डिवाइस को टीवी चालू करने से रोकें'
'cec.off' = 'HDMI-CEC पूरी तरह बंद करें'
'cec.on' = 'HDMI-CEC फिर पूरी तरह चालू करें'
'cec.done' = 'हो गया।'
'cec.fail' = 'यह टीवी PC से यह बदलाव नहीं करने देता - इसका अपना मेनू इस्तेमाल करें।'
'priv.1' = '1. सेटिंग्स > गोपनीयता > विज्ञापन: विज्ञापन ID मिटाएँ या रीसेट करें और व्यक्तिगत विज्ञापन मना करें।'
'priv.2' = '2. सेटिंग्स > गोपनीयता > उपयोग और निदान: बंद करें।'
'priv.3' = '3. सेटिंग्स > गोपनीयता > स्थान: ज़रूरत न हो तो बंद करें।'
'priv.4' = '4. निर्माता के गोपनीयता मेनू (अक्सर सेटिंग्स > गोपनीयता, सिस्टम या "उपयोगकर्ता अनुबंध" में): "देखने की जानकारी", ACR / सामग्री पहचान और "अनुभव सुधार" कार्यक्रमों की सहमति वापस लें।'
'priv.5' = '5. Google TV: सेटिंग्स > खाते > आपका खाता > "सिर्फ़ ऐप मोड" सभी सुझाव पंक्तियाँ हटा देता है।'
'priv.6' = '6. सेटिंग्स > ऐप > सुरक्षा > अज्ञात स्रोत: ज़रूरत न हो तो किसी ऐप को दूसरे ऐप इंस्टॉल करने की अनुमति न दें।'
'undo.title' = 'बदलाव पूर्ववत करें'
'undo.none' = 'इस डिवाइस के लिए पूर्ववत करने को कुछ नहीं।'
'undo.all' = 'सब पूर्ववत करें'
'undo.one' = 'एक-एक करके'
'undo.pick' = 'संख्याएँ चुनें'
'undo.pickprompt' = 'पूर्ववत करने की संख्याएँ (जैसे 1,3)'
'undo.ask' = '{0} {1} पूर्ववत करें?'
'undo.done' = 'पूर्ववत: {0} {1}'
'undo.fail' = 'पूर्ववत नहीं हो सका: {0} {1}'
'undo.noapk' = '{0} का APK बैकअप नहीं - इसे इसके स्रोत से फिर इंस्टॉल करें (ऐप इंस्टॉल मेनू या Play Store)।'
'undo.restartnote' = 'कुछ बदलाव रीस्टार्ट के बाद ही पूरी तरह लागू होते हैं।'
'restore.title' = 'बैकअप से ऐप की स्थिति वापस लाएँ'
'restore.none' = 'कोई बैकअप नहीं मिला।'
'restore.pick' = 'बैकअप संख्या (Enter = रद्द)'
'restore.nothing' = 'बैकअप के समय चालू सभी ऐप अब भी चालू हैं।'
'restore.count' = 'बैकअप के समय चालू {0} ऐप अब चालू नहीं हैं:'
'restore.confirm' = 'सभी फिर चालू करें?'
'con.title' = 'ADB कमांड कंसोल'
'con.warn' = 'चेतावनी: यहाँ लिखे कमांड बिना किसी सुरक्षा के सीधे डिवाइस पर जाते हैं। कुछ (uninstall, clear, settings put, rm, wipe...) वापस न होने वाले हो सकते हैं या डिवाइस बेकार कर सकते हैं, और ये पूर्ववत के लिए दर्ज नहीं होते। सिर्फ़ वही कमांड चलाएँ जो आप समझते हैं।'
'con.help' = 'adb कमांड लिखें (जैसे "shell pm list packages", "reboot") या सीधे डिवाइस का शेल कमांड (जैसे "pm list packages -d", "dumpsys battery")। "adb" और डिवाइस अपने-आप जुड़ते हैं। Esc चलता कमांड रोकता है (जैसे logcat)। बाहर निकलने के लिए exit लिखें।'
'con.accept' = 'मैं समझ गया - कंसोल खोलें?'
'con.nointeractive' = 'यहाँ इंटरैक्टिव शेल समर्थित नहीं - कमांड सीधे लिखें।'
'con.nos' = 'डिवाइस अपने-आप चुना जाता है - "-s" न लिखें।'
'con.danger' = 'यह कमांड डिवाइस पर चीज़ें बदल या मिटा सकता है और वापस न हो सकता है।'
'con.runanyway' = 'फिर भी चलाएँ?'
'con.stopped' = 'रोका गया।'
'main.files' = 'इस PC से टीवी के डाउनलोड फ़ोल्डर में फ़ाइलें भेजें'
'files.title' = 'टीवी पर फ़ाइलें भेजें'
'files.explain' = 'इस PC की फ़ाइलें या पूरे फ़ोल्डर डिवाइस के डाउनलोड फ़ोल्डर (/sdcard/Download) में कॉपी करता है। वीडियो, संगीत, फ़ोटो, APK, दस्तावेज़ - कोई भी फ़ाइल। इन्हें फ़ाइल मैनेजर (जैसे Material Files) या VLC, Kodi जैसे प्लेयर से खोलें।'
'files.pickfiles' = 'फ़ाइलें चुनें'
'files.pickfolder' = 'पूरा फ़ोल्डर चुनें'
'files.show' = 'टीवी के डाउनलोड फ़ोल्डर की सामग्री दिखाएँ'
'files.dialog' = 'भेजने के लिए फ़ाइलें चुनें'
'files.folderdialog' = 'भेजने के लिए फ़ोल्डर चुनें'
'files.space' = 'टीवी पर खाली जगह: {0} GB। भेजना है: {1} MB।'
'files.nospace' = 'शायद टीवी पर पर्याप्त खाली जगह नहीं है।'
'files.esc' = 'बड़ी फ़ाइलों में समय लग सकता है। Esc मौजूदा फ़ाइल रद्द करता है।'
'files.sending' = '{0} भेज रहे हैं ...'
'files.ok' = 'भेजा: {0}'
'files.fail' = 'नहीं भेज सके: {0}'
'files.done' = '{0} आइटम अब टीवी पर {1} में हैं।'
'files.where' = 'टीवी पर: फ़ाइल मैनेजर ("उपयोगी ऐप इंस्टॉल करें" में Material Files) या VLC / Kodi खोलें और Download में जाएँ।'
'files.listing' = 'टीवी पर {0} की सामग्री:'
'cat.games' = 'गेम और गेम स्ट्रीमिंग'
'inst.matvt.setup' = 'MATVT सेट कर रहे हैं: पहले दूसरे ऐप के ऊपर दिखने की अनुमति, फिर इसकी सेवा चालू...'
'inst.matvt.ok' = 'MATVT तैयार है। रिमोट का Info बटन (या आपकी सेट की गई कुंजी) पॉइंटर दिखाता / छिपाता है। अगर रिमोट काम करना बंद करे, तो ATools > पूर्ववत इस्तेमाल करें, या USB माउस लगाकर सेटिंग्स > एक्सेसिबिलिटी में MATVT बंद करें।'
'inst.matvt.fail' = 'MATVT सेटअप अपने-आप पूरा नहीं हो सका। टीवी पर: पहले सेटिंग्स > ऐप > विशेष ऐप एक्सेस > दूसरे ऐप के ऊपर दिखाएँ > MATVT: अनुमति दें; उसके बाद ही सेटिंग्स > एक्सेसिबिलिटी > MATVT: चालू करें।'
'dev.title' = 'आप किस तरह के डिवाइस के साथ काम कर रहे हैं?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV बॉक्स...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind और Alice वाले अन्य TV)'
'dev.salute' = 'Salute TV - Sber  (StarOS TV, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, Fire TV Edition TV)'
'dev.phone' = 'Android स्मार्टफ़ोन या टैबलेट  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'अन्य TV सिस्टम (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - क्या किया जा सकता है'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android फ़ोन / टैबलेट'
'dev.detected' = 'जुड़ा हुआ डिवाइस ऐसा लगता है: {0}।'
'dev.switch' = 'इस डिवाइस प्रकार पर जाएँ (सुझावित)?'
'main.devtype' = 'डिवाइस प्रकार: {0}'
'main.changedev' = 'डिवाइस प्रकार बदलें'
'other.title' = 'अन्य TV सिस्टम'
'other.why' = 'Samsung Tizen, LG webOS, Roku और Hisense VIDAA अपने ऐप कंप्यूटर से संभालने नहीं देते (ADB नहीं)। इनके डेवलपर टूल को निर्माता खाता चाहिए और ये सिस्टम ऐप हटा या बंद नहीं कर सकते - इसलिए ATools इन्हें साफ़ नहीं कर सकता। पर आप इनके मेनू में ट्रैकिंग और विज्ञापन बंद कर सकते हैं (नाम मॉडल और साल के अनुसार बदलते हैं):'
'other.tizen' = 'Samsung (Tizen): सेटिंग्स > सहायता (या सामान्य और गोपनीयता) > नियम और गोपनीयता: देखने की जानकारी सेवाएँ, रुचि-आधारित विज्ञापन और आवाज़ पहचान सेवाएँ बंद करें।'
'other.webos' = 'LG (webOS): सेटिंग्स > सभी सेटिंग्स > सामान्य > सिस्टम > अतिरिक्त सेटिंग्स: Live Plus और होम प्रमोशन बंद करें। उपयोगकर्ता अनुबंधों में देखने की जानकारी, आवाज़ जानकारी और रुचि-आधारित विज्ञापन की सहमति वापस लें।'
'other.roku' = 'Roku: सेटिंग्स > गोपनीयता > स्मार्ट TV अनुभव: "TV इनपुट की जानकारी इस्तेमाल करें" बंद करें। सेटिंग्स > गोपनीयता > विज्ञापन: "विज्ञापन ट्रैकिंग सीमित करें" चालू करें।'
'other.vidaa' = 'Hisense (VIDAA): सेटिंग्स > सिस्टम / सहायता > गोपनीयता: देखने की जानकारी (स्मार्ट कंटेंट / ACR) और विज्ञापन वैयक्तिकरण बंद करें।'
'other.router' = 'इन TV के लिए सबसे अच्छा विज्ञापन-रोधी: राउटर का DNS AdGuard DNS (94.140.14.14 और 94.140.15.15) जैसे विज्ञापन-रोधी DNS पर सेट करें, या Pi-hole / AdGuard Home इस्तेमाल करें। इससे घर के सभी डिवाइस पर विज्ञापन और ट्रैकिंग रुकती है।'
'other.android' = 'अगर आपका TV असल में Android TV / Google TV, YaOS, Salute TV या Fire OS पर चलता है, तो वह प्रकार चुनें - ATools की हर सुविधा काम करेगी।'
'help.phone.1' = 'सेटिंग्स > फ़ोन के बारे में: "बिल्ड नंबर" पर 7 बार टैप करें जब तक यह न कहे कि आप डेवलपर हैं (Xiaomi: "MIUI संस्करण" / "OS संस्करण"; Samsung: फ़ोन के बारे में > सॉफ़्टवेयर जानकारी > बिल्ड नंबर)।'
'help.phone.2' = 'सेटिंग्स > सिस्टम > डेवलपर विकल्प (Xiaomi: अतिरिक्त सेटिंग्स > डेवलपर विकल्प): "USB डीबगिंग" चालू करें। Xiaomi पर ऐप इंस्टॉल करने के लिए "USB डीबगिंग (सुरक्षा सेटिंग्स)" और "USB से इंस्टॉल करें" भी चाहिए (Mi खाता और SIM कार्ड ज़रूरी)।'
'help.phone.3' = 'फ़ोन को USB केबल से जोड़ें (पूछे तो "फ़ाइल ट्रांसफ़र" चुनें) और विकल्प [4] USB इस्तेमाल करें। या "वायरलेस डीबगिंग" (Android 11+) विकल्प [3] से - फ़ोन और PC एक ही Wi-Fi पर।'
'help.phone.4' = 'फ़ोन पर "USB डीबगिंग की अनुमति दें?" स्वीकार करें और "इस कंप्यूटर से हमेशा अनुमति दें" चुनें।'
'help.phone.5' = 'अगर Windows फ़ोन नहीं देखता: दूसरी केबल / USB पोर्ट आज़माएँ; Samsung के लिए Samsung USB ड्राइवर, दूसरे ब्रांड के लिए Google USB ड्राइवर चाहिए हो सकता है।'
'help.yaos.1' = 'सेटिंग्स > डिवाइस > जानकारी (नाम बदल सकते हैं): डेवलपर विकल्प खोलने के लिए बिल्ड नंबर पर 7 बार OK दबाएँ, फिर "USB डीबगिंग" / "ADB" चालू करें।'
'help.yaos.2' = '2025+ फ़र्मवेयर में यह स्विच अक्सर नहीं होता। कई YaOS TV (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) इंजीनियरिंग मेनू वाले CVTE बोर्ड इस्तेमाल करते हैं: Menu बटन वाले IR रिमोट से Menu ~1 सेकंड दबाए रखें, छोड़ें, बाएँ ऊपर बाएँ ऊपर दबाएँ, फिर वापस (दूसरे कोड: Menu 1 1 4 7, या सोर्स 2 5 8 0)। फिर DEBUG > ADB ENABLE > On।'
'help.yaos.3' = 'खतरा: इंजीनियरिंग मेनू में और कुछ न छेड़ें - Panel Type, LVDS, Shipping / Board Init और Aging mode तस्वीर हमेशा के लिए खराब कर सकते हैं।'
'help.yaos.4' = 'ADB चालू करने के बाद TV का प्लग ~10 सेकंड निकालें। सदस्यता / किस्तों पर खरीदे TV पूरी रकम चुकाने तक ऐप इंस्टॉल रोकते हैं।'
'help.yaos.5' = 'नेटवर्क सेटिंग्स या राउटर में TV का IP ढूँढें, फिर [1] या [2] से जुड़ें। नोट: YaOS बंद किए ऐप देर से सहेजता है - प्लग निकालने की जगह ATools का रीस्टार्ट इस्तेमाल करें (यह इंतज़ार करता है)।'
'help.salute.1' = 'StarOS 1.71+: सेटिंग्स > जानकारी से डिवाइस ID कॉपी करें, उसी Sber ID से developers.sber.ru/studio पर लॉगिन करें, "मेरे डिवाइस" में डिवाइस जोड़ें, वहाँ ADB चालू करें और TV रीस्टार्ट करें।'
'help.salute.2' = 'Android 13 पर SberBox / StarOS: बिल्ड नंबर पर 7 बार टैप करें, फिर Wi-Fi डीबगिंग चालू करें। पोर्ट 5555 हर रीस्टार्ट पर बंद होता है - हर बार फिर चालू करें।'
'help.salute.3' = 'Salute TV की होम स्क्रीन कभी बंद नहीं करनी चाहिए (अंतहीन रिकवरी लूप)। ATools इसे सिर्फ़ लॉन्चर की होम बटन सेवा से बदलता है।'
'help.fire.1' = 'सेटिंग्स > My Fire TV > जानकारी: डिवाइस के नाम पर 7 बार OK दबाएँ जब तक यह न कहे कि आप डेवलपर हैं।'
'help.fire.2' = 'सेटिंग्स > My Fire TV > डेवलपर विकल्प: "ADB डीबगिंग" चालू करें।'
'help.fire.3' = 'IP पता: सेटिंग्स > My Fire TV > जानकारी > नेटवर्क। Fire OS Amazon की होम स्क्रीन बंद नहीं करने देता; ATools लॉन्चर की होम बटन सेवा इस्तेमाल करता है।'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: सेटिंग्स > पासवर्ड और सुरक्षा > अधिकार और निरसन: "msa" का अधिकार हटाएँ। सेटिंग्स > पासवर्ड और सुरक्षा > गोपनीयता > विज्ञापन सेवाएँ: व्यक्तिगत विज्ञापन बंद करें। फ़ाइल मैनेजर, सुरक्षा, संगीत, वीडियो, थीम, डाउनलोड और क्लीनर की सेटिंग्स खोलकर "सुझाव पाएँ" बंद करें।'
'privp.samsung' = 'Samsung: सेटिंग्स > गोपनीयता > कस्टमाइज़ेशन सेवा: बंद। सेटिंग्स > गोपनीयता > अन्य गोपनीयता सेटिंग्स > विज्ञापन: विज्ञापन ID मिटाएँ। होम स्क्रीन पर देर तक दबाएँ > दाएँ स्वाइप करें: Samsung Free बंद करें। Galaxy Store और Samsung ऐप में मार्केटिंग सूचनाएँ बंद करें।'
'privp.oppo' = 'OPPO / Realme / OnePlus: फ़ाइल मैनेजर, संगीत, वीडियो, थीम स्टोर, App Market और ब्राउज़र की सेटिंग्स में "सुझाव पाएँ" / "सामग्री सुझाव" बंद करें; सेटिंग्स > गोपनीयता > विज्ञापन: बंद।'
'privp.vivo' = 'Vivo: i Manager, V-Appstore और ब्राउज़र सेटिंग्स में सुझाव बंद करें; सेटिंग्स > सुरक्षा और गोपनीयता > विज्ञापन: बंद।'
'privp.transsion' = 'Tecno / Infinix / itel: Phone Master, Palm Store और Phoenix में सूचनाएँ और सुझाव बंद करें। Transsion की सिस्टम टेलीमेट्री *.shalltry.com और *.transsion-os.com पर जाती है - इन डोमेन को RethinkDNS (अपनी ब्लॉक सूची) से रोकें।'
'privp.general' = 'सभी फ़ोन: सेटिंग्स > Google > विज्ञापन: विज्ञापन ID मिटाएँ। विज्ञापन-रोधी निजी DNS चालू करें (ट्वीक > 1) - इससे न हटने वाले सिस्टम ऐप के ज़्यादातर विज्ञापन चले जाते हैं। जो ऐप रखना ज़रूरी है पर विज्ञापन दिखाता है, उसका इंटरनेट RethinkDNS फ़ायरवॉल से रोकें (उपयोगी ऐप इंस्टॉल करें)।'
'uad.loading' = 'समुदाय की सफ़ाई सूची अपडेट हो रही है (Universal Android Debloater, ~3 MB)...'
'uad.failed' = 'समुदाय सूची नहीं मिली - ATools की अपनी सूचियों से जारी।'
'uad.count' = 'समुदाय सूची: {0} ज्ञात पैकेज।'
'scan.uadcat' = 'समुदाय सूची'
'scan.uadsum' = 'समुदाय सूची: {0} और इंस्टॉल ऐप "हटाने की सलाह", {1} "उन्नत" के रूप में चिह्नित हैं।'
'scan.uadreview' = 'समुदाय सूची के {0} "सुझावित" ऐप अभी देखें?'
'scan.uadadv' = '{0} "उन्नत" ऐप भी देखें (आमतौर पर सुरक्षित, पर आपकी इस्तेमाल की सुविधाएँ हट सकती हैं)?'
'lbl.repl' = 'विकल्प (उपयोगी ऐप इंस्टॉल करें में):'
'list.factory' = 'सर्विस / फ़ैक्टरी मेनू - कभी न खोलें (फ़ैक्टरी सेटिंग्स बदल सकता है या इनपुट खराब कर सकता है)।'
'home.notallowed' = 'इस सिस्टम पर मूल होम स्क्रीन बंद नहीं करनी चाहिए (रिकवरी / बूट लूप का खतरा)। नया लॉन्चर अपनी एक्सेसिबिलिटी सेवा से होम बटन लेता है।'
'home.wifiowner' = 'सहेजे गए Wi-Fi नेटवर्क {0} के हैं - इसे बंद करने से वे मिट जाएँगे। रद्द किया।'
'reboot.sync' = 'रीस्टार्ट से पहले Android को बदलाव सहेजने देने के लिए 15 सेकंड रुक रहे हैं...'
'dns.tvnote' = 'कुछ TV (खासकर YaOS / Salute TV और कुछ स्ट्रीमिंग ऐप) पर निजी DNS सेवाएँ खराब कर देता है - अगर कुछ काम करना बंद करे, तो बंद चुनें।'
'cat.adblock' = 'विज्ञापन रोकना'
'cat.replace' = 'सिस्टम ऐप के विज्ञापन-रहित विकल्प'
'restore.thisdev' = 'यह डिवाइस'
'restore.showall' = 'सभी डिवाइस के बैकअप दिखाएँ'
'restore.nonefordev' = 'इस डिवाइस का अभी कोई बैकअप नहीं - सभी डिवाइस के बैकअप दिखा रहे हैं (सिर्फ़ इस डिवाइस पर मौजूद ऐप फिर चालू होंगे)।'
'main.mic' = 'माइक्रोफ़ोन: कौन से ऐप सुन सकते हैं, चालू / बंद करें'
'mic.title' = 'माइक्रोफ़ोन'
'mic.explain' = 'नीचे के हर ऐप ने Android से माइक्रोफ़ोन की अनुमति माँगी है। ON = चलते समय रिकॉर्ड कर सकता है; OFF बताता है कि क्यों नहीं कर सकता। बदलाव दर्ज होते हैं और पूर्ववत किए जा सकते हैं (मुख्य मेनू 9)।'
'mic.tvnote' = 'ज़्यादातर टीवी में माइक्रोफ़ोन रिमोट में होता है: वॉइस बटन आवाज़ को वॉइस असिस्टेंट ऐप (नीचे चिह्नित) तक भेजता है। उस ऐप को रोकने से वॉइस सर्च बंद हो जाता है।'
'mic.reading' = 'माइक्रोफ़ोन एक्सेस जाँच रहे हैं...'
'mic.sys.on' = 'सिस्टम माइक्रोफ़ोन स्विच: ON'
'mic.sys.off' = 'सिस्टम माइक्रोफ़ोन स्विच: OFF - कोई ऐप रिकॉर्ड नहीं कर सकता'
'mic.sys.turnoff' = 'सिस्टम माइक्रोफ़ोन स्विच बंद करें (एक साथ सभी ऐप रोकता है)'
'mic.sys.turnon' = 'सिस्टम माइक्रोफ़ोन स्विच चालू करें'
'mic.summary' = '{0} ऐप माइक्रोफ़ोन इस्तेमाल कर सकते हैं, {1} नहीं।'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (ऐप बंद)'
'mic.off.revoked' = 'OFF (अनुमति हटाई गई)'
'mic.off.blocked' = 'OFF (रोका गया)'
'mic.main' = 'वॉइस असिस्टेंट'
'mic.lastused' = 'आख़िरी इस्तेमाल {0} पहले'
'mic.inuse' = 'अभी माइक्रोफ़ोन इस्तेमाल कर रहा है'
'mic.none' = 'कोई इंस्टॉल ऐप माइक्रोफ़ोन नहीं माँगता।'
'mic.prompt' = 'विवरण के लिए ऐप संख्या, या एक अक्षर'
'mic.allon' = 'सभी रोके गए ऐप को फिर से माइक्रोफ़ोन की अनुमति दें (बंद वॉइस असिस्टेंट फिर चालू होते हैं)'
'mic.alloff' = 'ज़रूरी ऐप (कॉल, Bluetooth) छोड़कर सभी ऐप का माइक्रोफ़ोन रोकें'
'mic.allow' = 'माइक्रोफ़ोन की अनुमति दें'
'mic.block' = 'माइक्रोफ़ोन रोकें (ऐप चलता रहेगा, बस रिकॉर्ड नहीं कर पाएगा)'
'mic.allowed' = 'माइक्रोफ़ोन की अनुमति दी: {0}'
'mic.blocked' = 'माइक्रोफ़ोन रोका: {0}'
'mic.failed' = 'डिवाइस ने {0} के लिए बदलाव स्वीकार नहीं किया।'
'mic.essential' = 'कॉल / Bluetooth हेडसेट के लिए ज़रूरी - बदला नहीं गया।'
'mic.perm' = 'अनुमति: {0}'
'mic.op' = 'रोक स्विच (app-ops): {0}'
'mic.granted' = 'दी गई'
'mic.notgranted' = 'नहीं दी गई'
'mic.sys.failed' = 'डिवाइस ने बदलाव स्वीकार नहीं किया (शायद इस मॉडल में सिस्टम माइक्रोफ़ोन स्विच नहीं है)।'
'mic.done' = 'हो गया: {0} ऐप बदले गए।'
'inst.tvbro.tip' = 'TV Bro: विज्ञापन रोकना पहले से चालू है (सेटिंग्स > विज्ञापन रोकना: फ़िल्टर सूचियाँ, चालू / बंद)। यह अपने GitHub पेज से खुद अपडेट होता है - Play Store की ज़रूरत नहीं।'
'main.wake' = 'टीवी अपने-आप क्यों चालू हुआ? (चालू होने की जाँच)'
'main.remote' = 'रिमोट कंट्रोल और PC कीबोर्ड से टाइप करना'
'main.net' = 'इंटरनेट उपयोग: कौन से ऐप डेटा भेजते और लेते हैं'
'main.bg' = 'बैकग्राउंड गतिविधि: इस्तेमाल न होने पर ऐप को चलने से रोकें'
'main.perms' = 'अनुमतियाँ: कैमरा, स्थान, संपर्क, फ़ाइलें, ओवरले...'
'wake.title' = 'चालू होने की जाँच: टीवी क्यों चालू हुआ?'
'wake.reading' = 'टीवी के पावर, HDMI-CEC और इवेंट लॉग पढ़ रहे हैं...'
'wake.uptime' = 'पिछले स्टार्ट से {0} से चल रहा है। स्टार्ट का कारण: {1}'
'wake.recentboot' = 'टीवी {0} पहले रीस्टार्ट हुआ - रीस्टार्ट (जैसे रात का अपडेट) अपने-आप चालू होने जैसा दिख सकता है।'
'wake.power' = 'Android पावर सेवा:'
'wake.reason.hdmi' = 'पिछली बार चालू होना HDMI-CEC से हुआ: जुड़े हुए किसी डिवाइस ने टीवी को चालू करने को कहा।'
'wake.reason.button' = 'पिछली बार चालू होना बटन (रिमोट या टीवी) से हुआ।'
'wake.reason.app' = 'पिछली बार चालू होना किसी ऐप या सिस्टम सेवा ने माँगा (कास्टिंग, Google Home, टाइमर...)।'
'wake.cec' = 'जुड़े डिवाइस से मिले HDMI-CEC "चालू करो" कमांड:'
'wake.cec.none' = 'टीवी के हाल के लॉग में कोई HDMI-CEC "चालू करो" कमांड नहीं।'
'wake.cec.from' = '{0} चालू करने के कमांड, भेजने वाला: {1}'
'wake.dev.play' = 'प्लेयर (PC, कंसोल, स्ट्रीमिंग बॉक्स)'
'wake.dev.rec' = 'रिकॉर्डर'
'wake.dev.tuner' = 'सेट-टॉप बॉक्स / ट्यूनर'
'wake.dev.audio' = 'साउंडबार / AV रिसीवर'
'wake.dev.other' = 'कोई और HDMI डिवाइस'
'wake.screen' = 'स्क्रीन चालू / बंद की हाल की घटनाएँ:'
'wake.screen.none' = 'इवेंट लॉग में स्क्रीन चालू / बंद का रिकॉर्ड नहीं (यह सिर्फ़ पिछले कुछ घंटे रखता है)।'
'wake.alarms' = 'टीवी के प्रोसेसर को सबसे ज़्यादा जगाने वाले ऐप (स्टार्ट से):'
'wake.tips' = 'दूसरे आम कारण: घर के किसी फ़ोन से कास्टिंग या "टीवी पर देखें" (बिल्ट-इन Chromecast टीवी जगा सकता है), Google Home रूटीन, टीवी का अपना ऑन-टाइमर, नेटवर्क स्टैंडबाय (पावर सेटिंग्स में "Wi-Fi / LAN से चालू करें") और रात में इंस्टॉल होने वाले अपडेट।'
'wake.opt.cec' = 'HDMI-CEC सेटिंग्स (डिवाइस को टीवी चालू करने से रोकें)'
'wake.opt.bg' = 'ऐप की बैकग्राउंड गतिविधि सीमित करें'
'remote.title' = 'रिमोट कंट्रोल'
'remote.help' = 'तीर = चलाएँ, Enter = OK, Esc / Backspace = वापस, Home या H = होम, + / - = आवाज़, M = म्यूट, Space या P = चलाएँ / रोकें, I = जानकारी, S = सेटिंग्स, T = टेक्स्ट टाइप करें, Delete = एक अक्षर मिटाएँ, Q = बाहर।'
'remote.typeprompt' = 'टीवी पर टाइप करने का टेक्स्ट (Enter = भेजें, खाली = रद्द)'
'remote.ascii' = 'टीवी का टेक्स्ट इनपुट सिर्फ़ अंग्रेज़ी अक्षर, अंक और चिह्न लेता है - बाकी अक्षर छोड़ दिए गए।'
'remote.sent' = '{0} अक्षर टाइप किए।'
'net.title' = 'हर ऐप का इंटरनेट उपयोग'
'net.reading' = 'नेटवर्क आँकड़े पढ़ रहे हैं...'
'net.none' = 'यह डिवाइस हर ऐप के नेटवर्क आँकड़े नहीं देता।'
'net.since' = '{0} से डेटा। हर ऐप का डाउनलोड (v) / अपलोड (^), सभी नेटवर्क:'
'net.explain' = 'स्ट्रीमिंग ऐप बहुत डाउनलोड करते हैं - यह सामान्य है। जिन ऐप को आप कभी इस्तेमाल नहीं करते, या चिह्नित (पीले) ऐप का अपलोड आमतौर पर टेलीमेट्री या विज्ञापन होता है।'
'net.total' = 'कुल: {0} आया, {1} गया।'
'net.prompt' = 'काम के लिए ऐप संख्या, या एक अक्षर'
'net.uid' = 'सिस्टम उपयोगकर्ता {0}'
'bg.title' = 'बैकग्राउंड गतिविधि'
'bg.explain' = 'सीमित ऐप बैकग्राउंड में सेवाएँ या काम नहीं चला सकते और अपने-आप शुरू नहीं हो सकते; खोलने पर सामान्य रूप से चलते हैं। उन फ़ैक्टरी ऐप के लिए उपयोगी जो बंद नहीं हो सकते। दर्ज होता है - मुख्य मेनू 9 से पूर्ववत करें।'
'bg.reading' = 'बैकग्राउंड सेटिंग्स पढ़ रहे हैं...'
'bg.restricted' = 'सीमित'
'bg.normal' = 'सामान्य'
'bg.none' = 'कोई सुझावित ऐप नहीं - कोई भी ऐप ढूँढने के लिए S दबाएँ।'
'bg.restrictall' = 'सभी सुझावित ऐप सीमित करें'
'bg.unrestrictall' = 'सभी बैकग्राउंड सीमाएँ हटाएँ'
'bg.search' = 'कोई भी इंस्टॉल ऐप ढूँढें'
'bg.searchprompt' = 'पैकेज नाम का हिस्सा'
'bg.nomatch' = 'कोई इंस्टॉल ऐप मेल नहीं खाता।'
'bg.done.on' = 'बैकग्राउंड सीमित: {0}'
'bg.done.off' = 'बैकग्राउंड की अनुमति: {0}'
'bg.failed' = 'डिवाइस ने {0} के लिए बदलाव स्वीकार नहीं किया।'
'bg.skip' = '{0}: छोड़ा गया (होम स्क्रीन, कीबोर्ड, वॉइस असिस्टेंट, ATools से इंस्टॉल या ज़रूरी)।'
'bg.count' = '{0} ऐप बदले गए।'
'perm.title' = 'अनुमतियाँ'
'perm.explain' = 'कौन से ऐप संवेदनशील सुविधाएँ इस्तेमाल कर सकते हैं। ऐप देखने के लिए एक समूह चुनें। रोकने से अनुमति हटती है और app-ops में भी रुक जाती है, ताकि ऐप उसे आसानी से वापस न ले सके। दर्ज होता है - मुख्य मेनू 9 से पूर्ववत करें।'
'perm.reading' = 'अनुमतियाँ पढ़ रहे हैं...'
'perm.g.camera' = 'कैमरा'
'perm.g.location' = 'स्थान'
'perm.g.contacts' = 'संपर्क'
'perm.g.files' = 'फ़ोटो, वीडियो और फ़ाइलें'
'perm.g.overlay' = 'दूसरे ऐप के ऊपर दिखाना'
'perm.g.install' = 'दूसरे ऐप इंस्टॉल करना'
'perm.g.sms' = 'SMS संदेश'
'perm.g.calls' = 'कॉल लॉग'
'perm.g.phone' = 'फ़ोन की पहचान (IMEI, नंबर)'
'perm.g.mic' = 'माइक्रोफ़ोन (माइक्रोफ़ोन स्क्रीन खोलता है)'
'perm.count' = '{0} के पास पहुँच, {1} के पास नहीं'
'perm.access' = 'पहुँच'
'perm.blocked' = 'पहुँच नहीं'
'perm.none' = 'कोई इंस्टॉल ऐप यह नहीं माँगता।'
'perm.allow' = 'अनुमति दें'
'perm.block' = 'रोकें'
'perm.allowed' = 'अनुमति दी: {0}'
'perm.blockdone' = 'रोका: {0}'
'perm.blockall' = 'सूची के ज़रूरी ऐप छोड़कर सभी ऐप के लिए रोकें'
'mic.rec' = 'स्पीच रिकग्नाइज़र: कौन सा ऐप आवाज़ को टेक्स्ट में बदलता है'
'mic.rec.title' = 'स्पीच रिकग्नाइज़र'
'mic.rec.explain' = 'SmartTube जैसे ऐप आपकी आवाज़ को टेक्स्ट में बदलने के लिए इस ऐप को भेजते हैं। Google के रिकग्नाइज़र को Google TV Home चाहिए हो सकता है; FUTO Voice Input जैसा ऑफ़लाइन रिकग्नाइज़र उसके बिना चलता है। दर्ज होता है - मुख्य मेनू 9 से पूर्ववत करें।'
'mic.rec.current' = 'मौजूदा स्पीच रिकग्नाइज़र: {0}'
'mic.rec.none' = 'इस डिवाइस पर कोई स्पीच रिकग्नाइज़र नहीं मिला।'
'mic.rec.done' = 'स्पीच रिकग्नाइज़र {0} पर सेट किया।'
'inst.futo.tip' = 'FUTO Voice Input: सेटअप पूरा करने और स्पीच मॉडल डाउनलोड करने के लिए इसे डिवाइस पर एक बार खोलें। फिर इसे माइक्रोफ़ोन > V (स्पीच रिकग्नाइज़र) में चुनें। अगर Android पूछे कि वॉइस इनपुट के लिए कौन सा ऐप इस्तेमाल करें, तो FUTO Voice Input चुनें। अगर इसे कुछ सुनाई न दे, तो टीवी रिमोट का माइक्रोफ़ोन इसे नहीं देता - वहीं Google पर वापस जाएँ।'
'main.open' = 'टीवी पर कोई ऐप खोलें'
'open.title' = 'ऐप खोलें'
'open.prompt' = 'खोलने के लिए ऐप संख्या, या सूची छाँटने के लिए टेक्स्ट (Enter = वापस)'
'open.filter' = 'फ़िल्टर: "{0}" ({1} ऐप)'
'open.none' = 'कोई ऐप मेल नहीं खाता।'
'con.exit' = 'मुख्य मेनू पर लौटने के लिए: exit लिखें, या खाली लाइन पर Esc दबाएँ, या Ctrl+C। ऊपर / नीचे तीर = पिछले कमांड।'
}


$Script:Strings['id'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/t]'
'yn.no' = '[y/T]'
'yn.invalid' = 'Jawab y (ya) atau t (tidak).'
'key.invalid' = 'Pilih salah satu:'
'pause' = 'Tekan Enter untuk melanjutkan'
'choice' = 'Pilihan Anda'
'back' = 'Kembali'
'cancelled' = 'Dibatalkan.'
'invalid.number' = 'Nomor tidak valid.'
'continue.anyway' = 'Tetap lanjutkan?'
'installed' = 'terpasang'
'downloading' = 'Mengunduh...'
'download.failed' = 'Unduhan gagal:'
'report.saved' = 'Disimpan ke: {0}'
'log.fail' = 'Tidak dapat menulis log perubahan.'
'tv.refused' = 'TV menolak:'
'bye' = 'Terputus. Demi keamanan, Anda bisa mematikan lagi "USB debugging" di TV (Setelan > Sistem > Opsi developer).'
'start.reconnect' = 'Menyambung ulang ke TV terakhir ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB adalah alat resmi Google untuk berkomunikasi dengan perangkat Android. Ini folder portabel (sekitar 7 MB) yang diekstrak di samping program ini - tidak ada yang dipasang di Windows. Dengan mengunduhnya, Anda menyetujui lisensi Google Platform-Tools.'
'adb.download' = 'Unduh sekarang?'
'adb.needed' = 'Tindakan ini memerlukan ADB.'
'adb.notfound' = 'adb.exe tidak ditemukan setelah ekstraksi.'
'adb.ready' = 'ADB siap.'
'adb.sigok' = 'Tanda tangan adb.exe valid ({0}).'
'adb.signo' = 'Tanda tangan adb.exe tidak dapat diverifikasi ({0}).'
'find.nolan' = 'Tidak ada adaptor jaringan rumah (hanya VPN / virtual). Ketik alamat IP TV.'
'find.scanning' = 'Mencari perangkat Android di {0} ...'
'find.none' = 'TV tidak ditemukan. Pastikan "USB debugging" aktif dan TV di jaringan yang sama, atau ketik alamat IP-nya.'
'find.found' = 'Ditemukan:'
'find.pick' = 'Nomor yang akan disambungkan (Enter = 1)'
'conn.title' = 'Sambungkan ke TV'
'conn.last' = 'Sambungkan ke TV terakhir ({0})'
'conn.search' = 'Cari otomatis di jaringan saya'
'conn.typeip' = 'Ketik alamat IP TV'
'conn.pair' = 'Sandingkan dengan kode ("Debugging nirkabel", firmware baru)'
'conn.usb' = 'Perangkat terhubung lewat kabel USB'
'conn.help' = 'Bagaimana cara mengaktifkan debugging di TV?'
'conn.ipprompt' = 'Alamat IP (mis. 192.168.1.23 atau 192.168.1.23:5555)'
'conn.connecting' = 'Menyambung ke {0} ...'
'conn.unreachable' = 'TV tidak dapat dijangkau di alamat itu.'
'conn.unreachable.hint' = 'Periksa IP, pastikan TV menyala dan debugging aktif. "Debugging nirkabel" memakai port lain - gunakan pencarian atau penyandingan.'
'conn.lookattv' = 'Lihat TV: jendela "Izinkan USB debugging?" seharusnya muncul.'
'conn.allow' = 'Centang "Selalu izinkan dari komputer ini" lalu pilih Izinkan. Menunggu hingga 2 menit...'
'conn.notauth' = 'TV tidak mengizinkan PC ini.'
'conn.notauth.hint' = 'Jika tidak ada jendela muncul, matikan lalu nyalakan debugging di TV dan coba lagi.'
'conn.ok' = 'Tersambung ke {0}.'
'conn.lost' = 'Sambungan ke TV terputus - menyambung ulang...'
'usb.none' = 'Tidak ada perangkat USB.'
'pair.explain' = 'Di TV: Opsi developer > Debugging nirkabel > "Sandingkan perangkat dengan kode penyandingan". Akan tampil IP:port dan kode 6 digit.'
'pair.hostport' = 'IP:port yang tampil di jendela penyandingan'
'pair.code' = 'Kode 6 digit'
'pair.ok' = 'Tersandingkan.'
'pair.next' = 'Sekarang gunakan IP:port di layar utama Debugging nirkabel (port berbeda).'
'pair.connectport' = 'IP:port dari layar utama Debugging nirkabel'
'pair.fail' = 'Penyandingan gagal. Kode cepat kedaluwarsa - buka lagi jendela penyandingan dan coba ulang.'
'help.title' = 'Mengaktifkan debugging (sekali saja)'
'help.1' = '1. Setelan > Sistem > Tentang (atau Preferensi Perangkat > Tentang). Tekan OK 7 kali pada "Build" / "Build Android TV OS" hingga tertulis Anda developer.'
'help.2' = '2. Setelan > Sistem > Opsi developer: aktifkan "USB debugging". Di banyak TV ini juga mengizinkan koneksi jaringan di port 5555.'
'help.3' = '3. Jika ada "Debugging nirkabel", aktifkan dan gunakan opsi penyandingan.'
'help.4' = '4. IP TV: Setelan > Jaringan & Internet > jaringan Anda. Jika tidak bisa membuka Setelan, lihat daftar perangkat di router.'
'help.5' = '5. PC dan TV harus di jaringan rumah yang sama. Aplikasi VPN di PC bisa memblokir koneksi lokal - izinkan akses LAN atau jeda dulu.'
'help.6' = '6. Saat pertama tersambung, TV menampilkan "Izinkan USB debugging?": centang "Selalu izinkan" lalu pilih Izinkan.'
'help.7' = 'Setelah selesai, Anda bisa mematikan debugging lagi - itu paling aman.'
'main.connected' = 'Tersambung: {0}  ({1})  Android {2}'
'main.notconnected' = 'Belum ada TV tersambung - pilih [1], atau tindakan apa saja dan Anda akan ditanya.'
'main.connect' = 'Sambungkan ke TV / ganti TV'
'main.scan' = 'Pindai adware, malware, dan bloatware'
'main.list' = 'Aplikasi terpasang - daftar lengkap dengan deskripsi (kelola aplikasi)'
'main.install' = 'Pasang aplikasi berguna (diunduh PC ini, tanpa Play Store)'
'main.apk' = 'Pasang file APK / APKS / XAPK dari PC ini'
'main.home' = 'Layar utama: ganti launcher / nonaktifkan bawaan'
'main.tweaks' = 'Penyesuaian: DNS pemblokir iklan, nyala via HDMI-CEC, animasi, cache'
'main.backup' = 'Cadangan status aplikasi dan setelan'
'main.undo' = 'Urungkan perubahan yang dibuat program ini'
'main.restore' = 'Pulihkan status aplikasi dari cadangan'
'main.console' = 'Konsol perintah ADB (lanjutan)'
'main.emergency' = 'DARURAT: tidak ada layar utama / Setelan tak bisa dibuka'
'main.reboot' = 'Mulai ulang TV'
'main.lang' = 'Bahasa'
'main.quit' = 'Keluar'
'reboot.confirm' = 'Mulai ulang TV sekarang?'
'reboot.done' = 'TV sedang dimulai ulang. Tunggu sekitar satu menit sebelum tindakan berikutnya.'
'state.enabled' = 'aktif'
'state.disabled' = 'nonaktif'
'state.removed' = 'dihapus untuk pengguna'
'state.absent' = 'tidak terpasang'
'src.preinstalled' = 'bawaan pabrik'
'lbl.package' = 'Paket'
'lbl.type' = 'Jenis'
'lbl.risk' = 'Risiko'
'lbl.state' = 'Status'
'lbl.source' = 'Sumber'
'lbl.version' = 'Versi'
'lbl.whatitis' = 'Apa ini:'
'lbl.youlose' = 'Yang hilang:'
'act.disable' = 'Nonaktifkan'
'act.enable' = 'Aktifkan'
'act.remove' = 'Hapus untuk pengguna (dapat dibatalkan)'
'act.uninstall' = 'Copot sepenuhnya'
'act.restore' = 'Pasang ulang (salinan pabrik)'
'act.skip' = 'Lewati'
'act.stop' = 'Berhenti'
'act.open' = 'Buka di TV'
'act.forcestop' = 'Paksa berhenti sekarang'
'act.settings' = 'Buka halaman setelannya di TV'
'act.cleardata' = 'Hapus semua datanya (tak bisa dibatalkan)'
'app.disabled' = 'Dinonaktifkan (urungkan: menu utama 9).'
'app.enabled' = 'Diaktifkan.'
'app.removed' = 'Dihapus untuk pengguna ini (urungkan: menu utama 9).'
'app.restored' = 'Dipasang ulang.'
'app.uninstalled' = 'Dicopot.'
'app.tryremove' = 'Coba "hapus untuk pengguna" saja (juga dapat dibatalkan)?'
'app.backupapk' = 'Simpan salinan APK-nya dulu (agar urungkan bisa memasangnya lagi)?'
'app.nolaunch' = 'Aplikasi ini tidak punya layar yang bisa dibuka di TV.'
'app.opened' = 'Dibuka di TV.'
'app.stopped' = 'Dihentikan.'
'app.settingsopen' = 'Halaman setelannya terbuka di TV.'
'app.clearwarn' = 'Ini menghapus permanen data, login, dan setelan aplikasi. Tidak bisa dibatalkan.'
'app.cleared' = 'Data dihapus.'
'home.iscurrent' = 'Aplikasi ini adalah LAYAR UTAMA SAAT INI. Menonaktifkannya tanpa layar utama lain membuat TV tanpa layar utama (perbaiki dengan opsi DARURAT).'
'backup.title' = 'Cadangan'
'backup.explain' = 'Menyimpan daftar lengkap aplikasi (aktif / nonaktif) dan semua setelan Android ke backups\<perangkat>\<tanggal dan waktu> di PC ini. Menu utama 0 dapat mengembalikan tiap aplikasi ke status yang disimpan di sini.'
'backup.saved' = 'disimpan {0}'
'backup.askapk' = 'Salin juga file APK aplikasi yang Anda pasang sendiri? (bisa lama)'
'backup.apkok' = '{0} dari {1} file APK disimpan'
'backup.apkfail' = 'Tidak dapat menyalin APK {0}.'
'backup.done' = 'Cadangan disimpan ke: {0}'
'scan.title' = 'Pindai adware, malware, dan bloatware'
'scan.reading' = 'Membaca daftar aplikasi...'
'scan.noread' = 'Tidak dapat membaca daftar aplikasi.'
'scan.checksec' = 'Menjalankan pemeriksaan keamanan...'
'scan.summary' = 'Aplikasi: {0}.  Adware / bloatware dikenal: {1}.  Temuan keamanan: {2}.  Nama mencurigakan: {3}.'
'scan.sechead' = 'Pemeriksaan keamanan:'
'scan.secfinding' = 'Temuan keamanan'
'scan.unrecognised' = 'Tidak dikenal'
'scan.unrec.info' = 'Tidak ada di daftar program ini. Namanya mengarah ke iklan, pelacakan, atau rekomendasi - nonaktifkan hanya jika yakin.'
'scan.unrec.lose' = 'Tidak diketahui - mungkin tidak ada, mungkin fitur pabrikan.'
'scan.nothing' = 'Tidak ada lagi yang aktif untuk ditangani.'
'scan.review' = 'Tinjau {0} item aktif satu per satu sekarang?'
'scan.keys' = 'D = nonaktifkan (disarankan; tetap di perangkat tapi tak pernah berjalan), R = hapus untuk pengguna (dapat dibatalkan), U = copot sepenuhnya (aplikasi yang Anda pasang), Enter = lewati, Q = berhenti.'
'scan.notfactory' = 'Dipasang terpisah - bukan bagian perangkat lunak pabrik.'
'scan.done' = 'Peninjauan selesai.'
'scan.updatenote' = 'Pembaruan firmware besar kadang mengaktifkan lagi aplikasi yang dinonaktifkan - pindai ulang setelahnya.'
'sec.fakesys' = '{0}: bernama seperti komponen sistem Android / Google tetapi dipasang terpisah - penyamaran khas malware.'
'sec.access' = '{0} punya akses aksesibilitas: dapat membaca seluruh layar dan menekan tombol. Wajar untuk launcher / pemeta tombol pilihan Anda.'
'sec.notif' = '{0} dapat membaca semua notifikasi.'
'sec.admin' = '{0} adalah admin perangkat (dapat mengunci perangkat dan menolak dicopot).'
'sec.overlay' = '{0} dapat tampil di atas aplikasi lain (cara umum menampilkan iklan pop-up).'
'sec.installer' = '{0} diizinkan memasang aplikasi lain.'
'sec.sideload' = '{0} dipasang dari luar toko aplikasi.'
'sec.vo1d' = 'File malware TV box Android.Vo1d ditemukan di partisi sistem. Menonaktifkan aplikasi tidak menghapusnya - pasang firmware resmi pabrikan.'
'sec.root' = 'Perangkat di-root (ada "su"). Wajar hanya jika Anda sendiri yang melakukannya.'
'list.title' = 'Aplikasi terpasang'
'list.reading' = 'Membaca semua aplikasi terpasang (beberapa detik)...'
'list.legend' = 'ON / OFF / DEL = status.  SYS = aplikasi pabrik, SYS+ = aplikasi pabrik yang diperbarui, USER = dipasang kemudian.  Kuning = adware/bloat, merah = mencurigakan.'
'list.status' = 'Menampilkan {0} dari {1} aplikasi ({2}). Deskripsi diketahui untuk {3}.'
'list.textfilter' = 'Filter teks: "{0}"'
'list.f.USER' = 'dipasang oleh Anda + ditandai'
'list.f.ALL' = 'semua aplikasi'
'list.f.SYS' = 'aplikasi pabrik'
'list.f.OFF' = 'nonaktif / dihapus'
'list.find' = 'Cari teks'
'list.export' = 'Ekspor ke CSV'
'list.refresh' = 'Segarkan'
'list.prompt' = 'Nomor aplikasi untuk detail/tindakan, atau huruf'
'list.findprompt' = 'Teks yang dicari (Enter = hapus)'
'list.nodesc' = 'Tidak ada deskripsi untuk paket ini.'
'list.essential' = 'Ini komponen sistem penting. Mengubahnya dapat merusak perangkat.'
'cat.launchers' = 'Layar utama (launcher)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Browser'
'cat.media' = 'Video dan media'
'cat.tools' = 'Alat'
'inst.title' = 'Pasang aplikasi berguna'
'inst.explain' = 'PC ini mengunduh tiap aplikasi dari sumber resminya (GitHub pengembang, F-Droid, atau situs resmi) dan memasangnya langsung ke perangkat. Tanpa Play Store dan tanpa akun Google. Aplikasi ini tidak diperbarui lewat Play Store - jalankan opsi ini lagi untuk memperbarui.'
'inst.prompt' = 'Nomor yang dipasang (mis. 2 atau 2,7,9), B = kembali'
'inst.skiptok' = '"{0}" dilewati'
'inst.already' = 'Sudah terpasang ({0}).'
'inst.update' = 'Unduh dan pasang ulang versi terbaru (perbarui)?'
'inst.abi' = 'Jenis prosesor: {0}'
'inst.fdroid' = 'F-Droid: versi {0}'
'inst.fdroidnone' = 'F-Droid tidak punya build untuk prosesor ini.'
'inst.ghrelease' = 'Rilis GitHub {0}, file {1}'
'inst.noapkasset' = 'Rilis GitHub terbaru ({0}) tidak punya file APK.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Unduhan tidak ditemukan:'
'inst.downloading' = 'Mengunduh {0}'
'inst.toosmall' = 'File yang diunduh terlalu kecil - bukan aplikasi.'
'inst.saved' = 'Disimpan {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Memasang ke perangkat...'
'inst.failed' = 'Pemasangan gagal:'
'inst.ok' = 'Terpasang: {0}'
'inst.okupdate' = 'Terpasang (memperbarui aplikasi yang ada).'
'inst.updatenote' = 'Untuk memperbarui nanti, jalankan opsi ini lagi (setelan tetap tersimpan).'
'inst.opennow' = 'Buka sekarang di perangkat?'
'inst.tryplay' = 'Buka halaman Play Store di perangkat saja?'
'inst.playopen' = 'Halaman Play Store terbuka di perangkat.'
'inst.e.sig' = 'Salinan dari sumber lain (mis. Play Store) terpasang dengan tanda tangan berbeda. Copot dulu.'
'inst.e.abi' = 'File ini untuk jenis prosesor lain.'
'inst.e.sdk' = 'Aplikasi memerlukan Android yang lebih baru dari perangkat ini.'
'inst.e.space' = 'Ruang kosong tidak cukup. Coba Penyesuaian > hapus cache, atau copot aplikasi.'
'inst.e.downgrade' = 'Versi yang lebih baru sudah terpasang.'
'inst.e.parse' = 'File bukan aplikasi yang valid, rusak, atau paket yang harus dipasang sebagai .apks / .xapk.'
'apk.title' = 'Pasang file aplikasi dari PC ini'
'apk.warn' = 'Pasang hanya file dari situs resmi atau GitHub pengembang. APK dari situs unduhan sembarang adalah sumber utama adware. Didukung: .apk (satu atau beberapa bagian sekaligus), paket .apks dan .xapk.'
'apk.dialog' = 'Pilih file aplikasi untuk dipasang'
'apk.typepath' = 'Tidak ada file dipilih di jendela - Anda juga bisa menempel atau menyeret file ke jendela ini.'
'apk.path' = 'Jalur file (beberapa: "jalur1" "jalur2")'
'apk.notfound' = 'File tidak ditemukan: {0}'
'apk.apkm' = 'File .apkm dienkripsi APKMirror dan tidak bisa dipasang langsung - unduh versi .apk atau .apks.'
'apk.confirm' = 'Pasang sekarang?'
'apk.multi' = 'Beberapa file .apk: dipasang bersama sebagai satu aplikasi terpisah.'
'apk.bundleparts' = 'Paket dibuka: memasang {0} bagian yang cocok untuk perangkat ini.'
'apk.emptybundle' = 'Tidak ada file aplikasi di paket.'
'apk.bundlefail' = 'Tidak dapat membuka paket:'
'apk.obb' = 'Data game tambahan (OBB) disalin.'
'home.title' = 'Layar utama (launcher)'
'home.explain' = 'Pilih layar utama tanpa iklan. Program mengunduhnya di PC ini, memasangnya, membuat tombol Home membukanya, dan - jika layar bawaan tidak mau melepas tombol Home - dapat menonaktifkan yang bawaan (hemat memori, dengan pemeriksaan keamanan otomatis).'
'home.current' = 'Layar utama saat ini: {0}'
'home.currentmark' = 'layar utama saat ini'
'home.nohome' = 'cadangan darurat - bukan layar utama sungguhan!'
'home.otherinstalled' = 'Aplikasi layar utama lain terpasang di TV ini.'
'home.stockdisabled' = 'Layar utama bawaan yang dinonaktifkan: {0}'
'home.menu.disablestock' = 'Nonaktifkan layar utama bawaan sekarang (launcher saat ini tetap)'
'home.menu.restore' = 'Aktifkan lagi layar utama bawaan'
'home.needother' = 'Siapkan launcher lain dulu (pilih dari daftar).'
'home.installing' = 'Memasang {0}...'
'home.notinstalled' = 'Launcher tidak bisa dipasang.'
'home.openonce' = 'Membukanya sekali agar menyelesaikan penyiapan awal (terima permintaan di TV)...'
'home.setting' = 'Menetapkan sebagai layar utama default...'
'home.isdefault' = '{0} sekarang menjadi aplikasi layar utama default.'
'home.rejected' = 'Sistem tidak menerima aplikasi layar utama default lain (normal di Google TV).'
'home.testing' = 'Menguji: menekan tombol Home TV...'
'home.works' = 'Tombol Home membuka layar utama baru.'
'home.stillopens' = 'Tombol Home masih membuka: {0}'
'home.offerstock' = 'Layar utama bawaan masih terpasang dan berjalan di latar belakang. Menonaktifkannya membebaskan memori dan menghentikan iklan / rekomendasinya dimuat.'
'home.disablestock.q' = 'Nonaktifkan juga layar utama bawaan?'
'home.options' = 'Layar utama bawaan menahan tombol Home. Pilih cara memperbaiki:'
'home.opt.disable' = 'Nonaktifkan layar utama bawaan (paling andal, bebaskan memori; pemeriksaan otomatis)'
'home.opt.override' = 'Biarkan bawaan dan biarkan launcher baru menangkap tombol Home (layanan aksesibilitas)'
'home.opt.leave' = 'Biarkan saja'
'home.override.on' = 'Layanan tombol Home diaktifkan.'
'home.override.projectivy' = 'Di Projectivy: Setelan > Umum > "Override current launcher" harus AKTIF.'
'home.override.tvlauncher' = 'Di setelan TV Launcher, aktifkan "Home key override".'
'home.override.manual' = 'Buka setelan launcher, aktifkan penangkapan tombol Home, lalu tekan Home.'
'home.override.none' = '{0} tidak punya layanan tombol Home - gunakan opsi 1.'
'home.notahome' = '{0} bukan aplikasi layar utama.'
'home.nostock' = 'Tidak ada layar utama bawaan yang aktif.'
'home.disablestock.title' = 'Nonaktifkan layar utama bawaan'
'home.stocklist' = 'Akan dinonaktifkan: {0}'
'home.disablestock.warn' = 'Anda kehilangan rekomendasi, iklan, dan pintasan pabrikan dari layar bawaan (di Google TV juga pemilihan profil dan tab "Untuk Anda"). Aplikasi, Play Store, input, dan pencarian suara tetap berfungsi. Setelan nantinya harus dibuka dari launcher baru.'
'home.settingsvisible' = 'Setelan TV ada di daftar aplikasi, launcher baru bisa membukanya.'
'home.settingshidden' = 'Setelan TV TIDAK ada di daftar aplikasi. Gunakan launcher dengan tombol Setelan sendiri (Projectivy punya), atau menu utama E > buka Setelan.'
'home.emergencynote' = 'Jika ada masalah: menu utama [E] DARURAT mengaktifkan lagi layar utama bawaan.'
'home.disablestock.confirm' = 'Nonaktifkan sekarang?'
'home.stockoff' = 'Layar utama bawaan dinonaktifkan ({0} aplikasi). Launcher baru adalah layar utama Anda.'
'home.safety' = 'Pemeriksaan gagal: launcher baru tidak mengambil alih. Mengaktifkan lagi layar utama bawaan...'
'home.restoredstock' = 'Layar utama bawaan dipulihkan.'
'emerg.title' = 'DARURAT - tidak ada layar utama / tidak ada Setelan'
'emerg.explain' = 'Gunakan jika TV menampilkan layar hitam atau "tidak ada aplikasi layar utama", atau Setelan tak bisa dibuka (misalnya setelah menonaktifkan launcher bawaan secara manual).'
'emerg.noconn' = 'Tidak tersambung. Cari IP TV di daftar perangkat router dan gunakan "Ketik alamat IP TV". Jika memakai "Debugging nirkabel", gunakan pencarian jaringan (menemukan port acak). Tanpa sambungan: tekan tombol Setelan / roda gigi di remote, panel tombol Sumber, atau ucapkan "buka setelan" ke Asisten, lalu Setelan > Aplikasi > Lihat semua aplikasi > Tampilkan aplikasi sistem > aplikasi layar utama Anda > Aktifkan.'
'emerg.opt.home' = 'Aktifkan lagi layar utama bawaan dan perbaiki tombol Home'
'emerg.opt.settings' = 'Buka Setelan di layar sekarang'
'emerg.opt.undoall' = 'Urungkan perubahan yang dibuat program ini'
'emerg.enabled' = 'Diaktifkan lagi: {0}'
'emerg.result' = '{0} aplikasi bawaan diaktifkan lagi. Layar sekarang menampilkan: {1}'
'emerg.settingsopen' = 'Setelan seharusnya sekarang terbuka di TV.'
'tw.title' = 'Penyesuaian'
'tw.dns' = 'Blokir iklan di seluruh perangkat dengan DNS Pribadi'
'tw.cec' = 'HDMI-CEC: cegah perangkat lain menyalakan TV'
'tw.anim' = 'Kecepatan animasi (menu lebih cepat)'
'tw.cache' = 'Hapus cache semua aplikasi (membebaskan ruang, aman)'
'tw.privacy' = 'Daftar periksa setelan privasi'
'tw.anim.off' = 'mati'
'tw.anim.normal' = 'normal'
'tw.anim.done' = '{0} dari 3 setelan animasi diubah.'
'tw.cache.done' = 'Cache aplikasi dihapus.'
'dns.old' = 'DNS Pribadi memerlukan Android 9 atau lebih baru.'
'dns.current' = 'Saat ini: mode={0}, server={1}'
'dns.explain' = 'DNS Pribadi membuat seluruh perangkat menerjemahkan alamat web lewat server penyaring yang memblokir domain iklan dan pelacakan - di setiap aplikasi. Tidak memblokir iklan dari server yang sama dengan video (YouTube). Jika ada yang tidak berfungsi, pilih "mati".'
'dns.adguard' = 'memblokir iklan dan pelacak'
'dns.mullvad' = 'memblokir iklan dan pelacak'
'dns.custom' = 'Nama host DNS-over-TLS kustom'
'dns.off' = 'Mati (DNS biasa)'
'dns.hostprompt' = 'Nama host (mis. dns.example.com)'
'dns.badhost' = 'Itu bukan nama host yang valid.'
'dns.ok' = 'DNS Pribadi disetel ke {0}.'
'dns.fail' = 'Perangkat tidak menerima setelan.'
'dns.offok' = 'DNS Pribadi dimatikan.'
'cec.state' = 'CEC aktif: {0}  nyala lewat perintah HDMI: {1}  (setelan global: {2} / {3})'
'cec.explain' = 'Konsol, soundbar, receiver, dan beberapa PC mengirim perintah HDMI-CEC yang menyalakan TV. Pabrikan mungkin punya menu sendiri untuk ini (T-Link, Bravia Sync, Anynet+...) - periksa juga.'
'cec.nowake' = 'Tetap pakai CEC, tapi cegah perangkat menyalakan TV'
'cec.off' = 'Matikan HDMI-CEC sepenuhnya'
'cec.on' = 'Nyalakan lagi HDMI-CEC sepenuhnya'
'cec.done' = 'Selesai.'
'cec.fail' = 'TV ini tidak mengizinkan perubahan dari PC - gunakan menunya sendiri.'
'priv.1' = '1. Setelan > Privasi > Iklan: hapus atau setel ulang ID iklan dan tolak iklan yang dipersonalisasi.'
'priv.2' = '2. Setelan > Privasi > Penggunaan & diagnostik: matikan.'
'priv.3' = '3. Setelan > Privasi > Lokasi: matikan jika tidak perlu.'
'priv.4' = '4. Menu privasi pabrikan (sering di Setelan > Privasi, Sistem, atau "Perjanjian pengguna"): tarik persetujuan untuk "informasi tontonan", ACR / pengenalan konten, dan program "peningkatan pengalaman".'
'priv.5' = '5. Google TV: Setelan > Akun > akun Anda > "Mode hanya aplikasi" menghapus semua baris rekomendasi.'
'priv.6' = '6. Setelan > Aplikasi > Keamanan > Sumber tidak dikenal: jangan izinkan aplikasi apa pun memasang aplikasi lain kecuali perlu.'
'undo.title' = 'Urungkan perubahan'
'undo.none' = 'Tidak ada yang perlu diurungkan untuk perangkat ini.'
'undo.all' = 'Urungkan semua'
'undo.one' = 'Satu per satu'
'undo.pick' = 'Pilih nomor'
'undo.pickprompt' = 'Nomor yang diurungkan (mis. 1,3)'
'undo.ask' = 'Urungkan {0} {1}?'
'undo.done' = 'Diurungkan: {0} {1}'
'undo.fail' = 'Tidak dapat diurungkan: {0} {1}'
'undo.noapk' = 'Tidak ada cadangan APK untuk {0} - pasang ulang dari sumbernya (menu Pasang aplikasi atau Play Store).'
'undo.restartnote' = 'Beberapa perubahan baru berlaku penuh setelah mulai ulang.'
'restore.title' = 'Pulihkan status aplikasi dari cadangan'
'restore.none' = 'Tidak ada cadangan.'
'restore.pick' = 'Nomor cadangan (Enter = batal)'
'restore.nothing' = 'Semua aplikasi yang aktif saat pencadangan masih aktif.'
'restore.count' = '{0} aplikasi aktif saat pencadangan tetapi sekarang tidak:'
'restore.confirm' = 'Aktifkan lagi semuanya?'
'con.title' = 'Konsol perintah ADB'
'con.warn' = 'PERINGATAN: perintah yang diketik di sini langsung ke perangkat tanpa pengaman. Beberapa (uninstall, clear, settings put, rm, wipe...) bisa tak dapat dibatalkan atau membuat perangkat tak bisa dipakai, dan TIDAK dicatat untuk urungkan. Jalankan hanya perintah yang Anda pahami.'
'con.help' = 'Ketik perintah adb (mis. "shell pm list packages", "reboot") atau langsung perintah shell perangkat (mis. "pm list packages -d", "dumpsys battery"). "adb" dan perangkat ditambahkan otomatis. Esc menghentikan perintah yang berjalan (mis. logcat). Ketik exit untuk keluar.'
'con.accept' = 'Saya mengerti - buka konsol?'
'con.nointeractive' = 'Shell interaktif tidak didukung di sini - ketik perintah langsung.'
'con.nos' = 'Perangkat dipilih otomatis - jangan pakai "-s".'
'con.danger' = 'Perintah ini dapat mengubah atau menghapus sesuatu di perangkat dan mungkin tak dapat dibatalkan.'
'con.runanyway' = 'Tetap jalankan?'
'con.stopped' = 'Dihentikan.'
'main.files' = 'Kirim file dari PC ini ke folder Download TV'
'files.title' = 'Kirim file ke TV'
'files.explain' = 'Menyalin file atau seluruh folder dari PC ini ke folder Download perangkat (/sdcard/Download). Video, musik, foto, APK, dokumen - jenis file apa pun. Buka dengan pengelola file (mis. Material Files) atau pemutar seperti VLC atau Kodi.'
'files.pickfiles' = 'Pilih file'
'files.pickfolder' = 'Pilih seluruh folder'
'files.show' = 'Tampilkan isi folder Download TV'
'files.dialog' = 'Pilih file yang akan dikirim'
'files.folderdialog' = 'Pilih folder yang akan dikirim'
'files.space' = 'Ruang kosong di TV: {0} GB. Akan dikirim: {1} MB.'
'files.nospace' = 'Kemungkinan ruang kosong di TV tidak cukup.'
'files.esc' = 'File besar bisa lama. Esc membatalkan file saat ini.'
'files.sending' = 'Mengirim {0} ...'
'files.ok' = 'Terkirim: {0}'
'files.fail' = 'Tidak dapat mengirim: {0}'
'files.done' = '{0} item sekarang ada di {1} pada TV.'
'files.where' = 'Di TV: buka pengelola file (Material Files di "Pasang aplikasi berguna") atau VLC / Kodi dan buka Download.'
'files.listing' = 'Isi {0} di TV:'
'cat.games' = 'Game dan streaming game'
'inst.matvt.setup' = 'Menyiapkan MATVT: pertama izin tampil di atas aplikasi lain, lalu mengaktifkan layanannya...'
'inst.matvt.ok' = 'MATVT siap. Tombol Info di remote (atau tombol yang Anda setel) menampilkan / menyembunyikan kursor. Jika remote berhenti merespons, gunakan ATools > Urungkan, atau colok mouse USB dan matikan MATVT di Setelan > Aksesibilitas.'
'inst.matvt.fail' = 'Penyiapan MATVT tidak bisa diselesaikan otomatis. Di TV: pertama Setelan > Aplikasi > Akses aplikasi khusus > Tampilkan di atas aplikasi lain > MATVT: izinkan; baru kemudian Setelan > Aksesibilitas > MATVT: aktifkan.'
'dev.title' = 'Perangkat jenis apa yang Anda tangani?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV box...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind, dan TV lain dengan Alice)'
'dev.salute' = 'Salute TV - Sber  (TV StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, TV Fire TV Edition)'
'dev.phone' = 'Ponsel atau tablet Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Sistem TV lain (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - yang bisa dilakukan'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Ponsel / tablet Android'
'dev.detected' = 'Perangkat yang tersambung tampaknya: {0}.'
'dev.switch' = 'Beralih ke jenis perangkat ini (disarankan)?'
'main.devtype' = 'Jenis perangkat: {0}'
'main.changedev' = 'Ganti jenis perangkat'
'other.title' = 'Sistem TV lain'
'other.why' = 'Samsung Tizen, LG webOS, Roku, dan Hisense VIDAA tidak mengizinkan aplikasinya dikelola dari komputer (tanpa ADB). Alat pengembangnya memerlukan akun pabrikan dan tidak bisa menghapus atau menonaktifkan aplikasi sistem - jadi ATools tidak bisa membersihkannya. Namun Anda bisa mematikan pelacakan dan iklan di menunya (nama berbeda per model dan tahun):'
'other.tizen' = 'Samsung (Tizen): Setelan > Dukungan (atau Umum & Privasi) > Ketentuan & Privasi: matikan Layanan Informasi Tontonan, Iklan Berbasis Minat, dan Layanan Pengenalan Suara.'
'other.webos' = 'LG (webOS): Setelan > Semua Setelan > Umum > Sistem > Setelan Tambahan: matikan Live Plus dan Promosi Beranda. Di Perjanjian Pengguna, tarik Informasi Tontonan, Informasi Suara, dan Iklan Berbasis Minat.'
'other.roku' = 'Roku: Setelan > Privasi > Pengalaman Smart TV: matikan "Gunakan info dari input TV". Setelan > Privasi > Periklanan: aktifkan "Batasi pelacakan iklan".'
'other.vidaa' = 'Hisense (VIDAA): Setelan > Sistem / Dukungan > Privasi: matikan informasi tontonan (Konten Pintar / ACR) dan personalisasi iklan.'
'other.router' = 'Pemblokir iklan terbaik untuk TV ini: atur DNS router ke DNS pemblokir iklan seperti AdGuard DNS (94.140.14.14 dan 94.140.15.15), atau gunakan Pi-hole / AdGuard Home. Ini memblokir iklan dan pelacakan di semua perangkat di rumah.'
'other.android' = 'Jika TV Anda sebenarnya memakai Android TV / Google TV, YaOS, Salute TV, atau Fire OS, pilih jenis itu - semua fitur ATools berfungsi.'
'help.phone.1' = 'Setelan > Tentang ponsel: ketuk "Nomor build" 7 kali hingga tertulis Anda developer (Xiaomi: "Versi MIUI" / "Versi OS"; Samsung: Tentang ponsel > Informasi perangkat lunak > Nomor versi).'
'help.phone.2' = 'Setelan > Sistem > Opsi developer (Xiaomi: Setelan tambahan > Opsi pengembang): aktifkan "USB debugging". Xiaomi juga memerlukan "USB debugging (Setelan keamanan)" dan "Instal via USB" untuk memasang aplikasi (perlu akun Mi dan kartu SIM).'
'help.phone.3' = 'Hubungkan ponsel dengan kabel USB (pilih "Transfer file" jika ditanya) dan gunakan opsi [4] USB. Atau gunakan "Debugging nirkabel" (Android 11+) dengan opsi [3] - ponsel dan PC di Wi-Fi yang sama.'
'help.phone.4' = 'Terima "Izinkan USB debugging?" di ponsel dan centang "Selalu izinkan dari komputer ini".'
'help.phone.5' = 'Jika Windows tidak melihat ponsel: coba kabel / port USB lain; Samsung mungkin perlu driver USB Samsung, merek lain driver USB Google.'
'help.yaos.1' = 'Setelan > Perangkat > Tentang (nama bervariasi): tekan OK 7 kali pada nomor build untuk membuka opsi developer, lalu aktifkan "USB debugging" / "ADB".'
'help.yaos.2' = 'Di firmware 2025+ sakelarnya sering tidak ada. Banyak TV YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) memakai papan CVTE dengan menu teknisi: dengan remote IR yang punya tombol Menu, tahan Menu ~1 dtk, lepas, tekan Kiri Atas Kiri Atas, lalu Kembali (kode lain: Menu 1 1 4 7, atau Sumber 2 5 8 0). Lalu DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'BAHAYA: jangan ubah apa pun lagi di menu teknisi - Panel Type, LVDS, Shipping / Board Init, dan Aging mode dapat merusak gambar secara permanen.'
'help.yaos.4' = 'Setelah mengaktifkan ADB, cabut listrik TV ~10 detik. TV yang dibeli dengan langganan / cicilan memblokir pemasangan aplikasi sampai lunas.'
'help.yaos.5' = 'Cari IP TV di setelan jaringan atau router, lalu sambungkan dengan [1] atau [2]. Catatan: YaOS menyimpan aplikasi nonaktif dengan jeda - gunakan Mulai ulang di ATools (menunggu) alih-alih mencabut listrik.'
'help.salute.1' = 'StarOS 1.71+: salin ID perangkat dari Setelan > Tentang, masuk ke developers.sber.ru/studio dengan Sber ID yang sama, tambahkan perangkat di "Perangkat saya", aktifkan ADB di sana dan mulai ulang TV.'
'help.salute.2' = 'SberBox / StarOS di Android 13: ketuk nomor build 7 kali, lalu aktifkan debugging Wi-Fi. Port 5555 tertutup setiap mulai ulang - aktifkan lagi tiap kali.'
'help.salute.3' = 'Layar utama Salute TV tidak boleh dinonaktifkan (loop pemulihan tanpa akhir). ATools menggantinya hanya lewat layanan tombol Home dari launcher.'
'help.fire.1' = 'Setelan > Fire TV Saya > Tentang: tekan OK 7 kali pada nama perangkat hingga tertulis Anda developer.'
'help.fire.2' = 'Setelan > Fire TV Saya > Opsi developer: aktifkan "ADB debugging".'
'help.fire.3' = 'Alamat IP: Setelan > Fire TV Saya > Tentang > Jaringan. Fire OS tidak mengizinkan menonaktifkan layar utama Amazon; ATools memakai layanan tombol Home dari launcher.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Setelan > Kata sandi & keamanan > Otorisasi & pencabutan: cabut "msa". Setelan > Kata sandi & keamanan > Privasi > Layanan iklan: matikan iklan yang dipersonalisasi. Di Pengelola File, Keamanan, Musik, Video, Tema, Unduhan, dan Pembersih, buka setelannya dan matikan "Terima rekomendasi".'
'privp.samsung' = 'Samsung: Setelan > Privasi > Layanan Kustomisasi: mati. Setelan > Privasi > Setelan privasi lain > Iklan: hapus ID iklan. Tekan lama layar utama > geser ke kanan: matikan Samsung Free. Matikan notifikasi pemasaran di Galaxy Store dan aplikasi Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: matikan "Dapatkan rekomendasi" / "Rekomendasi konten" di setelan Pengelola File, Musik, Video, Toko Tema, App Market, dan browser; Setelan > Privasi > Iklan: mati.'
'privp.vivo' = 'Vivo: matikan rekomendasi di i Manager, V-Appstore, dan setelan browser; Setelan > Keamanan & privasi > Iklan: mati.'
'privp.transsion' = 'Tecno / Infinix / itel: matikan notifikasi dan rekomendasi di Phone Master, Palm Store, dan Phoenix. Telemetri sistem Transsion dikirim ke *.shalltry.com dan *.transsion-os.com - blokir domain ini dengan RethinkDNS (daftar blokir kustom).'
'privp.general' = 'Semua ponsel: Setelan > Google > Iklan: hapus ID iklan. Aktifkan DNS Pribadi pemblokir iklan (Penyesuaian > 1) - menghapus sebagian besar iklan di aplikasi sistem yang tak bisa dicopot. Untuk aplikasi yang harus tetap ada tapi menampilkan iklan, blokir internetnya dengan firewall RethinkDNS (Pasang aplikasi berguna).'
'uad.loading' = 'Memperbarui daftar pembersihan komunitas (Universal Android Debloater, ~3 MB)...'
'uad.failed' = 'Tidak bisa mengambil daftar komunitas - lanjut dengan daftar milik ATools.'
'uad.count' = 'Daftar komunitas: {0} paket dikenal.'
'scan.uadcat' = 'Daftar komunitas'
'scan.uadsum' = 'Daftar komunitas: {0} aplikasi terpasang lagi ditandai "disarankan dihapus", {1} ditandai "lanjutan".'
'scan.uadreview' = 'Tinjau sekarang {0} aplikasi "disarankan" dari daftar komunitas?'
'scan.uadadv' = 'Tinjau juga {0} aplikasi "lanjutan" (biasanya aman, tapi bisa menghapus fitur yang Anda pakai)?'
'lbl.repl' = 'Pengganti (di Pasang aplikasi berguna):'
'list.factory' = 'Menu servis / pabrik - jangan pernah dibuka (dapat mengubah setelan pabrik atau merusak input).'
'home.notallowed' = 'Di sistem ini layar utama bawaan tidak boleh dinonaktifkan (risiko loop pemulihan / boot). Launcher baru mengambil tombol Home lewat layanan aksesibilitasnya.'
'home.wifiowner' = 'Jaringan Wi-Fi tersimpan milik {0} - menonaktifkannya akan menghapusnya. Dibatalkan.'
'reboot.sync' = 'Menunggu 15 detik agar Android menyimpan perubahan sebelum mulai ulang...'
'dns.tvnote' = 'Di beberapa TV (terutama YaOS / Salute TV dan beberapa aplikasi streaming) DNS Pribadi merusak layanan - jika ada yang tak berfungsi, pilih Mati.'
'cat.adblock' = 'Pemblokir iklan'
'cat.replace' = 'Pengganti aplikasi sistem tanpa iklan'
'restore.thisdev' = 'perangkat ini'
'restore.showall' = 'Tampilkan cadangan semua perangkat'
'restore.nonefordev' = 'Belum ada cadangan perangkat ini - menampilkan cadangan semua perangkat (hanya aplikasi yang ada di perangkat ini yang diaktifkan lagi).'
'main.mic' = 'Mikrofon: aplikasi mana yang bisa mendengar, nyalakan / matikan'
'mic.title' = 'Mikrofon'
'mic.explain' = 'Setiap aplikasi di bawah meminta izin mikrofon ke Android. ON = bisa merekam saat berjalan; OFF menunjukkan alasannya tidak bisa. Perubahan dicatat dan dapat diurungkan (menu utama 9).'
'mic.tvnote' = 'Di kebanyakan TV, mikrofon ada di remote: tombol suara mengirim suara ke aplikasi asisten suara (ditandai di bawah). Memblokir aplikasi itu mematikan pencarian suara.'
'mic.reading' = 'Memeriksa akses mikrofon...'
'mic.sys.on' = 'Sakelar mikrofon sistem: ON'
'mic.sys.off' = 'Sakelar mikrofon sistem: OFF - tidak ada aplikasi yang bisa merekam'
'mic.sys.turnoff' = 'Matikan sakelar mikrofon sistem (memblokir semua aplikasi sekaligus)'
'mic.sys.turnon' = 'Nyalakan sakelar mikrofon sistem'
'mic.summary' = '{0} aplikasi bisa memakai mikrofon, {1} tidak.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (aplikasi nonaktif)'
'mic.off.revoked' = 'OFF (izin dicabut)'
'mic.off.blocked' = 'OFF (diblokir)'
'mic.main' = 'asisten suara'
'mic.lastused' = 'terakhir dipakai {0} lalu'
'mic.inuse' = 'SEDANG MEMAKAI MIKROFON'
'mic.none' = 'Tidak ada aplikasi terpasang yang meminta mikrofon.'
'mic.prompt' = 'Nomor aplikasi untuk detail, atau huruf'
'mic.allon' = 'Izinkan lagi mikrofon untuk semua aplikasi yang diblokir (mengaktifkan lagi asisten suara yang nonaktif)'
'mic.alloff' = 'Blokir mikrofon untuk semua aplikasi kecuali yang penting (panggilan, Bluetooth)'
'mic.allow' = 'Izinkan mikrofon'
'mic.block' = 'Blokir mikrofon (aplikasi tetap berjalan, hanya tidak bisa merekam)'
'mic.allowed' = 'Mikrofon diizinkan: {0}'
'mic.blocked' = 'Mikrofon diblokir: {0}'
'mic.failed' = 'Perangkat tidak menerima perubahan untuk {0}.'
'mic.essential' = 'Diperlukan untuk panggilan / headset Bluetooth - dibiarkan.'
'mic.perm' = 'Izin: {0}'
'mic.op' = 'Sakelar blokir (app-ops): {0}'
'mic.granted' = 'diberikan'
'mic.notgranted' = 'tidak diberikan'
'mic.sys.failed' = 'Perangkat tidak menerima perubahan (model ini mungkin tidak punya sakelar mikrofon sistem).'
'mic.done' = 'Selesai: {0} aplikasi diubah.'
'inst.tvbro.tip' = 'TV Bro: pemblokir iklan aktif secara bawaan (Setelan > Pemblokiran iklan: daftar filter, aktif / nonaktif). Memperbarui dirinya dari halaman GitHub - tanpa Play Store.'
'main.wake' = 'Kenapa TV menyala sendiri? (cek penyebab menyala)'
'main.remote' = 'Remote dan mengetik dari keyboard PC'
'main.net' = 'Pemakaian internet: aplikasi mana yang mengirim dan menerima data'
'main.bg' = 'Aktivitas latar belakang: hentikan aplikasi berjalan saat tidak dipakai'
'main.perms' = 'Izin: kamera, lokasi, kontak, file, tampilan di atas aplikasi...'
'wake.title' = 'Cek penyebab menyala: kenapa TV menyala?'
'wake.reading' = 'Membaca log daya, HDMI-CEC, dan peristiwa TV...'
'wake.uptime' = 'Berjalan {0} sejak start terakhir. Alasan start: {1}'
'wake.recentboot' = 'TV dimulai ulang {0} lalu - mulai ulang (misalnya pembaruan malam hari) bisa terlihat seperti menyala sendiri.'
'wake.power' = 'Layanan daya Android:'
'wake.reason.hdmi' = 'Penyalaan terakhir berasal dari HDMI-CEC: perangkat yang terhubung meminta TV menyala.'
'wake.reason.button' = 'Penyalaan terakhir berasal dari tombol (remote atau TV).'
'wake.reason.app' = 'Penyalaan terakhir diminta oleh aplikasi atau layanan sistem (cast, Google Home, timer...).'
'wake.cec' = 'Perintah HDMI-CEC "nyalakan" dari perangkat yang terhubung:'
'wake.cec.none' = 'Tidak ada perintah HDMI-CEC "nyalakan" di log terbaru TV.'
'wake.cec.from' = '{0} perintah menyalakan dari: {1}'
'wake.dev.play' = 'pemutar (PC, konsol, TV box)'
'wake.dev.rec' = 'perekam'
'wake.dev.tuner' = 'set-top box / tuner'
'wake.dev.audio' = 'soundbar / receiver AV'
'wake.dev.other' = 'perangkat HDMI lain'
'wake.screen' = 'Peristiwa layar nyala / mati terbaru:'
'wake.screen.none' = 'Log peristiwa tidak punya catatan layar nyala / mati (hanya menyimpan beberapa jam terakhir).'
'wake.alarms' = 'Aplikasi yang paling sering membangunkan prosesor TV (sejak start):'
'wake.tips' = 'Penyebab umum lain: cast atau "Tonton di TV" dari ponsel di rumah (Chromecast bawaan dapat membangunkan TV), rutinitas Google Home, timer nyala bawaan TV, siaga jaringan ("nyalakan lewat Wi-Fi / LAN" di setelan daya), dan pembaruan yang dipasang malam hari.'
'wake.opt.cec' = 'Setelan HDMI-CEC (cegah perangkat menyalakan TV)'
'wake.opt.bg' = 'Batasi aktivitas latar belakang aplikasi'
'remote.title' = 'Remote'
'remote.help' = 'Panah = gerak, Enter = OK, Esc / Backspace = Kembali, Home atau H = Beranda, + / - = volume, M = bisu, Spasi atau P = putar / jeda, I = info, S = setelan, T = ketik teks, Delete = hapus satu karakter, Q = keluar.'
'remote.typeprompt' = 'Teks yang diketik di TV (Enter = kirim, kosong = batal)'
'remote.ascii' = 'Input teks TV hanya menerima huruf Latin, angka, dan simbol - karakter lain dilewati.'
'remote.sent' = '{0} karakter diketik.'
'net.title' = 'Pemakaian internet per aplikasi'
'net.reading' = 'Membaca statistik jaringan...'
'net.none' = 'Perangkat ini tidak memberikan statistik jaringan per aplikasi.'
'net.since' = 'Data sejak {0}. Unduh (v) / unggah (^) per aplikasi, semua jaringan:'
'net.explain' = 'Aplikasi streaming mengunduh banyak - itu normal. Unggahan dari aplikasi yang tak pernah Anda pakai, atau aplikasi yang ditandai (kuning), biasanya berarti telemetri atau iklan.'
'net.total' = 'Total: {0} diunduh, {1} diunggah.'
'net.prompt' = 'Nomor aplikasi untuk tindakan, atau huruf'
'net.uid' = 'pengguna sistem {0}'
'bg.title' = 'Aktivitas latar belakang'
'bg.explain' = 'Aplikasi yang dibatasi tidak bisa menjalankan layanan atau tugas di latar belakang dan tidak bisa mulai sendiri; tetap berfungsi normal saat dibuka. Berguna untuk aplikasi bawaan yang tak bisa dinonaktifkan. Dicatat - urungkan lewat menu utama 9.'
'bg.reading' = 'Membaca setelan latar belakang...'
'bg.restricted' = 'DIBATASI'
'bg.normal' = 'normal'
'bg.none' = 'Tidak ada aplikasi yang disarankan - pakai S untuk mencari aplikasi apa pun.'
'bg.restrictall' = 'Batasi semua aplikasi yang disarankan'
'bg.unrestrictall' = 'Cabut semua pembatasan latar belakang'
'bg.search' = 'Cari aplikasi terpasang apa pun'
'bg.searchprompt' = 'Sebagian nama paket'
'bg.nomatch' = 'Tidak ada aplikasi terpasang yang cocok.'
'bg.done.on' = 'Latar belakang dibatasi: {0}'
'bg.done.off' = 'Latar belakang diizinkan: {0}'
'bg.failed' = 'Perangkat tidak menerima perubahan untuk {0}.'
'bg.skip' = '{0}: dilewati (layar utama, keyboard, asisten suara, dipasang oleh ATools, atau penting).'
'bg.count' = '{0} aplikasi diubah.'
'perm.title' = 'Izin'
'perm.explain' = 'Aplikasi mana yang bisa memakai fitur sensitif. Pilih grup untuk melihat aplikasinya. Memblokir mencabut izin dan juga memblokirnya di app-ops, sehingga aplikasi tidak bisa begitu saja mendapatkannya lagi. Dicatat - urungkan lewat menu utama 9.'
'perm.reading' = 'Membaca izin...'
'perm.g.camera' = 'Kamera'
'perm.g.location' = 'Lokasi'
'perm.g.contacts' = 'Kontak'
'perm.g.files' = 'Foto, video, dan file'
'perm.g.overlay' = 'Tampil di atas aplikasi lain'
'perm.g.install' = 'Memasang aplikasi lain'
'perm.g.sms' = 'Pesan SMS'
'perm.g.calls' = 'Log panggilan'
'perm.g.phone' = 'Identitas ponsel (IMEI, nomor)'
'perm.g.mic' = 'Mikrofon (membuka layar Mikrofon)'
'perm.count' = '{0} punya akses, {1} tidak'
'perm.access' = 'AKSES'
'perm.blocked' = 'tanpa akses'
'perm.none' = 'Tidak ada aplikasi terpasang yang meminta ini.'
'perm.allow' = 'Izinkan'
'perm.block' = 'Blokir'
'perm.allowed' = 'Diizinkan: {0}'
'perm.blockdone' = 'Diblokir: {0}'
'perm.blockall' = 'Blokir untuk semua aplikasi di daftar kecuali yang penting'
'mic.rec' = 'Pengenal suara: aplikasi yang mengubah suara menjadi teks'
'mic.rec.title' = 'Pengenal suara'
'mic.rec.explain' = 'Aplikasi seperti SmartTube mengirim suara Anda ke aplikasi ini untuk diubah jadi teks. Pengenal Google mungkin butuh Google TV Home; pengenal offline seperti FUTO Voice Input berjalan tanpanya. Dicatat - urungkan lewat menu utama 9.'
'mic.rec.current' = 'Pengenal suara saat ini: {0}'
'mic.rec.none' = 'Tidak ada pengenal suara di perangkat ini.'
'mic.rec.done' = 'Pengenal suara disetel ke {0}.'
'inst.futo.tip' = 'FUTO Voice Input: buka sekali di perangkat untuk menyelesaikan penyiapan dan mengunduh model suara. Lalu pilih di Mikrofon > V (pengenal suara). Jika Android bertanya aplikasi mana untuk input suara, pilih FUTO Voice Input. Jika tidak mendengar apa pun, TV tidak meneruskan mikrofon remote kepadanya - kembalikan ke Google di tempat yang sama.'
'main.open' = 'Buka aplikasi di TV'
'open.title' = 'Buka aplikasi'
'open.prompt' = 'Nomor aplikasi untuk dibuka, atau teks untuk menyaring daftar (Enter = kembali)'
'open.filter' = 'Filter: "{0}" ({1} aplikasi)'
'open.none' = 'Tidak ada aplikasi yang cocok.'
'con.exit' = 'Untuk kembali ke menu utama: ketik exit, atau tekan Esc di baris kosong, atau Ctrl+C. Panah atas / bawah = perintah sebelumnya.'
}


$Script:Strings['it'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[S/n]'
'yn.no' = '[s/N]'
'yn.invalid' = 'Rispondi s (sì) o n (no).'
'key.invalid' = 'Scegli tra:'
'pause' = 'Premi Invio per continuare'
'choice' = 'La tua scelta'
'back' = 'Indietro'
'cancelled' = 'Annullato.'
'invalid.number' = 'Numero non valido.'
'continue.anyway' = 'Continuare comunque?'
'installed' = 'installata'
'downloading' = 'Download in corso...'
'download.failed' = 'Download non riuscito:'
'report.saved' = 'Salvato in: {0}'
'log.fail' = 'Impossibile scrivere il registro delle modifiche.'
'tv.refused' = 'Il televisore ha rifiutato:'
'bye' = 'Disconnesso. Per sicurezza puoi disattivare di nuovo il "Debug USB" sul televisore (Impostazioni > Sistema > Opzioni sviluppatore).'
'start.reconnect' = 'Riconnessione all''ultimo televisore ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB è lo strumento ufficiale di Google per comunicare con i dispositivi Android. È una cartella portatile (circa 7 MB) estratta accanto a questo programma - nulla viene installato in Windows. Scaricandolo accetti la licenza Platform-Tools di Google.'
'adb.download' = 'Scaricarlo ora?'
'adb.needed' = 'Questa azione richiede ADB.'
'adb.notfound' = 'adb.exe non trovato dopo l''estrazione.'
'adb.ready' = 'ADB è pronto.'
'adb.sigok' = 'La firma di adb.exe è valida ({0}).'
'adb.signo' = 'Impossibile verificare la firma di adb.exe ({0}).'
'find.nolan' = 'Nessuna scheda di rete domestica trovata (solo VPN / virtuali). Inserisci invece l''indirizzo IP del televisore.'
'find.scanning' = 'Ricerca di dispositivi Android su {0} ...'
'find.none' = 'Nessun televisore trovato. Controlla che il "Debug USB" sia attivo e che il televisore sia sulla stessa rete, oppure inserisci il suo indirizzo IP.'
'find.found' = 'Trovato:'
'find.pick' = 'Numero a cui connettersi (Invio = 1)'
'conn.title' = 'Connettiti a un televisore'
'conn.last' = 'Connettiti all''ultimo televisore ({0})'
'conn.search' = 'Cerca automaticamente nella mia rete'
'conn.typeip' = 'Inserisci l''indirizzo IP del televisore'
'conn.pair' = 'Associa con codice ("Debug wireless", firmware più recenti)'
'conn.usb' = 'Dispositivo collegato con cavo USB'
'conn.help' = 'Come attivo il debug sul televisore?'
'conn.ipprompt' = 'Indirizzo IP (es. 192.168.1.23 o 192.168.1.23:5555)'
'conn.connecting' = 'Connessione a {0} ...'
'conn.unreachable' = 'Impossibile raggiungere il televisore a quell''indirizzo.'
'conn.unreachable.hint' = 'Controlla l''IP, che il televisore sia acceso e il debug attivo. Il "Debug wireless" usa un''altra porta - usa la ricerca o l''associazione.'
'conn.lookattv' = 'Guarda il televisore: dovrebbe comparire "Consentire il debug USB?".'
'conn.allow' = 'Spunta "Consenti sempre da questo computer" e scegli Consenti. Attendo fino a 2 minuti...'
'conn.notauth' = 'Il televisore non ha autorizzato questo PC.'
'conn.notauth.hint' = 'Se non è comparsa alcuna finestra, disattiva e riattiva il debug sul televisore e riprova.'
'conn.ok' = 'Connesso a {0}.'
'conn.lost' = 'Connessione al televisore persa - riconnessione...'
'usb.none' = 'Nessun dispositivo USB trovato.'
'pair.explain' = 'Sul televisore: Opzioni sviluppatore > Debug wireless > "Associa dispositivo con codice di associazione". Mostra IP:porta e un codice di 6 cifre.'
'pair.hostport' = 'IP:porta mostrato nella finestra di associazione'
'pair.code' = 'Codice di 6 cifre'
'pair.ok' = 'Associato.'
'pair.next' = 'Ora usa l''IP:porta mostrato nella schermata principale del Debug wireless (porta diversa).'
'pair.connectport' = 'IP:porta della schermata principale del Debug wireless'
'pair.fail' = 'Associazione non riuscita. I codici scadono presto - riapri la finestra di associazione e riprova.'
'help.title' = 'Attivare il debug (una volta sola)'
'help.1' = '1. Impostazioni > Sistema > Info (o Preferenze dispositivo > Info). Premi OK 7 volte su "Build" / "Build del sistema operativo Android TV" finché dice che sei uno sviluppatore.'
'help.2' = '2. Impostazioni > Sistema > Opzioni sviluppatore: attiva "Debug USB". Su molti televisori questo consente anche le connessioni di rete sulla porta 5555.'
'help.3' = '3. Se c''è invece "Debug wireless", attivalo e usa l''opzione di associazione.'
'help.4' = '4. IP del televisore: Impostazioni > Rete e Internet > la tua rete. Se non riesci ad aprire le Impostazioni, guarda l''elenco dei dispositivi del router.'
'help.5' = '5. PC e televisore devono stare sulla stessa rete domestica. Le app VPN sul PC possono bloccare le connessioni locali - consenti l''accesso alla LAN o mettile in pausa.'
'help.6' = '6. Alla prima connessione il televisore mostra "Consentire il debug USB?": spunta "Consenti sempre" e scegli Consenti.'
'help.7' = 'Quando hai finito puoi disattivare di nuovo il debug - è la scelta più sicura.'
'main.connected' = 'Connesso: {0}  ({1})  Android {2}'
'main.notconnected' = 'Nessun televisore connesso - scegli [1], oppure qualsiasi azione e verrà chiesto.'
'main.connect' = 'Connettiti a un televisore / cambia televisore'
'main.scan' = 'Cerca adware, malware e bloatware'
'main.list' = 'App installate - elenco completo con descrizioni (gestisci le app)'
'main.install' = 'Installa app utili (scaricate da questo PC, senza Play Store)'
'main.apk' = 'Installa un file APK / APKS / XAPK da questo PC'
'main.home' = 'Schermata Home: sostituisci il launcher / disattiva quello originale'
'main.tweaks' = 'Regolazioni: DNS anti-pubblicità, accensione HDMI-CEC, animazioni, cache'
'main.backup' = 'Backup dello stato delle app e delle impostazioni'
'main.undo' = 'Annulla le modifiche fatte da questo programma'
'main.restore' = 'Ripristina lo stato delle app da un backup'
'main.console' = 'Console comandi ADB (avanzato)'
'main.emergency' = 'EMERGENZA: nessuna schermata Home / Impostazioni non raggiungibili'
'main.reboot' = 'Riavvia il televisore'
'main.lang' = 'Lingua'
'main.quit' = 'Esci'
'reboot.confirm' = 'Riavviare il televisore ora?'
'reboot.done' = 'Il televisore si sta riavviando. Attendi circa un minuto prima della prossima azione.'
'state.enabled' = 'attiva'
'state.disabled' = 'disattivata'
'state.removed' = 'rimossa per l''utente'
'state.absent' = 'non installata'
'src.preinstalled' = 'preinstallata'
'lbl.package' = 'Pacchetto'
'lbl.type' = 'Tipo'
'lbl.risk' = 'Rischio'
'lbl.state' = 'Stato'
'lbl.source' = 'Origine'
'lbl.version' = 'Versione'
'lbl.whatitis' = 'Cos''è:'
'lbl.youlose' = 'Perdi:'
'act.disable' = 'Disattiva'
'act.enable' = 'Attiva'
'act.remove' = 'Rimuovi per l''utente (reversibile)'
'act.uninstall' = 'Disinstalla completamente'
'act.restore' = 'Reinstalla (copia di fabbrica)'
'act.skip' = 'Salta'
'act.stop' = 'Stop'
'act.open' = 'Apri sul televisore'
'act.forcestop' = 'Forza l''arresto ora'
'act.settings' = 'Apri la sua pagina impostazioni sul televisore'
'act.cleardata' = 'Cancella tutti i suoi dati (irreversibile)'
'app.disabled' = 'Disattivata (annulla: menu principale 9).'
'app.enabled' = 'Attivata.'
'app.removed' = 'Rimossa per questo utente (annulla: menu principale 9).'
'app.restored' = 'Reinstallata.'
'app.uninstalled' = 'Disinstallata.'
'app.tryremove' = 'Provare invece "rimuovi per l''utente" (anch''essa reversibile)?'
'app.backupapk' = 'Conservare prima una copia del suo APK (così l''annullamento può reinstallarla)?'
'app.nolaunch' = 'Questa app non ha una schermata da aprire su un televisore.'
'app.opened' = 'Aperta sul televisore.'
'app.stopped' = 'Arrestata.'
'app.settingsopen' = 'La sua pagina impostazioni è aperta sul televisore.'
'app.clearwarn' = 'Questo elimina per sempre dati, accessi e impostazioni dell''app. Non si può annullare.'
'app.cleared' = 'Dati cancellati.'
'home.iscurrent' = 'Questa app è la SCHERMATA HOME ATTUALE. Disattivarla senza un''altra Home lascia il televisore senza schermata Home (usa l''opzione EMERGENZA per ripararlo).'
'backup.title' = 'Backup'
'backup.explain' = 'Salva l''elenco completo delle app (attive / disattivate) e tutte le impostazioni Android in backups\<dispositivo>\<data e ora> su questo PC. Il menu principale 0 può riportare ogni app allo stato salvato qui.'
'backup.saved' = 'salvato {0}'
'backup.askapk' = 'Copiare anche i file APK delle app installate da te? (può richiedere tempo)'
'backup.apkok' = '{0} file APK di {1} salvati'
'backup.apkfail' = 'Impossibile copiare l''APK di {0}.'
'backup.done' = 'Backup salvato in: {0}'
'scan.title' = 'Cerca adware, malware e bloatware'
'scan.reading' = 'Lettura dell''elenco delle app...'
'scan.noread' = 'Impossibile leggere l''elenco delle app.'
'scan.checksec' = 'Controlli di sicurezza in corso...'
'scan.summary' = 'App: {0}.  Adware / bloatware noti: {1}.  Segnalazioni di sicurezza: {2}.  Nomi sospetti: {3}.'
'scan.sechead' = 'Controlli di sicurezza:'
'scan.secfinding' = 'Segnalazione di sicurezza'
'scan.unrecognised' = 'Sconosciuta'
'scan.unrec.info' = 'Non presente negli elenchi del programma. Il nome fa pensare a pubblicità, tracciamento o consigli - disattivala solo se sei sicuro.'
'scan.unrec.lose' = 'Sconosciuto - forse nulla, forse una funzione del produttore.'
'scan.nothing' = 'Nessun elemento attivo da gestire.'
'scan.review' = 'Esaminare ora uno per uno i {0} elementi attivi?'
'scan.keys' = 'D = disattiva (consigliato; resta sul dispositivo ma non viene mai eseguita), R = rimuovi per l''utente (reversibile), U = disinstalla completamente (app installate da te), Invio = salta, Q = stop.'
'scan.notfactory' = 'Installata a parte - non fa parte del software di fabbrica.'
'scan.done' = 'Revisione terminata.'
'scan.updatenote' = 'I grandi aggiornamenti firmware a volte riattivano le app disattivate - ripeti la scansione dopo.'
'sec.fakesys' = '{0}: ha il nome di un componente di sistema Android / Google ma è stata installata a parte - un tipico travestimento dei malware.'
'sec.access' = '{0} ha l''accesso di accessibilità: può leggere tutto lo schermo e premere pulsanti. Va bene per launcher / rimappatori scelti da te.'
'sec.notif' = '{0} può leggere tutte le notifiche.'
'sec.admin' = '{0} è amministratore del dispositivo (può bloccarlo e impedire la disinstallazione).'
'sec.overlay' = '{0} può sovrapporsi alle altre app (modo comune per mostrare pubblicità pop-up).'
'sec.installer' = '{0} ha il permesso di installare altre app.'
'sec.sideload' = '{0} è stata installata al di fuori di uno store di app.'
'sec.vo1d' = 'Nella partizione di sistema sono stati trovati file del malware per TV box Android.Vo1d. Disattivare le app non lo rimuove - installa il firmware ufficiale del produttore.'
'sec.root' = 'Il dispositivo ha il root (esiste "su"). Va bene solo se l''hai fatto tu.'
'list.title' = 'App installate'
'list.reading' = 'Lettura di tutte le app installate (qualche secondo)...'
'list.legend' = 'ON / OFF / DEL = stato.  SYS = app di fabbrica, SYS+ = app di fabbrica aggiornata, USER = installata dopo.  Giallo = adware/bloat, rosso = sospetta.'
'list.status' = 'Mostrate {0} di {1} app ({2}). Descrizioni note per {3}.'
'list.textfilter' = 'Filtro testo: "{0}"'
'list.f.USER' = 'installate da te + segnalate'
'list.f.ALL' = 'tutte le app'
'list.f.SYS' = 'app di fabbrica'
'list.f.OFF' = 'disattivate / rimosse'
'list.find' = 'Cerca testo'
'list.export' = 'Esporta in CSV'
'list.refresh' = 'Aggiorna'
'list.prompt' = 'Numero dell''app per dettagli/azioni, o una lettera'
'list.findprompt' = 'Testo da cercare (Invio = cancella)'
'list.nodesc' = 'Nessuna descrizione nota per questo pacchetto.'
'list.essential' = 'È un componente di sistema essenziale. Modificarlo può rendere inutilizzabile il dispositivo.'
'cat.launchers' = 'Schermate Home (launcher)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Browser'
'cat.media' = 'Video e media'
'cat.tools' = 'Strumenti'
'inst.title' = 'Installa app utili'
'inst.explain' = 'Questo PC scarica ogni app dalla sua fonte ufficiale (GitHub dello sviluppatore, F-Droid o sito ufficiale) e la installa direttamente sul dispositivo. Non servono Play Store né account Google. Queste app non si aggiornano dal Play Store - riesegui questa opzione per aggiornarle.'
'inst.prompt' = 'Numero/i da installare (es. 2 oppure 2,7,9), B = indietro'
'inst.skiptok' = '"{0}" saltato'
'inst.already' = 'Già installata ({0}).'
'inst.update' = 'Scaricare e reinstallare l''ultima versione (aggiornamento)?'
'inst.abi' = 'Tipo di processore: {0}'
'inst.fdroid' = 'F-Droid: versione {0}'
'inst.fdroidnone' = 'F-Droid non ha una build per questo processore.'
'inst.ghrelease' = 'Release GitHub {0}, file {1}'
'inst.noapkasset' = 'L''ultima release GitHub ({0}) non contiene file APK.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Download non trovato:'
'inst.downloading' = 'Download di {0}'
'inst.toosmall' = 'Il file scaricato è troppo piccolo - non è un''app.'
'inst.saved' = 'Salvato {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Installazione sul dispositivo...'
'inst.failed' = 'Installazione non riuscita:'
'inst.ok' = 'Installata: {0}'
'inst.okupdate' = 'Installata (aggiornata un''app già presente).'
'inst.updatenote' = 'Per aggiornare in seguito, riesegui questa opzione (le impostazioni restano).'
'inst.opennow' = 'Aprirla ora sul dispositivo?'
'inst.tryplay' = 'Aprire invece la pagina del Play Store sul dispositivo?'
'inst.playopen' = 'La pagina del Play Store è aperta sul dispositivo.'
'inst.e.sig' = 'È installata una copia da un''altra fonte (es. Play Store) con firma diversa. Disinstallala prima.'
'inst.e.abi' = 'Questo file è per un altro tipo di processore.'
'inst.e.sdk' = 'L''app richiede una versione di Android più recente di quella del dispositivo.'
'inst.e.space' = 'Spazio libero insufficiente. Prova Regolazioni > svuota cache, o disinstalla delle app.'
'inst.e.downgrade' = 'È già installata una versione più recente.'
'inst.e.parse' = 'Il file non è un''app valida, è danneggiato o è un pacchetto da installare come .apks / .xapk.'
'apk.title' = 'Installa un file di app da questo PC'
'apk.warn' = 'Installa solo file dal sito ufficiale o dal GitHub dello sviluppatore. Gli APK da siti di download qualsiasi sono la fonte principale di adware. Supportati: .apk (una o più parti insieme), pacchetti .apks e .xapk.'
'apk.dialog' = 'Scegli il/i file di app da installare'
'apk.typepath' = 'Nessun file scelto nella finestra - puoi anche incollare o trascinare il file in questa finestra.'
'apk.path' = 'Percorso del file (più file: "percorso1" "percorso2")'
'apk.notfound' = 'File non trovato: {0}'
'apk.apkm' = 'I file .apkm sono cifrati da APKMirror e non si installano direttamente - scarica la versione .apk o .apks.'
'apk.confirm' = 'Installare ora?'
'apk.multi' = 'Più file .apk: installati insieme come un''unica app divisa.'
'apk.bundleparts' = 'Pacchetto aperto: installo {0} parte/i adatta/e a questo dispositivo.'
'apk.emptybundle' = 'Nessun file di app nel pacchetto.'
'apk.bundlefail' = 'Impossibile aprire il pacchetto:'
'apk.obb' = 'Dati di gioco aggiuntivi (OBB) copiati.'
'home.title' = 'Schermata Home (launcher)'
'home.explain' = 'Scegli una schermata Home senza pubblicità. Il programma la scarica su questo PC, la installa, fa aprire il tasto Home su di essa e - se la Home originale non cede il tasto Home - può disattivare quella originale (risparmia memoria, con controllo di sicurezza automatico).'
'home.current' = 'Schermata Home attuale: {0}'
'home.currentmark' = 'Home attuale'
'home.nohome' = 'ripiego d''emergenza - non è una vera schermata Home!'
'home.otherinstalled' = 'Altra app di schermata Home installata su questo televisore.'
'home.stockdisabled' = 'Schermate Home originali disattivate: {0}'
'home.menu.disablestock' = 'Disattiva ora la schermata Home originale (il launcher attuale resta)'
'home.menu.restore' = 'Riattiva la schermata Home originale'
'home.needother' = 'Configura prima un altro launcher (scegline uno dall''elenco).'
'home.installing' = 'Installazione di {0}...'
'home.notinstalled' = 'Impossibile installare il launcher.'
'home.openonce' = 'Apertura una prima volta per completare la configurazione (accetta le richieste sul televisore)...'
'home.setting' = 'Impostazione come schermata Home predefinita...'
'home.isdefault' = '{0} è ora l''app Home predefinita.'
'home.rejected' = 'Il sistema non ha accettato un''altra app Home predefinita (normale su Google TV).'
'home.testing' = 'Test: pressione del tasto Home del televisore...'
'home.works' = 'Il tasto Home apre la nuova schermata Home.'
'home.stillopens' = 'Il tasto Home apre ancora: {0}'
'home.offerstock' = 'La schermata Home originale è ancora installata e gira in background. Disattivarla libera memoria e impedisce il caricamento delle sue pubblicità / consigli.'
'home.disablestock.q' = 'Disattivare anche la schermata Home originale?'
'home.options' = 'La schermata Home originale tiene il tasto Home. Scegli come risolvere:'
'home.opt.disable' = 'Disattiva la schermata Home originale (più affidabile, libera memoria; controllo automatico)'
'home.opt.override' = 'Tieni l''originale e lascia che il nuovo launcher intercetti il tasto Home (servizio di accessibilità)'
'home.opt.leave' = 'Lascia così'
'home.override.on' = 'Servizio del tasto Home attivato.'
'home.override.projectivy' = 'In Projectivy: Impostazioni > Generali > "Override current launcher" deve essere ATTIVO.'
'home.override.tvlauncher' = 'Nelle impostazioni di TV Launcher attiva "Home key override".'
'home.override.manual' = 'Apri le impostazioni del launcher, attiva l''intercettazione del tasto Home, poi premi Home.'
'home.override.none' = '{0} non ha un servizio per il tasto Home - usa l''opzione 1.'
'home.notahome' = '{0} non è un''app di schermata Home.'
'home.nostock' = 'Nessuna schermata Home originale attiva.'
'home.disablestock.title' = 'Disattiva la schermata Home originale'
'home.stocklist' = 'Verrà disattivato: {0}'
'home.disablestock.warn' = 'Perdi consigli, pubblicità e scorciatoie del produttore della Home originale (su Google TV anche la scelta del profilo e la scheda "Per te"). App, Play Store, ingressi e ricerca vocale continuano a funzionare. Le Impostazioni andranno poi aperte dal nuovo launcher.'
'home.settingsvisible' = 'Le Impostazioni del televisore sono nell''elenco app, il nuovo launcher può aprirle.'
'home.settingshidden' = 'Le Impostazioni del televisore NON sono nell''elenco app. Usa un launcher con un proprio pulsante Impostazioni (Projectivy ce l''ha) o il menu principale E > apri Impostazioni.'
'home.emergencynote' = 'Se qualcosa va storto: il menu principale [E] EMERGENZA riattiva la schermata Home originale.'
'home.disablestock.confirm' = 'Disattivarla ora?'
'home.stockoff' = 'Schermata Home originale disattivata ({0} app). Il nuovo launcher è la tua schermata Home.'
'home.safety' = 'Controllo di sicurezza fallito: il nuovo launcher non è subentrato. Riattivo la schermata Home originale...'
'home.restoredstock' = 'Schermata Home originale ripristinata.'
'emerg.title' = 'EMERGENZA - nessuna schermata Home / nessuna Impostazione'
'emerg.explain' = 'Usala se il televisore mostra uno schermo nero o "nessuna app Home", o se non riesci ad aprire le Impostazioni (ad esempio dopo aver disattivato a mano il launcher originale).'
'emerg.noconn' = 'Non connesso. Trova l''IP del televisore nell''elenco dispositivi del router e usa "Inserisci l''indirizzo IP". Se usavi il "Debug wireless", usa la ricerca di rete (trova la porta casuale). Senza connessione: premi il tasto Impostazioni / ingranaggio del telecomando, il pannello del tasto Sorgente, o di'' "apri impostazioni" all''Assistente, poi Impostazioni > App > Mostra tutte le app > Mostra app di sistema > la tua app Home > Attiva.'
'emerg.opt.home' = 'Riattiva la/e schermata/e Home originale/i e ripara il tasto Home'
'emerg.opt.settings' = 'Apri ora le Impostazioni sullo schermo'
'emerg.opt.undoall' = 'Annulla le modifiche fatte da questo programma'
'emerg.enabled' = 'Riattivato: {0}'
'emerg.result' = '{0} app originali riattivate. Lo schermo ora mostra: {1}'
'emerg.settingsopen' = 'Le Impostazioni dovrebbero ora essere aperte sul televisore.'
'tw.title' = 'Regolazioni'
'tw.dns' = 'Blocca la pubblicità su tutto il dispositivo con il DNS privato'
'tw.cec' = 'HDMI-CEC: impedisci ad altri apparecchi di accendere il televisore'
'tw.anim' = 'Velocità delle animazioni (menu più rapidi)'
'tw.cache' = 'Svuota la cache di tutte le app (libera spazio, sicuro)'
'tw.privacy' = 'Elenco di controllo della privacy'
'tw.anim.off' = 'disattivate'
'tw.anim.normal' = 'normale'
'tw.anim.done' = '{0} di 3 impostazioni di animazione modificate.'
'tw.cache.done' = 'Cache delle app svuotate.'
'dns.old' = 'Il DNS privato richiede Android 9 o successivo.'
'dns.current' = 'Attuale: modalità={0}, server={1}'
'dns.explain' = 'Il DNS privato fa risolvere tutti gli indirizzi web del dispositivo da un server filtrante che blocca i domini di pubblicità e tracciamento - in ogni app. Non blocca la pubblicità servita dagli stessi server del video (YouTube). Se qualcosa smette di funzionare, scegli "disattivato".'
'dns.adguard' = 'blocca pubblicità e tracker'
'dns.mullvad' = 'blocca pubblicità e tracker'
'dns.custom' = 'Nome host DNS-over-TLS personalizzato'
'dns.off' = 'Disattivato (DNS normale)'
'dns.hostprompt' = 'Nome host (es. dns.example.com)'
'dns.badhost' = 'Non è un nome host valido.'
'dns.ok' = 'DNS privato impostato su {0}.'
'dns.fail' = 'Il dispositivo non ha accettato l''impostazione.'
'dns.offok' = 'DNS privato disattivato.'
'cec.state' = 'CEC attivo: {0}  accensione da comando HDMI: {1}  (impostazioni globali: {2} / {3})'
'cec.explain' = 'Console, soundbar, ricevitori e alcuni PC inviano comandi HDMI-CEC che accendono il televisore. I produttori possono avere un menu apposito (T-Link, Bravia Sync, Anynet+...) - controlla anche quello.'
'cec.nowake' = 'Tieni il CEC ma impedisci agli apparecchi di accendere il televisore'
'cec.off' = 'Disattiva completamente l''HDMI-CEC'
'cec.on' = 'Riattiva completamente l''HDMI-CEC'
'cec.done' = 'Fatto.'
'cec.fail' = 'Questo televisore non consente la modifica dal PC - usa il suo menu.'
'priv.1' = '1. Impostazioni > Privacy > Annunci: elimina o reimposta l''ID pubblicità e rifiuta gli annunci personalizzati.'
'priv.2' = '2. Impostazioni > Privacy > Utilizzo e diagnostica: disattiva.'
'priv.3' = '3. Impostazioni > Privacy > Posizione: disattiva se non serve.'
'priv.4' = '4. Menu privacy del produttore (spesso in Impostazioni > Privacy, Sistema o "Contratto utente"): revoca il consenso a "informazioni di visione", ACR / riconoscimento dei contenuti e programmi di "miglioramento dell''esperienza".'
'priv.5' = '5. Google TV: Impostazioni > Account > il tuo account > "Modalità solo app" rimuove tutte le righe di consigli.'
'priv.6' = '6. Impostazioni > App > Sicurezza > Origini sconosciute: non consentire a nessuna app di installarne altre se non serve.'
'undo.title' = 'Annulla modifiche'
'undo.none' = 'Niente da annullare per questo dispositivo.'
'undo.all' = 'Annulla tutto'
'undo.one' = 'Una alla volta'
'undo.pick' = 'Scegli i numeri'
'undo.pickprompt' = 'Numeri da annullare (es. 1,3)'
'undo.ask' = 'Annullare {0} {1}?'
'undo.done' = 'Annullato: {0} {1}'
'undo.fail' = 'Impossibile annullare: {0} {1}'
'undo.noapk' = 'Nessun backup APK di {0} - reinstallala dalla sua fonte (menu Installa app o Play Store).'
'undo.restartnote' = 'Alcune modifiche hanno pieno effetto solo dopo un riavvio.'
'restore.title' = 'Ripristina lo stato delle app da un backup'
'restore.none' = 'Nessun backup trovato.'
'restore.pick' = 'Numero del backup (Invio = annulla)'
'restore.nothing' = 'Tutte le app attive al momento del backup sono ancora attive.'
'restore.count' = '{0} app erano attive al momento del backup ma ora non lo sono:'
'restore.confirm' = 'Riattivarle tutte?'
'con.title' = 'Console comandi ADB'
'con.warn' = 'ATTENZIONE: i comandi digitati qui vanno direttamente al dispositivo, senza rete di sicurezza. Alcuni (uninstall, clear, settings put, rm, wipe...) possono essere irreversibili o rendere il dispositivo inutilizzabile, e NON vengono registrati per l''annullamento. Esegui solo comandi che capisci.'
'con.help' = 'Digita un comando adb (es. "shell pm list packages", "reboot") o direttamente un comando shell del dispositivo (es. "pm list packages -d", "dumpsys battery"). "adb" e il dispositivo vengono aggiunti in automatico. Esc ferma un comando in corso (es. logcat). Digita exit per uscire.'
'con.accept' = 'Ho capito - aprire la console?'
'con.nointeractive' = 'La shell interattiva non è supportata qui - digita i comandi direttamente.'
'con.nos' = 'Il dispositivo viene scelto automaticamente - ometti "-s".'
'con.danger' = 'Questo comando può modificare o eliminare cose sul dispositivo e potrebbe essere irreversibile.'
'con.runanyway' = 'Eseguirlo comunque?'
'con.stopped' = 'Fermato.'
'main.files' = 'Invia file da questo PC alla cartella Download del televisore'
'files.title' = 'Invia file al televisore'
'files.explain' = 'Copia file o intere cartelle da questo PC nella cartella Download del dispositivo (/sdcard/Download). Video, musica, foto, APK, documenti - qualsiasi tipo di file. Aprili con un file manager (es. Material Files) o un lettore come VLC o Kodi.'
'files.pickfiles' = 'Scegli file'
'files.pickfolder' = 'Scegli un''intera cartella'
'files.show' = 'Mostra il contenuto della cartella Download del televisore'
'files.dialog' = 'Scegli il/i file da inviare'
'files.folderdialog' = 'Scegli la cartella da inviare'
'files.space' = 'Spazio libero sul televisore: {0} GB. Da inviare: {1} MB.'
'files.nospace' = 'Probabilmente non c''è abbastanza spazio libero sul televisore.'
'files.esc' = 'I file grandi possono richiedere tempo. Esc annulla il file corrente.'
'files.sending' = 'Invio di {0} ...'
'files.ok' = 'Inviato: {0}'
'files.fail' = 'Impossibile inviare: {0}'
'files.done' = '{0} elemento/i ora si trovano in {1} sul televisore.'
'files.where' = 'Sul televisore: apri un file manager (Material Files in "Installa app utili") o VLC / Kodi e vai in Download.'
'files.listing' = 'Contenuto di {0} sul televisore:'
'cat.games' = 'Giochi e streaming di giochi'
'inst.matvt.setup' = 'Configurazione di MATVT: prima il permesso di sovrapposizione, poi attivazione del servizio...'
'inst.matvt.ok' = 'MATVT è pronto. Il tasto Info del telecomando (o il tasto impostato) mostra e nasconde il puntatore. Se il telecomando smette di rispondere, usa ATools > Annulla, oppure collega un mouse USB e disattiva MATVT in Impostazioni > Accessibilità.'
'inst.matvt.fail' = 'Impossibile completare automaticamente la configurazione di MATVT. Sul televisore: prima Impostazioni > App > Accesso speciale per le app > Mostra sopra altre app > MATVT: consenti; solo dopo Impostazioni > Accessibilità > MATVT: attiva.'
'dev.title' = 'Con che tipo di dispositivo vuoi lavorare?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV box...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind e altri TV con Alice)'
'dev.salute' = 'Salute TV - Sber  (TV StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, TV Fire TV Edition)'
'dev.phone' = 'Smartphone o tablet Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Altro sistema TV (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - cosa si può fare'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Telefono / tablet Android'
'dev.detected' = 'Il dispositivo connesso sembra: {0}.'
'dev.switch' = 'Passare a questo tipo di dispositivo (consigliato)?'
'main.devtype' = 'Tipo di dispositivo: {0}'
'main.changedev' = 'Cambia tipo di dispositivo'
'other.title' = 'Altri sistemi TV'
'other.why' = 'Samsung Tizen, LG webOS, Roku e Hisense VIDAA non permettono di gestire le loro app da un computer (niente ADB). I loro strumenti per sviluppatori richiedono un account del produttore e non possono rimuovere né disattivare le app di sistema - quindi ATools non può ripulirli. Puoi però disattivare tracciamento e pubblicità nei loro menu (i nomi variano per modello e anno):'
'other.tizen' = 'Samsung (Tizen): Impostazioni > Supporto (o Generali e privacy) > Termini e privacy: disattiva Servizi informazioni di visione, Pubblicità basata sugli interessi e Servizi di riconoscimento vocale.'
'other.webos' = 'LG (webOS): Impostazioni > Tutte le impostazioni > Generale > Sistema > Impostazioni aggiuntive: disattiva Live Plus e Promozione Home. Negli Accordi utente revoca Informazioni di visione, Informazioni vocali e Pubblicità basata sugli interessi.'
'other.roku' = 'Roku: Impostazioni > Privacy > Esperienza Smart TV: disattiva "Usa informazioni dagli ingressi TV". Impostazioni > Privacy > Pubblicità: attiva "Limita il tracciamento degli annunci".'
'other.vidaa' = 'Hisense (VIDAA): Impostazioni > Sistema / Supporto > Privacy: disattiva le informazioni di visione (contenuti smart / ACR) e la personalizzazione degli annunci.'
'other.router' = 'Il miglior blocco pubblicità per questi TV: imposta nel router un DNS anti-pubblicità come AdGuard DNS (94.140.14.14 e 94.140.15.15), oppure usa Pi-hole / AdGuard Home. Blocca pubblicità e tracciamento su tutti i dispositivi di casa.'
'other.android' = 'Se il tuo televisore in realtà usa Android TV / Google TV, YaOS, Salute TV o Fire OS, scegli quel tipo - in ATools funziona tutto.'
'help.phone.1' = 'Impostazioni > Info telefono: tocca 7 volte "Numero build" finché dice che sei uno sviluppatore (Xiaomi: "Versione MIUI" / "Versione OS"; Samsung: Info sul telefono > Informazioni software > Numero build).'
'help.phone.2' = 'Impostazioni > Sistema > Opzioni sviluppatore (Xiaomi: Impostazioni aggiuntive > Opzioni sviluppatore): attiva "Debug USB". Xiaomi richiede anche "Debug USB (impostazioni di sicurezza)" e "Installa tramite USB" per installare app (servono account Mi e SIM).'
'help.phone.3' = 'Collega il telefono con un cavo USB (scegli "Trasferimento file" se chiesto) e usa l''opzione [4] USB. Oppure usa il "Debug wireless" (Android 11+) con l''opzione [3] - telefono e PC sulla stessa Wi-Fi.'
'help.phone.4' = 'Accetta "Consentire il debug USB?" sul telefono e spunta "Consenti sempre da questo computer".'
'help.phone.5' = 'Se Windows non vede il telefono: prova un altro cavo / porta USB; Samsung può richiedere il driver USB Samsung, le altre marche il driver USB di Google.'
'help.yaos.1' = 'Impostazioni > Dispositivo > Info (i nomi variano): premi OK 7 volte sul numero build per sbloccare le opzioni sviluppatore, poi attiva "Debug USB" / "ADB".'
'help.yaos.2' = 'Sui firmware 2025+ l''interruttore spesso manca. Molti TV YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) usano schede CVTE con un menu di servizio: con un telecomando IR con tasto Menu, tieni premuto Menu circa 1 s, rilascia, premi Sinistra Su Sinistra Su, poi Indietro (altri codici: Menu 1 1 4 7, o Sorgente 2 5 8 0). Poi DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'PERICOLO: non toccare nient''altro nel menu di servizio - Panel Type, LVDS, Shipping / Board Init e Aging mode possono rovinare l''immagine per sempre.'
'help.yaos.4' = 'Dopo aver attivato ADB, stacca il TV dalla corrente per circa 10 secondi. I TV comprati in abbonamento / a rate bloccano l''installazione di app fino al saldo.'
'help.yaos.5' = 'Trova l''IP del TV nelle impostazioni di rete o nel router, poi connettiti con [1] o [2]. Nota: YaOS salva le app disattivate con ritardo - usa il Riavvia di ATools (attende) invece di staccare la spina.'
'help.salute.1' = 'StarOS 1.71+: copia l''ID dispositivo da Impostazioni > Info, accedi a developers.sber.ru/studio con lo stesso Sber ID, aggiungi il dispositivo in "I miei dispositivi", attiva lì ADB e riavvia il TV.'
'help.salute.2' = 'SberBox / StarOS su Android 13: tocca 7 volte il numero build, poi attiva il debug Wi-Fi. La porta 5555 si chiude a ogni riavvio - riattivala ogni volta.'
'help.salute.3' = 'La schermata Home di Salute TV non va mai disattivata (ciclo di ripristino infinito). ATools la sostituisce solo tramite il servizio del tasto Home di un launcher.'
'help.fire.1' = 'Impostazioni > Il mio Fire TV > Info: premi OK 7 volte sul nome del dispositivo finché dice che sei uno sviluppatore.'
'help.fire.2' = 'Impostazioni > Il mio Fire TV > Opzioni sviluppatore: attiva "Debug ADB".'
'help.fire.3' = 'Indirizzo IP: Impostazioni > Il mio Fire TV > Info > Rete. Fire OS non consente di disattivare la schermata Home di Amazon; ATools usa il servizio del tasto Home di un launcher.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Impostazioni > Password e sicurezza > Autorizzazione e revoca: revoca "msa". Impostazioni > Password e sicurezza > Privacy > Servizi pubblicitari: disattiva gli annunci personalizzati. In Gestione file, Sicurezza, Musica, Video, Temi, Download e Pulizia apri le impostazioni e disattiva "Ricevi consigli".'
'privp.samsung' = 'Samsung: Impostazioni > Privacy > Servizio di personalizzazione: disattivato. Impostazioni > Privacy > Altre impostazioni privacy > Pubblicità: elimina l''ID pubblicità. Tieni premuto sulla Home > scorri a destra: disattiva Samsung Free. Disattiva le notifiche di marketing in Galaxy Store e nelle app Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: disattiva "Ricevi consigli" / "Consigli sui contenuti" nelle impostazioni di Gestione file, Musica, Video, Store temi, App Market e browser; Impostazioni > Privacy > Annunci: disattivato.'
'privp.vivo' = 'Vivo: disattiva i consigli in i Manager, V-Appstore e nelle impostazioni del browser; Impostazioni > Sicurezza e privacy > Annunci: disattivato.'
'privp.transsion' = 'Tecno / Infinix / itel: disattiva notifiche e consigli in Phone Master, Palm Store e Phoenix. La telemetria di sistema Transsion va a *.shalltry.com e *.transsion-os.com - blocca questi domini con RethinkDNS (lista di blocco personalizzata).'
'privp.general' = 'Tutti i telefoni: Impostazioni > Google > Annunci: elimina l''ID pubblicità. Attiva il DNS privato anti-pubblicità (Regolazioni > 1) - toglie la maggior parte della pubblicità nelle app di sistema non disinstallabili. Per un''app che deve restare ma mostra pubblicità, bloccale internet con il firewall di RethinkDNS (Installa app utili).'
'uad.loading' = 'Aggiornamento dell''elenco comunitario di pulizia (Universal Android Debloater, circa 3 MB)...'
'uad.failed' = 'Impossibile ottenere l''elenco comunitario - continuo con gli elenchi di ATools.'
'uad.count' = 'Elenco comunitario: {0} pacchetti noti.'
'scan.uadcat' = 'Elenco comunitario'
'scan.uadsum' = 'Elenco comunitario: altre {0} app installate sono segnate come "rimozione consigliata", {1} come "avanzato".'
'scan.uadreview' = 'Esaminare ora le {0} app "consigliate" dell''elenco comunitario?'
'scan.uadadv' = 'Esaminare anche le {0} "avanzate" (di solito sicure, ma possono togliere funzioni che usi)?'
'lbl.repl' = 'Sostituto (in Installa app utili):'
'list.factory' = 'Menu di servizio / di fabbrica - non aprirlo mai (può cambiare le impostazioni di fabbrica o rompere gli ingressi).'
'home.notallowed' = 'Su questo sistema la schermata Home originale non va disattivata (rischio di ciclo di ripristino / avvio). Il nuovo launcher prende il tasto Home tramite il suo servizio di accessibilità.'
'home.wifiowner' = 'Le reti Wi-Fi salvate appartengono a {0} - disattivarlo le cancellerebbe. Annullato.'
'reboot.sync' = 'Attendo 15 secondi perché Android salvi le modifiche prima del riavvio...'
'dns.tvnote' = 'Su alcuni TV (soprattutto YaOS / Salute TV e alcune app di streaming) il DNS privato rompe dei servizi - se qualcosa smette di funzionare, scegli Disattivato.'
'cat.adblock' = 'Blocco pubblicità'
'cat.replace' = 'Sostituti senza pubblicità delle app di sistema'
'restore.thisdev' = 'questo dispositivo'
'restore.showall' = 'Mostra i backup di tutti i dispositivi'
'restore.nonefordev' = 'Ancora nessun backup di questo dispositivo - mostro i backup di tutti i dispositivi (vengono riattivate solo le app presenti su questo dispositivo).'
'main.mic' = 'Microfono: quali app possono ascoltare, attivarlo / disattivarlo'
'mic.title' = 'Microfono'
'mic.explain' = 'Ogni app qui sotto ha chiesto ad Android il permesso di usare il microfono. ON = può registrare quando è in esecuzione; OFF mostra perché non può. Le modifiche vengono registrate e si possono annullare (menu principale 9).'
'mic.tvnote' = 'Sulla maggior parte dei televisori il microfono è nel telecomando: il tasto vocale invia l''audio all''app dell''assistente vocale (indicata sotto). Bloccarla disattiva la ricerca vocale.'
'mic.reading' = 'Controllo dell''accesso al microfono...'
'mic.sys.on' = 'Interruttore microfono di sistema: ON'
'mic.sys.off' = 'Interruttore microfono di sistema: OFF - nessuna app può registrare'
'mic.sys.turnoff' = 'Spegni l''interruttore microfono di sistema (blocca tutte le app insieme)'
'mic.sys.turnon' = 'Accendi l''interruttore microfono di sistema'
'mic.summary' = '{0} app possono usare il microfono, {1} no.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (app disattivata)'
'mic.off.revoked' = 'OFF (permesso revocato)'
'mic.off.blocked' = 'OFF (bloccata)'
'mic.main' = 'assistente vocale'
'mic.lastused' = 'ultimo uso {0} fa'
'mic.inuse' = 'STA USANDO IL MICROFONO ORA'
'mic.none' = 'Nessuna app installata chiede il microfono.'
'mic.prompt' = 'Numero dell''app per i dettagli, o una lettera'
'mic.allon' = 'Riconsenti il microfono a tutte le app bloccate (riattiva gli assistenti vocali disattivati)'
'mic.alloff' = 'Blocca il microfono per tutte le app tranne quelle essenziali (chiamate, Bluetooth)'
'mic.allow' = 'Consenti il microfono'
'mic.block' = 'Blocca il microfono (l''app continua a funzionare, solo non può registrare)'
'mic.allowed' = 'Microfono consentito: {0}'
'mic.blocked' = 'Microfono bloccato: {0}'
'mic.failed' = 'Il dispositivo non ha accettato la modifica per {0}.'
'mic.essential' = 'Serve per chiamate / cuffie Bluetooth - lasciata invariata.'
'mic.perm' = 'Permesso: {0}'
'mic.op' = 'Blocco (app-ops): {0}'
'mic.granted' = 'concesso'
'mic.notgranted' = 'non concesso'
'mic.sys.failed' = 'Il dispositivo non ha accettato la modifica (questo modello potrebbe non avere l''interruttore microfono di sistema).'
'mic.done' = 'Fatto: {0} app modificate.'
'inst.tvbro.tip' = 'TV Bro: il blocco pubblicità è attivo di default (Impostazioni > Blocco pubblicità: liste di filtri, on / off). Si aggiorna da solo dalla sua pagina GitHub - niente Play Store.'
'main.wake' = 'Perché il televisore si è acceso da solo? (controllo accensioni)'
'main.remote' = 'Telecomando e scrittura dalla tastiera del PC'
'main.net' = 'Uso di Internet: quali app inviano e ricevono dati'
'main.bg' = 'Attività in background: non far girare le app quando non si usano'
'main.perms' = 'Permessi: fotocamera, posizione, contatti, file, sovrapposizioni...'
'wake.title' = 'Controllo accensioni: perché il televisore si è acceso?'
'wake.reading' = 'Lettura dei registri di alimentazione, HDMI-CEC ed eventi del televisore...'
'wake.uptime' = 'Acceso da {0} dall''ultimo avvio. Motivo dell''avvio: {1}'
'wake.recentboot' = 'Il televisore si è riavviato {0} fa - un riavvio (per esempio un aggiornamento notturno) può sembrare un''accensione da solo.'
'wake.power' = 'Servizio di alimentazione di Android:'
'wake.reason.hdmi' = 'L''ultima accensione è arrivata via HDMI-CEC: un dispositivo collegato ha chiesto al televisore di accendersi.'
'wake.reason.button' = 'L''ultima accensione è arrivata da un tasto (telecomando o televisore).'
'wake.reason.app' = 'L''ultima accensione è stata richiesta da un''app o da un servizio di sistema (trasmissione, Google Home, timer...).'
'wake.cec' = 'Comandi HDMI-CEC "accendi" ricevuti dai dispositivi collegati:'
'wake.cec.none' = 'Nessun comando HDMI-CEC "accendi" nel registro recente del televisore.'
'wake.cec.from' = '{0} comando/i di accensione da: {1}'
'wake.dev.play' = 'un lettore (PC, console, box multimediale)'
'wake.dev.rec' = 'un registratore'
'wake.dev.tuner' = 'un decoder / sintonizzatore'
'wake.dev.audio' = 'una soundbar / un amplificatore AV'
'wake.dev.other' = 'un altro dispositivo HDMI'
'wake.screen' = 'Ultime accensioni / spegnimenti dello schermo:'
'wake.screen.none' = 'Il registro eventi non contiene accensioni / spegnimenti dello schermo (tiene solo le ultime ore).'
'wake.alarms' = 'App che svegliano più spesso il processore del televisore (dall''avvio):'
'wake.tips' = 'Altre cause comuni: trasmissione o "Guarda sulla TV" da un telefono di casa (Chromecast integrato può accendere il televisore), routine di Google Home, il timer di accensione del televisore, lo standby di rete ("accendi tramite Wi-Fi / LAN" nelle impostazioni di alimentazione) e aggiornamenti installati di notte.'
'wake.opt.cec' = 'Impostazioni HDMI-CEC (impedire ai dispositivi di accendere il televisore)'
'wake.opt.bg' = 'Limita l''attività in background delle app'
'remote.title' = 'Telecomando'
'remote.help' = 'Frecce = sposta, Invio = OK, Esc / Backspace = Indietro, Home o H = Home, + / - = volume, M = muto, Spazio o P = play / pausa, I = info, S = impostazioni, T = scrivi testo, Canc = cancella un carattere, Q = esci.'
'remote.typeprompt' = 'Testo da scrivere sul televisore (Invio = invia, vuoto = annulla)'
'remote.ascii' = 'L''inserimento testo del televisore accetta solo lettere latine, cifre e simboli - gli altri caratteri sono stati saltati.'
'remote.sent' = 'Scritti {0} caratteri.'
'net.title' = 'Uso di Internet per app'
'net.reading' = 'Lettura delle statistiche di rete...'
'net.none' = 'Questo dispositivo non fornisce statistiche di rete per app.'
'net.since' = 'Dati dal {0}. Download (v) / upload (^) per app, tutte le reti:'
'net.explain' = 'Le app di streaming scaricano molto: è normale. Gli upload di app che non usi mai, o di app segnalate (gialle), di solito sono telemetria o pubblicità.'
'net.total' = 'Totale: {0} ricevuti, {1} inviati.'
'net.prompt' = 'Numero dell''app per le azioni, o una lettera'
'net.uid' = 'utente di sistema {0}'
'bg.title' = 'Attività in background'
'bg.explain' = 'Le app limitate non possono eseguire servizi o attività in background né avviarsi da sole; funzionano normalmente quando le apri. Utile per app di fabbrica che non si possono disattivare. Registrato - annulla con il menu principale 9.'
'bg.reading' = 'Lettura delle impostazioni di background...'
'bg.restricted' = 'LIMITATA'
'bg.normal' = 'normale'
'bg.none' = 'Nessuna app suggerita - usa S per trovare qualsiasi app.'
'bg.restrictall' = 'Limita tutte le app suggerite'
'bg.unrestrictall' = 'Rimuovi tutte le limitazioni in background'
'bg.search' = 'Trova qualsiasi app installata'
'bg.searchprompt' = 'Parte del nome del pacchetto'
'bg.nomatch' = 'Nessuna app installata corrisponde.'
'bg.done.on' = 'Background limitato: {0}'
'bg.done.off' = 'Background consentito: {0}'
'bg.failed' = 'Il dispositivo non ha accettato la modifica per {0}.'
'bg.skip' = '{0}: saltata (schermata Home, tastiera, assistente vocale, installata da ATools o essenziale).'
'bg.count' = '{0} app modificate.'
'perm.title' = 'Permessi'
'perm.explain' = 'Quali app possono usare funzioni sensibili. Scegli un gruppo per vedere le sue app. Bloccare toglie il permesso e lo blocca anche in app-ops, così l''app non può semplicemente riottenerlo. Registrato - annulla con il menu principale 9.'
'perm.reading' = 'Lettura dei permessi...'
'perm.g.camera' = 'Fotocamera'
'perm.g.location' = 'Posizione'
'perm.g.contacts' = 'Contatti'
'perm.g.files' = 'Foto, video e file'
'perm.g.overlay' = 'Mostra sopra altre app'
'perm.g.install' = 'Installa altre app'
'perm.g.sms' = 'SMS'
'perm.g.calls' = 'Registro chiamate'
'perm.g.phone' = 'Identità del telefono (IMEI, numero)'
'perm.g.mic' = 'Microfono (apre la schermata Microfono)'
'perm.count' = '{0} con accesso, {1} senza'
'perm.access' = 'ACCESSO'
'perm.blocked' = 'nessun accesso'
'perm.none' = 'Nessuna app installata lo richiede.'
'perm.allow' = 'Consenti'
'perm.block' = 'Blocca'
'perm.allowed' = 'Consentito: {0}'
'perm.blockdone' = 'Bloccato: {0}'
'perm.blockall' = 'Blocca per tutte le app dell''elenco tranne quelle essenziali'
'mic.rec' = 'Riconoscimento vocale: quale app trasforma la voce in testo'
'mic.rec.title' = 'Riconoscimento vocale'
'mic.rec.explain' = 'App come SmartTube inviano la tua voce a questa app per trasformarla in testo. Quello di Google può richiedere Google TV Home; uno offline come FUTO Voice Input funziona senza. Registrato - annulla con il menu principale 9.'
'mic.rec.current' = 'Riconoscimento vocale attuale: {0}'
'mic.rec.none' = 'Nessun riconoscimento vocale trovato su questo dispositivo.'
'mic.rec.done' = 'Riconoscimento vocale impostato su {0}.'
'inst.futo.tip' = 'FUTO Voice Input: aprila una volta sul dispositivo per completare la configurazione e scaricare il modello vocale. Poi sceglila in Microfono > V (riconoscimento vocale). Se Android chiede quale app usare per l''input vocale, scegli FUTO Voice Input. Se non sente nulla, il televisore non le passa il microfono del telecomando - torna a Google nello stesso punto.'
'main.open' = 'Apri un''app sul televisore'
'open.title' = 'Apri un''app'
'open.prompt' = 'Numero dell''app da aprire, o testo per filtrare l''elenco (Invio = indietro)'
'open.filter' = 'Filtro: "{0}" ({1} app)'
'open.none' = 'Nessuna app corrisponde.'
'con.exit' = 'Per tornare al menu principale: scrivi exit, oppure premi Esc su una riga vuota, oppure Ctrl+C. Frecce su / giù = comandi precedenti.'
}


$Script:Strings['ja'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'
'yn.no' = '[y/N]'
'yn.invalid' = 'y（はい）または n（いいえ）で答えてください。'
'key.invalid' = '次から選んでください:'
'pause' = 'Enter キーで続行'
'choice' = '選択'
'back' = '戻る'
'cancelled' = 'キャンセルしました。'
'invalid.number' = '無効な番号です。'
'continue.anyway' = 'それでも続行しますか？'
'installed' = 'インストール済み'
'downloading' = 'ダウンロード中...'
'download.failed' = 'ダウンロードに失敗しました:'
'report.saved' = '保存先: {0}'
'log.fail' = '変更ログを書き込めませんでした。'
'tv.refused' = 'テレビが拒否しました:'
'bye' = '切断しました。安全のため、テレビの「USB デバッグ」を再びオフにできます（設定 > システム > 開発者向けオプション）。'
'start.reconnect' = '前回のテレビ（{0}）に再接続中...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB は Android 端末と通信するための Google 公式ツールです。このプログラムの隣に展開されるポータブルフォルダー（約 7 MB）で、Windows には何もインストールされません。ダウンロードすると Google の Platform-Tools ライセンスに同意したことになります。'
'adb.download' = '今すぐダウンロードしますか？'
'adb.needed' = 'この操作には ADB が必要です。'
'adb.notfound' = '展開後に adb.exe が見つかりません。'
'adb.ready' = 'ADB の準備ができました。'
'adb.sigok' = 'adb.exe の署名は有効です（{0}）。'
'adb.signo' = 'adb.exe の署名を確認できませんでした（{0}）。'
'find.nolan' = '家庭用ネットワークのアダプターが見つかりません（VPN / 仮想のみ）。テレビの IP アドレスを入力してください。'
'find.scanning' = '{0} で Android 端末を検索中...'
'find.none' = 'テレビが見つかりません。「USB デバッグ」がオンで同じネットワークにあるか確認するか、IP アドレスを入力してください。'
'find.found' = '見つかりました:'
'find.pick' = '接続する番号（Enter = 1）'
'conn.title' = 'テレビに接続'
'conn.last' = '前回のテレビに接続（{0}）'
'conn.search' = 'ネットワークを自動検索'
'conn.typeip' = 'テレビの IP アドレスを入力'
'conn.pair' = 'コードでペア設定（「ワイヤレス デバッグ」、新しいファームウェア）'
'conn.usb' = 'USB ケーブルで接続した端末'
'conn.help' = 'テレビでデバッグを有効にするには？'
'conn.ipprompt' = 'IP アドレス（例: 192.168.1.23 または 192.168.1.23:5555）'
'conn.connecting' = '{0} に接続中...'
'conn.unreachable' = 'そのアドレスでテレビに接続できません。'
'conn.unreachable.hint' = 'IP、テレビの電源、デバッグが有効かを確認してください。「ワイヤレス デバッグ」は別のポートを使うため、検索またはペア設定を使ってください。'
'conn.lookattv' = 'テレビを見てください:「USB デバッグを許可しますか？」が表示されるはずです。'
'conn.allow' = '「このパソコンからのアクセスを常に許可する」にチェックして「許可」を選んでください。最大 2 分待ちます...'
'conn.notauth' = 'テレビがこの PC を許可しませんでした。'
'conn.notauth.hint' = 'ウィンドウが出ない場合は、テレビでデバッグをオフにしてから再度オンにし、もう一度試してください。'
'conn.ok' = '{0} に接続しました。'
'conn.lost' = 'テレビとの接続が切れました。再接続中...'
'usb.none' = 'USB 端末が見つかりません。'
'pair.explain' = 'テレビで: 開発者向けオプション > ワイヤレス デバッグ >「ペア設定コードによるデバイスのペア設定」。IP:ポートと 6 桁のコードが表示されます。'
'pair.hostport' = 'ペア設定画面に表示された IP:ポート'
'pair.code' = '6 桁のコード'
'pair.ok' = 'ペア設定しました。'
'pair.next' = '次に、ワイヤレス デバッグのメイン画面に表示された IP:ポート（別のポート）を使ってください。'
'pair.connectport' = 'ワイヤレス デバッグのメイン画面の IP:ポート'
'pair.fail' = 'ペア設定に失敗しました。コードはすぐ期限切れになるので、ペア設定画面を開き直して再試行してください。'
'help.title' = 'デバッグを有効にする（初回のみ）'
'help.1' = '1. 設定 > システム > 情報（またはデバイス設定 > 情報）。「ビルド」/「Android TV OS ビルド」で OK を 7 回押し、開発者になったと表示されるまで続けます。'
'help.2' = '2. 設定 > システム > 開発者向けオプション:「USB デバッグ」をオンにします。多くのテレビではこれでポート 5555 のネットワーク接続も許可されます。'
'help.3' = '3. 代わりに「ワイヤレス デバッグ」がある場合はオンにして、ペア設定を使ってください。'
'help.4' = '4. テレビの IP: 設定 > ネットワークとインターネット > 使用中のネットワーク。設定を開けない場合はルーターの接続機器一覧を見てください。'
'help.5' = '5. PC とテレビは同じ家庭内ネットワークにある必要があります。PC の VPN アプリがローカル接続をブロックすることがあるので、LAN アクセスを許可するか一時停止してください。'
'help.6' = '6. 初回接続時にテレビに「USB デバッグを許可しますか？」が出ます:「常に許可」にチェックして「許可」を選びます。'
'help.7' = '作業が終わったらデバッグをオフに戻せます。それが最も安全です。'
'main.connected' = '接続中: {0}  ({1})  Android {2}'
'main.notconnected' = 'まだテレビに接続していません。[1] を選ぶか、任意の操作を選ぶと確認されます。'
'main.connect' = 'テレビに接続 / テレビを切り替え'
'main.scan' = 'アドウェア・マルウェア・不要アプリをスキャン'
'main.list' = 'インストール済みアプリ - 説明付き一覧（アプリ管理）'
'main.install' = '便利なアプリをインストール（この PC がダウンロード、Play ストア不要）'
'main.apk' = 'この PC から APK / APKS / XAPK ファイルをインストール'
'main.home' = 'ホーム画面: ランチャーの置き換え / 標準ランチャーの無効化'
'main.tweaks' = '調整: 広告ブロック DNS、HDMI-CEC での電源オン、アニメーション、キャッシュ'
'main.backup' = 'アプリの状態と設定のバックアップ'
'main.undo' = 'このプログラムによる変更を元に戻す'
'main.restore' = 'バックアップからアプリの状態を復元'
'main.console' = 'ADB コマンドコンソール（上級者向け）'
'main.emergency' = '緊急: ホーム画面がない / 設定を開けない'
'main.reboot' = 'テレビを再起動'
'main.lang' = '言語'
'main.quit' = '終了'
'reboot.confirm' = '今すぐテレビを再起動しますか？'
'reboot.done' = 'テレビを再起動しています。次の操作まで 1 分ほど待ってください。'
'state.enabled' = '有効'
'state.disabled' = '無効'
'state.removed' = 'ユーザーから削除'
'state.absent' = '未インストール'
'src.preinstalled' = 'プリインストール'
'lbl.package' = 'パッケージ'
'lbl.type' = '種類'
'lbl.risk' = 'リスク'
'lbl.state' = '状態'
'lbl.source' = '入手元'
'lbl.version' = 'バージョン'
'lbl.whatitis' = '概要:'
'lbl.youlose' = '失われるもの:'
'act.disable' = '無効にする'
'act.enable' = '有効にする'
'act.remove' = 'ユーザーから削除（元に戻せる）'
'act.uninstall' = '完全にアンインストール'
'act.restore' = '再インストール（出荷時のコピー）'
'act.skip' = 'スキップ'
'act.stop' = '中止'
'act.open' = 'テレビで開く'
'act.forcestop' = '今すぐ強制停止'
'act.settings' = 'テレビでこのアプリの設定ページを開く'
'act.cleardata' = 'すべてのデータを消去（元に戻せない）'
'app.disabled' = '無効にしました（元に戻す: メインメニュー 9）。'
'app.enabled' = '有効にしました。'
'app.removed' = 'このユーザーから削除しました（元に戻す: メインメニュー 9）。'
'app.restored' = '再インストールしました。'
'app.uninstalled' = 'アンインストールしました。'
'app.tryremove' = '代わりに「ユーザーから削除」を試しますか（こちらも元に戻せます）？'
'app.backupapk' = '先に APK のコピーを保存しますか（元に戻す時に再インストールできます）？'
'app.nolaunch' = 'このアプリにはテレビで開ける画面がありません。'
'app.opened' = 'テレビで開きました。'
'app.stopped' = '停止しました。'
'app.settingsopen' = 'テレビで設定ページを開きました。'
'app.clearwarn' = 'アプリのデータ、ログイン、設定が完全に削除されます。元に戻せません。'
'app.cleared' = 'データを消去しました。'
'home.iscurrent' = 'このアプリは現在のホーム画面です。別のホーム画面がないまま無効にすると、テレビにホーム画面がなくなります（緊急オプションで修復）。'
'backup.title' = 'バックアップ'
'backup.explain' = 'アプリの完全な一覧（有効 / 無効）と Android の全設定を、この PC の backups\<デバイス>\<日時> に保存します。メインメニュー 0 で各アプリをここに保存した状態に戻せます。'
'backup.saved' = '{0} を保存しました'
'backup.askapk' = '自分でインストールしたアプリの APK ファイルもコピーしますか？（時間がかかる場合があります）'
'backup.apkok' = '{1} 個中 {0} 個の APK ファイルを保存しました'
'backup.apkfail' = '{0} の APK をコピーできませんでした。'
'backup.done' = 'バックアップの保存先: {0}'
'scan.title' = 'アドウェア・マルウェア・不要アプリをスキャン'
'scan.reading' = 'アプリ一覧を読み込み中...'
'scan.noread' = 'アプリ一覧を読み込めませんでした。'
'scan.checksec' = 'セキュリティチェック中...'
'scan.summary' = 'アプリ: {0}。既知のアドウェア / 不要アプリ: {1}。セキュリティ上の指摘: {2}。疑わしい名前: {3}。'
'scan.sechead' = 'セキュリティチェック:'
'scan.secfinding' = 'セキュリティ上の指摘'
'scan.unrecognised' = '不明'
'scan.unrec.info' = 'このプログラムのリストにありません。名前から広告・追跡・おすすめ関連と思われます。確信がある場合のみ無効にしてください。'
'scan.unrec.lose' = '不明 - 何もないかもしれず、メーカーの機能かもしれません。'
'scan.nothing' = '処理すべき有効な項目はもうありません。'
'scan.review' = '有効な {0} 件を 1 件ずつ確認しますか？'
'scan.keys' = 'D = 無効化（推奨。端末に残るが動作しない）、R = ユーザーから削除（元に戻せる）、U = 完全にアンインストール（自分で入れたアプリ）、Enter = スキップ、Q = 中止。'
'scan.notfactory' = '別途インストールされたもの - 出荷時のソフトウェアではありません。'
'scan.done' = '確認が終わりました。'
'scan.updatenote' = '大型のファームウェア更新で無効化したアプリが再び有効になることがあります。更新後に再スキャンしてください。'
'sec.fakesys' = '{0}: Android / Google のシステム部品のような名前ですが別途インストールされています - 典型的なマルウェアの偽装です。'
'sec.access' = '{0} はユーザー補助のアクセス権を持っています: 画面のすべてを読み取り、ボタンを押せます。自分で選んだランチャー / ボタン割り当てアプリなら問題ありません。'
'sec.notif' = '{0} はすべての通知を読み取れます。'
'sec.admin' = '{0} はデバイス管理者です（端末をロックでき、アンインストールを妨げます）。'
'sec.overlay' = '{0} は他のアプリの上に表示できます（ポップアップ広告によく使われる方法）。'
'sec.installer' = '{0} は他のアプリのインストールを許可されています。'
'sec.sideload' = '{0} はアプリストア以外からインストールされました。'
'sec.vo1d' = 'システム領域で TV ボックス用マルウェア Android.Vo1d のファイルが見つかりました。アプリを無効にしても除去できません。メーカーの公式ファームウェアを書き込んでください。'
'sec.root' = '端末は root 化されています（「su」が存在）。自分で行った場合のみ問題ありません。'
'list.title' = 'インストール済みアプリ'
'list.reading' = 'インストール済みアプリをすべて読み込み中（数秒）...'
'list.legend' = 'ON / OFF / DEL = 状態。SYS = 出荷時アプリ、SYS+ = 更新済みの出荷時アプリ、USER = 後からインストール。黄 = アドウェア/不要、赤 = 疑わしい。'
'list.status' = '{1} 個中 {0} 個のアプリを表示（{2}）。説明あり: {3}。'
'list.textfilter' = 'テキストフィルター:「{0}」'
'list.f.USER' = '自分で入れたもの + 要注意'
'list.f.ALL' = 'すべてのアプリ'
'list.f.SYS' = '出荷時のアプリ'
'list.f.OFF' = '無効 / 削除済み'
'list.find' = 'テキスト検索'
'list.export' = 'CSV にエクスポート'
'list.refresh' = '更新'
'list.prompt' = '詳細/操作するアプリの番号、または文字'
'list.findprompt' = '検索するテキスト（Enter = クリア）'
'list.nodesc' = 'このパッケージの説明はありません。'
'list.essential' = 'これは重要なシステム部品です。変更すると端末が動かなくなる可能性があります。'
'cat.launchers' = 'ホーム画面（ランチャー）'
'cat.vpn' = 'VPN / プロキシ'
'cat.browsers' = 'ブラウザー'
'cat.media' = '動画とメディア'
'cat.tools' = 'ツール'
'inst.title' = '便利なアプリをインストール'
'inst.explain' = 'この PC が各アプリを公式の入手元（開発者の GitHub、F-Droid、公式サイト）からダウンロードし、端末へ直接インストールします。Play ストアも Google アカウントも不要です。これらのアプリは Play ストアでは更新されないので、更新するにはこの項目をもう一度実行してください。'
'inst.prompt' = 'インストールする番号（例: 2 または 2,7,9）、B = 戻る'
'inst.skiptok' = '「{0}」をスキップしました'
'inst.already' = 'インストール済みです（{0}）。'
'inst.update' = '最新版をダウンロードして再インストール（更新）しますか？'
'inst.abi' = 'プロセッサーの種類: {0}'
'inst.fdroid' = 'F-Droid: バージョン {0}'
'inst.fdroidnone' = 'F-Droid にはこのプロセッサー用のビルドがありません。'
'inst.ghrelease' = 'GitHub リリース {0}、ファイル {1}'
'inst.noapkasset' = '最新の GitHub リリース（{0}）に APK ファイルがありません。'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'ダウンロードが見つかりません:'
'inst.downloading' = '{0} をダウンロード中'
'inst.toosmall' = 'ダウンロードしたファイルが小さすぎます - アプリではありません。'
'inst.saved' = '保存しました {0}（{1} MB）SHA-256: {2}'
'inst.installing' = '端末にインストール中...'
'inst.failed' = 'インストールに失敗しました:'
'inst.ok' = 'インストールしました: {0}'
'inst.okupdate' = 'インストールしました（既存のアプリを更新）。'
'inst.updatenote' = '後で更新するには、この項目をもう一度実行してください（設定は保持されます）。'
'inst.opennow' = '今すぐ端末で開きますか？'
'inst.tryplay' = '代わりに端末で Play ストアのページを開きますか？'
'inst.playopen' = '端末で Play ストアのページを開きました。'
'inst.e.sig' = '別の入手元（例: Play ストア）のコピーが異なる署名でインストールされています。先にアンインストールしてください。'
'inst.e.abi' = 'このファイルは別の種類のプロセッサー向けです。'
'inst.e.sdk' = 'このアプリには端末より新しい Android が必要です。'
'inst.e.space' = '空き容量が足りません。調整 > キャッシュを消去 を試すか、アプリをアンインストールしてください。'
'inst.e.downgrade' = 'より新しいバージョンがすでにインストールされています。'
'inst.e.parse' = 'ファイルが有効なアプリでないか、壊れているか、.apks / .xapk としてインストールが必要なパッケージです。'
'apk.title' = 'この PC からアプリファイルをインストール'
'apk.warn' = '公式サイトまたは開発者の GitHub のファイルだけをインストールしてください。適当なダウンロードサイトの APK はアドウェアの主な入手経路です。対応形式: .apk（1 つまたは複数の分割ファイル）、.apks と .xapk パッケージ。'
'apk.dialog' = 'インストールするアプリファイルを選択'
'apk.typepath' = 'ウィンドウでファイルが選ばれませんでした。このウィンドウにファイルを貼り付けたりドラッグしたりもできます。'
'apk.path' = 'ファイルのパス（複数: "パス1" "パス2"）'
'apk.notfound' = 'ファイルが見つかりません: {0}'
'apk.apkm' = '.apkm ファイルは APKMirror によって暗号化されており直接インストールできません。.apk か .apks 版をダウンロードしてください。'
'apk.confirm' = '今すぐインストールしますか？'
'apk.multi' = '複数の .apk ファイル: 1 つの分割アプリとしてまとめてインストールします。'
'apk.bundleparts' = 'パッケージを開きました: この端末に合う {0} 個の部分をインストールします。'
'apk.emptybundle' = 'パッケージにアプリファイルがありません。'
'apk.bundlefail' = 'パッケージを開けませんでした:'
'apk.obb' = '追加のゲームデータ（OBB）をコピーしました。'
'home.title' = 'ホーム画面（ランチャー）'
'home.explain' = '広告のないホーム画面を選んでください。プログラムがこの PC にダウンロードしてインストールし、ホームボタンで開くようにします。標準のホーム画面がホームボタンを手放さない場合は、標準のものを無効化できます（メモリ節約、自動の安全確認付き）。'
'home.current' = '現在のホーム画面: {0}'
'home.currentmark' = '現在のホーム'
'home.nohome' = '緊急用の代替 - 本当のホーム画面ではありません！'
'home.otherinstalled' = 'このテレビにある別のホーム画面アプリ。'
'home.stockdisabled' = '無効化した標準ホーム画面: {0}'
'home.menu.disablestock' = '標準のホーム画面を今すぐ無効化（現在のランチャーはそのまま）'
'home.menu.restore' = '標準のホーム画面を再び有効化'
'home.needother' = '先に別のランチャーを設定してください（一覧から選択）。'
'home.installing' = '{0} をインストール中...'
'home.notinstalled' = 'ランチャーをインストールできませんでした。'
'home.openonce' = '初期設定を完了させるために一度開いています（テレビの確認を許可してください）...'
'home.setting' = '既定のホーム画面に設定中...'
'home.isdefault' = '{0} が既定のホームアプリになりました。'
'home.rejected' = 'システムが別の既定ホームアプリを受け入れませんでした（Google TV では普通です）。'
'home.testing' = 'テスト中: テレビのホームボタンを押しています...'
'home.works' = 'ホームボタンで新しいホーム画面が開きます。'
'home.stillopens' = 'ホームボタンはまだ次を開きます: {0}'
'home.offerstock' = '標準のホーム画面はまだインストールされ、バックグラウンドで動いています。無効化するとメモリが空き、広告 / おすすめの読み込みが止まります。'
'home.disablestock.q' = '標準のホーム画面も無効にしますか？'
'home.options' = '標準のホーム画面がホームボタンを保持しています。対処方法を選んでください:'
'home.opt.disable' = '標準のホーム画面を無効化（最も確実、メモリが空く、自動確認）'
'home.opt.override' = '標準のまま、新しいランチャーにホームボタンを横取りさせる（ユーザー補助サービス）'
'home.opt.leave' = 'そのままにする'
'home.override.on' = 'ホームボタンのサービスをオンにしました。'
'home.override.projectivy' = 'Projectivy で: 設定 > 一般 >「Override current launcher」をオンにしてください。'
'home.override.tvlauncher' = 'TV Launcher の設定で「Home key override」をオンにしてください。'
'home.override.manual' = 'ランチャーの設定を開き、ホームボタンの横取りを有効にしてからホームを押してください。'
'home.override.none' = '{0} にはホームボタンのサービスがありません - オプション 1 を使ってください。'
'home.notahome' = '{0} はホーム画面アプリではありません。'
'home.nostock' = '有効な標準ホーム画面はありません。'
'home.disablestock.title' = '標準のホーム画面を無効化'
'home.stocklist' = '無効化するもの: {0}'
'home.disablestock.warn' = '標準ホーム画面のおすすめ、広告、メーカーのショートカットが失われます（Google TV ではプロフィール選択と「おすすめ」タブも）。アプリ、Play ストア、入力切替、音声検索は引き続き使えます。設定はその後、新しいランチャーから開く必要があります。'
'home.settingsvisible' = 'テレビの設定はアプリ一覧にあるので、新しいランチャーから開けます。'
'home.settingshidden' = 'テレビの設定がアプリ一覧にありません。独自の設定ボタンがあるランチャー（Projectivy にあります）を使うか、メインメニュー E > 設定を開く を使ってください。'
'home.emergencynote' = '問題が起きたら: メインメニュー [E] 緊急 で標準のホーム画面を再び有効にできます。'
'home.disablestock.confirm' = '今すぐ無効にしますか？'
'home.stockoff' = '標準のホーム画面を無効にしました（{0} 個のアプリ）。新しいランチャーがホーム画面です。'
'home.safety' = '安全確認に失敗: 新しいランチャーが引き継ぎませんでした。標準のホーム画面を再び有効にしています...'
'home.restoredstock' = '標準のホーム画面を復元しました。'
'emerg.title' = '緊急 - ホーム画面がない / 設定がない'
'emerg.explain' = 'テレビが黒い画面や「ホームアプリがありません」を表示する場合、または設定を開けない場合（例: 標準ランチャーを手動で無効にした後）に使います。'
'emerg.noconn' = '未接続です。ルーターの接続機器一覧でテレビの IP を探し、「テレビの IP アドレスを入力」を使ってください。「ワイヤレス デバッグ」を使っていた場合はネットワーク検索を使ってください（ランダムなポートを見つけます）。接続なしの場合: リモコンの設定 / 歯車ボタン、入力ボタンのパネル、またはアシスタントに「設定を開いて」と言い、設定 > アプリ > すべてのアプリを表示 > システムアプリを表示 > ホームアプリ > 有効にする。'
'emerg.opt.home' = '標準のホーム画面を再び有効化してホームボタンを修復'
'emerg.opt.settings' = '今すぐ画面に設定を開く'
'emerg.opt.undoall' = 'このプログラムによる変更を元に戻す'
'emerg.enabled' = '再び有効化: {0}'
'emerg.result' = '{0} 個の標準アプリを再び有効にしました。画面の表示: {1}'
'emerg.settingsopen' = 'テレビで設定が開いているはずです。'
'tw.title' = '調整'
'tw.dns' = 'プライベート DNS で端末全体の広告をブロック'
'tw.cec' = 'HDMI-CEC: 他の機器がテレビの電源を入れないようにする'
'tw.anim' = 'アニメーション速度（メニューを速く）'
'tw.cache' = '全アプリのキャッシュを消去（空き容量を増やす、安全）'
'tw.privacy' = 'プライバシー設定チェックリスト'
'tw.anim.off' = 'オフ'
'tw.anim.normal' = '標準'
'tw.anim.done' = 'アニメーション設定 3 個中 {0} 個を変更しました。'
'tw.cache.done' = 'アプリのキャッシュを消去しました。'
'dns.old' = 'プライベート DNS には Android 9 以降が必要です。'
'dns.current' = '現在: モード={0}、サーバー={1}'
'dns.explain' = 'プライベート DNS を使うと、端末全体が広告・追跡ドメインをブロックするフィルターサーバーでアドレスを解決します - すべてのアプリで有効です。動画と同じサーバーから配信される広告（YouTube）はブロックできません。不具合が出たら「オフ」を選んでください。'
'dns.adguard' = '広告とトラッカーをブロック'
'dns.mullvad' = '広告とトラッカーをブロック'
'dns.custom' = 'カスタムの DNS-over-TLS ホスト名'
'dns.off' = 'オフ（通常の DNS）'
'dns.hostprompt' = 'ホスト名（例: dns.example.com）'
'dns.badhost' = '有効なホスト名ではありません。'
'dns.ok' = 'プライベート DNS を {0} に設定しました。'
'dns.fail' = '端末が設定を受け入れませんでした。'
'dns.offok' = 'プライベート DNS をオフにしました。'
'cec.state' = 'CEC オン: {0}  HDMI コマンドで電源オン: {1}  （全体設定: {2} / {3}）'
'cec.explain' = 'ゲーム機、サウンドバー、レシーバー、一部の PC はテレビの電源を入れる HDMI-CEC コマンドを送ります。メーカー独自のメニュー（T-Link、Bravia Sync、Anynet+...）もあるので、そちらも確認してください。'
'cec.nowake' = 'CEC は使うが、機器がテレビの電源を入れないようにする'
'cec.off' = 'HDMI-CEC を完全にオフ'
'cec.on' = 'HDMI-CEC を完全にオンに戻す'
'cec.done' = '完了しました。'
'cec.fail' = 'このテレビは PC からの変更を許可していません - テレビのメニューを使ってください。'
'priv.1' = '1. 設定 > プライバシー > 広告: 広告 ID を削除またはリセットし、パーソナライズ広告を拒否します。'
'priv.2' = '2. 設定 > プライバシー > 使用状況と診断: オフにします。'
'priv.3' = '3. 設定 > プライバシー > 位置情報: 不要ならオフにします。'
'priv.4' = '4. メーカーのプライバシーメニュー（設定 > プライバシー、システム、「利用規約」などにあることが多い）:「視聴情報」、ACR / コンテンツ認識、「体験向上」プログラムへの同意を取り消します。'
'priv.5' = '5. Google TV: 設定 > アカウント > 自分のアカウント >「アプリのみモード」でおすすめの行がすべて消えます。'
'priv.6' = '6. 設定 > アプリ > セキュリティ > 提供元不明のアプリ: 必要な場合を除き、他のアプリをインストールできるアプリを許可しないでください。'
'undo.title' = '変更を元に戻す'
'undo.none' = 'この端末で元に戻すものはありません。'
'undo.all' = 'すべて元に戻す'
'undo.one' = '1 件ずつ'
'undo.pick' = '番号を選ぶ'
'undo.pickprompt' = '元に戻す番号（例: 1,3）'
'undo.ask' = '{0} {1} を元に戻しますか？'
'undo.done' = '元に戻しました: {0} {1}'
'undo.fail' = '元に戻せませんでした: {0} {1}'
'undo.noapk' = '{0} の APK バックアップがありません - 入手元から再インストールしてください（アプリのインストールメニューまたは Play ストア）。'
'undo.restartnote' = '一部の変更は再起動後に完全に反映されます。'
'restore.title' = 'バックアップからアプリの状態を復元'
'restore.none' = 'バックアップが見つかりません。'
'restore.pick' = 'バックアップの番号（Enter = キャンセル）'
'restore.nothing' = 'バックアップ時に有効だったアプリはすべて今も有効です。'
'restore.count' = 'バックアップ時に有効だった {0} 個のアプリが現在無効です:'
'restore.confirm' = 'すべて再び有効にしますか？'
'con.title' = 'ADB コマンドコンソール'
'con.warn' = '警告: ここで入力したコマンドは安全策なしで直接端末に送られます。一部（uninstall、clear、settings put、rm、wipe...）は元に戻せないか端末を使えなくする可能性があり、元に戻すための記録も残りません。理解しているコマンドだけを実行してください。'
'con.help' = 'adb コマンド（例:「shell pm list packages」「reboot」）または端末のシェルコマンド（例:「pm list packages -d」「dumpsys battery」）を直接入力します。「adb」と端末は自動で追加されます。Esc で実行中のコマンド（例: logcat）を止めます。終了するには exit と入力します。'
'con.accept' = '理解しました - コンソールを開きますか？'
'con.nointeractive' = 'ここでは対話シェルに対応していません - コマンドを直接入力してください。'
'con.nos' = '端末は自動で選ばれます -「-s」は省略してください。'
'con.danger' = 'このコマンドは端末上のものを変更・削除する可能性があり、元に戻せないかもしれません。'
'con.runanyway' = 'それでも実行しますか？'
'con.stopped' = '停止しました。'
'main.files' = 'この PC からテレビのダウンロードフォルダーにファイルを送る'
'files.title' = 'テレビにファイルを送る'
'files.explain' = 'この PC のファイルやフォルダーを端末のダウンロードフォルダー（/sdcard/Download）にコピーします。動画、音楽、写真、APK、文書など、どんなファイルでも可。ファイルマネージャー（例: Material Files）や VLC、Kodi などのプレーヤーで開けます。'
'files.pickfiles' = 'ファイルを選ぶ'
'files.pickfolder' = 'フォルダーごと選ぶ'
'files.show' = 'テレビのダウンロードフォルダーの中身を表示'
'files.dialog' = '送るファイルを選択'
'files.folderdialog' = '送るフォルダーを選択'
'files.space' = 'テレビの空き容量: {0} GB。送信量: {1} MB。'
'files.nospace' = 'テレビの空き容量が足りない可能性があります。'
'files.esc' = '大きなファイルは時間がかかります。Esc で現在のファイルをキャンセルします。'
'files.sending' = '{0} を送信中...'
'files.ok' = '送信しました: {0}'
'files.fail' = '送信できませんでした: {0}'
'files.done' = '{0} 個の項目がテレビの {1} に入りました。'
'files.where' = 'テレビで: ファイルマネージャー（「便利なアプリをインストール」の Material Files）または VLC / Kodi を開き、Download に移動します。'
'files.listing' = 'テレビの {0} の中身:'
'cat.games' = 'ゲームとゲームストリーミング'
'inst.matvt.setup' = 'MATVT を設定中: まず他のアプリの上に表示する権限、次にサービスをオンにします...'
'inst.matvt.ok' = 'MATVT の準備ができました。リモコンの Info ボタン（または設定したキー）でポインターの表示 / 非表示を切り替えます。リモコンが反応しなくなったら ATools > 元に戻す を使うか、USB マウスをつないで 設定 > ユーザー補助 で MATVT をオフにしてください。'
'inst.matvt.fail' = 'MATVT の設定を自動で完了できませんでした。テレビで: まず 設定 > アプリ > 特別なアプリアクセス > 他のアプリの上に重ねて表示 > MATVT: 許可、その後で 設定 > ユーザー補助 > MATVT: オン。'
'dev.title' = 'どの種類の端末を扱いますか？'
'dev.tv' = 'Android TV / Google TV  （TCL、Sony、Philips、Xiaomi、Haier、Hisense Android、NVIDIA SHIELD、Chromecast、TV ボックス...）'
'dev.yaos' = 'YaOS - Yandex TV  （Yandex TV Station、Hartens、DEXP、Hyundai、Leff、Novex、Starwind など Alice 搭載 TV）'
'dev.salute' = 'Salute TV - Sber  （StarOS TV、SberBox）'
'dev.fire' = 'Amazon Fire TV  （Fire TV Stick、Fire TV Cube、Fire TV Edition TV）'
'dev.phone' = 'Android スマートフォン / タブレット  （Samsung、Xiaomi / Redmi / POCO、Realme / OPPO / OnePlus、Vivo、Tecno / Infinix / itel、Motorola...）'
'dev.other' = 'その他の TV OS（Samsung Tizen、LG webOS、Roku、Hisense VIDAA）- できること'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android スマホ / タブレット'
'dev.detected' = '接続した端末は次のようです: {0}。'
'dev.switch' = 'この種類の端末に切り替えますか（推奨）？'
'main.devtype' = '端末の種類: {0}'
'main.changedev' = '端末の種類を変更'
'other.title' = 'その他の TV OS'
'other.why' = 'Samsung Tizen、LG webOS、Roku、Hisense VIDAA はパソコンからアプリを管理できません（ADB なし）。開発者ツールにはメーカーのアカウントが必要で、システムアプリを削除・無効化できないため、ATools では整理できません。ただし各メニューで追跡と広告をオフにできます（名称は機種・年式により異なります）:'
'other.tizen' = 'Samsung (Tizen): 設定 > サポート（または 一般とプライバシー）> 利用規約とプライバシー: 視聴情報サービス、興味に基づく広告、音声認識サービスをオフにします。'
'other.webos' = 'LG (webOS): 設定 > すべての設定 > 一般 > システム > 追加設定: Live Plus とホームのプロモーションをオフ。ユーザー規約で視聴情報、音声情報、興味に基づく広告への同意を取り消します。'
'other.roku' = 'Roku: 設定 > プライバシー > スマート TV 体験:「TV 入力の情報を使用」をオフ。設定 > プライバシー > 広告:「広告トラッキングを制限」をオン。'
'other.vidaa' = 'Hisense (VIDAA): 設定 > システム / サポート > プライバシー: 視聴情報（スマートコンテンツ / ACR）と広告のパーソナライズをオフにします。'
'other.router' = 'これらの TV に最適な広告ブロック: ルーターの DNS を AdGuard DNS（94.140.14.14 と 94.140.15.15）などの広告ブロック DNS に設定するか、Pi-hole / AdGuard Home を使います。家中のすべての機器で広告と追跡をブロックできます。'
'other.android' = 'お使いの TV が実際には Android TV / Google TV、YaOS、Salute TV、Fire OS なら、その種類を選んでください - ATools のすべての機能が使えます。'
'help.phone.1' = '設定 > デバイス情報:「ビルド番号」を 7 回タップし、開発者になったと表示されるまで続けます（Xiaomi:「MIUI バージョン」/「OS バージョン」、Samsung: 端末情報 > ソフトウェア情報 > ビルド番号）。'
'help.phone.2' = '設定 > システム > 開発者向けオプション（Xiaomi: 追加設定 > 開発者向けオプション）:「USB デバッグ」をオン。Xiaomi はアプリのインストールに「USB デバッグ（セキュリティ設定）」と「USB 経由でインストール」も必要です（Mi アカウントと SIM カードが必要）。'
'help.phone.3' = 'スマホを USB ケーブルで接続し（聞かれたら「ファイル転送」を選択）、オプション [4] USB を使います。または「ワイヤレス デバッグ」（Android 11 以降）をオプション [3] で - スマホと PC は同じ Wi-Fi に。'
'help.phone.4' = 'スマホで「USB デバッグを許可しますか？」を承認し、「このパソコンからのアクセスを常に許可する」にチェックします。'
'help.phone.5' = 'Windows がスマホを認識しない場合: 別のケーブル / USB ポートを試してください。Samsung は Samsung USB ドライバー、他のメーカーは Google USB ドライバーが必要な場合があります。'
'help.yaos.1' = '設定 > デバイス > 情報（名称は異なります）: ビルド番号で OK を 7 回押して開発者向けオプションを表示し、「USB デバッグ」/「ADB」をオンにします。'
'help.yaos.2' = '2025 年以降のファームウェアではスイッチがないことが多いです。多くの YaOS TV（Hartens、DEXP、Hyundai、Leff、Novex、Starwind...）は工場メニュー付きの CVTE ボードです: Menu ボタン付き赤外線リモコンで Menu を約 1 秒押して離し、左 上 左 上、次に戻るを押します（別のコード: Menu 1 1 4 7、または 入力 2 5 8 0）。その後 DEBUG > ADB ENABLE > On。'
'help.yaos.3' = '危険: 工場メニューの他の項目には触れないでください - Panel Type、LVDS、Shipping / Board Init、Aging mode は画面を永久に壊す可能性があります。'
'help.yaos.4' = 'ADB を有効にしたら、TV の電源プラグを約 10 秒抜きます。サブスクリプション / 分割払いで購入した TV は支払い完了までアプリのインストールがブロックされます。'
'help.yaos.5' = 'ネットワーク設定またはルーターで TV の IP を調べ、[1] または [2] で接続します。注: YaOS は無効化したアプリを遅れて保存します - プラグを抜かず ATools の再起動を使ってください（待機します）。'
'help.salute.1' = 'StarOS 1.71 以降: 設定 > 情報 でデバイス ID をコピーし、同じ Sber ID で developers.sber.ru/studio にログイン、「マイデバイス」に端末を追加して ADB をオンにし、TV を再起動します。'
'help.salute.2' = 'Android 13 の SberBox / StarOS: ビルド番号を 7 回タップし、Wi-Fi デバッグをオンにします。ポート 5555 は再起動のたびに閉じるので、毎回オンにしてください。'
'help.salute.3' = 'Salute TV のホーム画面は絶対に無効にしないでください（無限のリカバリーループ）。ATools はランチャーのホームボタンサービスでのみ置き換えます。'
'help.fire.1' = '設定 > マイ Fire TV > バージョン情報: 端末名で OK を 7 回押し、開発者になったと表示されるまで続けます。'
'help.fire.2' = '設定 > マイ Fire TV > 開発者オプション:「ADB デバッグ」をオンにします。'
'help.fire.3' = 'IP アドレス: 設定 > マイ Fire TV > バージョン情報 > ネットワーク。Fire OS では Amazon のホーム画面を無効にできないため、ATools はランチャーのホームボタンサービスを使います。'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: 設定 > パスワードとセキュリティ > 承認と取り消し:「msa」を取り消します。設定 > パスワードとセキュリティ > プライバシー > 広告サービス: パーソナライズ広告をオフ。ファイルマネージャー、セキュリティ、ミュージック、ビデオ、テーマ、ダウンロード、クリーナーの各設定で「おすすめを受け取る」をオフにします。'
'privp.samsung' = 'Samsung: 設定 > プライバシー > カスタマイズサービス: オフ。設定 > プライバシー > その他のプライバシー設定 > 広告: 広告 ID を削除。ホーム画面を長押し > 右へスワイプ: Samsung Free をオフ。Galaxy Store と Samsung アプリのマーケティング通知をオフにします。'
'privp.oppo' = 'OPPO / Realme / OnePlus: ファイルマネージャー、ミュージック、ビデオ、テーマストア、App Market、ブラウザーの設定で「おすすめを受け取る」/「コンテンツのおすすめ」をオフ。設定 > プライバシー > 広告: オフ。'
'privp.vivo' = 'Vivo: i Manager、V-Appstore、ブラウザーの設定でおすすめをオフ。設定 > セキュリティとプライバシー > 広告: オフ。'
'privp.transsion' = 'Tecno / Infinix / itel: Phone Master、Palm Store、Phoenix の通知とおすすめをオフにします。Transsion のシステムテレメトリーは *.shalltry.com と *.transsion-os.com に送られます - これらのドメインを RethinkDNS（カスタムブロックリスト）でブロックしてください。'
'privp.general' = 'すべてのスマホ: 設定 > Google > 広告: 広告 ID を削除。広告ブロックのプライベート DNS をオン（調整 > 1）- アンインストールできないシステムアプリの広告の大半が消えます。残す必要があるのに広告を出すアプリは、RethinkDNS のファイアウォールでネット接続を遮断します（便利なアプリをインストール）。'
'uad.loading' = 'コミュニティのクリーンアップリストを更新中（Universal Android Debloater、約 3 MB）...'
'uad.failed' = 'コミュニティリストを取得できません - ATools 独自のリストで続行します。'
'uad.count' = 'コミュニティリスト: 既知のパッケージ {0} 個。'
'scan.uadcat' = 'コミュニティリスト'
'scan.uadsum' = 'コミュニティリスト: さらに {0} 個のインストール済みアプリが「削除推奨」、{1} 個が「上級」とされています。'
'scan.uadreview' = 'コミュニティリストの「推奨」アプリ {0} 個を今すぐ確認しますか？'
'scan.uadadv' = '「上級」の {0} 個も確認しますか（通常は安全ですが、使っている機能がなくなる場合があります）？'
'lbl.repl' = '代替（便利なアプリをインストール内）:'
'list.factory' = 'サービス / 工場メニュー - 絶対に開かないでください（工場設定を変更したり入力を壊したりする恐れがあります）。'
'home.notallowed' = 'このシステムでは標準のホーム画面を無効にしてはいけません（リカバリー / 起動ループの危険）。新しいランチャーがユーザー補助サービスでホームボタンを引き継ぎます。'
'home.wifiowner' = '保存済みの Wi-Fi ネットワークは {0} が所有しています - 無効にすると消えてしまいます。キャンセルしました。'
'reboot.sync' = '再起動前に Android が変更を保存するまで 15 秒待っています...'
'dns.tvnote' = '一部の TV（特に YaOS / Salute TV や一部の動画配信アプリ）ではプライベート DNS でサービスが動かなくなります - 不具合が出たら「オフ」を選んでください。'
'cat.adblock' = '広告ブロック'
'cat.replace' = 'システムアプリの広告なし代替'
'restore.thisdev' = 'この端末'
'restore.showall' = 'すべての端末のバックアップを表示'
'restore.nonefordev' = 'この端末のバックアップはまだありません - すべての端末のバックアップを表示します（この端末にあるアプリだけが再び有効になります）。'
'main.mic' = 'マイク: 聞き取れるアプリの確認とオン / オフ'
'mic.title' = 'マイク'
'mic.explain' = '下の各アプリは Android にマイクの使用許可を求めています。ON = 動作中に録音可能、OFF は録音できない理由を表示します。変更は記録され、元に戻せます（メインメニュー 9）。'
'mic.tvnote' = 'ほとんどのテレビではマイクはリモコンにあります: 音声ボタンは音声を音声アシスタントアプリ（下に表示）へ送ります。そのアプリをブロックすると音声検索が使えなくなります。'
'mic.reading' = 'マイクのアクセスを確認中...'
'mic.sys.on' = 'システムのマイクスイッチ: ON'
'mic.sys.off' = 'システムのマイクスイッチ: OFF - どのアプリも録音できません'
'mic.sys.turnoff' = 'システムのマイクスイッチをオフ（全アプリを一度にブロック）'
'mic.sys.turnon' = 'システムのマイクスイッチをオン'
'mic.summary' = 'マイクを使えるアプリ {0} 個、使えないアプリ {1} 個。'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF（アプリ無効）'
'mic.off.revoked' = 'OFF（権限を削除）'
'mic.off.blocked' = 'OFF（ブロック）'
'mic.main' = '音声アシスタント'
'mic.lastused' = '最終使用 {0} 前'
'mic.inuse' = '現在マイクを使用中'
'mic.none' = 'マイクを要求するアプリはインストールされていません。'
'mic.prompt' = '詳細を見るアプリ番号、または文字'
'mic.allon' = 'ブロック中の全アプリにマイクを再許可（無効な音声アシスタントも有効化）'
'mic.alloff' = '必須アプリ（通話、Bluetooth）以外の全アプリのマイクをブロック'
'mic.allow' = 'マイクを許可'
'mic.block' = 'マイクをブロック（アプリは動作し続け、録音だけできなくなります）'
'mic.allowed' = 'マイクを許可しました: {0}'
'mic.blocked' = 'マイクをブロックしました: {0}'
'mic.failed' = '{0} の変更を端末が受け入れませんでした。'
'mic.essential' = '通話 / Bluetooth ヘッドセットに必要なため変更しません。'
'mic.perm' = '権限: {0}'
'mic.op' = 'ブロックスイッチ（app-ops）: {0}'
'mic.granted' = '許可済み'
'mic.notgranted' = '未許可'
'mic.sys.failed' = '端末が変更を受け入れませんでした（この機種にはシステムのマイクスイッチがない可能性があります）。'
'mic.done' = '完了: {0} 個のアプリを変更しました。'
'inst.tvbro.tip' = 'TV Bro: 広告ブロックは初期状態でオンです（設定 > 広告ブロック: フィルターリスト、オン / オフ）。GitHub ページから自動更新されるので Play ストアは不要です。'
'main.wake' = 'テレビが勝手についたのはなぜ？（起動原因チェック）'
'main.remote' = 'リモコン操作と PC キーボードからの文字入力'
'main.net' = 'インターネット使用量: データを送受信しているアプリ'
'main.bg' = 'バックグラウンド動作: 使っていないアプリを動かさない'
'main.perms' = '権限: カメラ、位置情報、連絡先、ファイル、重ねて表示...'
'wake.title' = '起動原因チェック: テレビがついたのはなぜ？'
'wake.reading' = 'テレビの電源、HDMI-CEC、イベントのログを読み込み中...'
'wake.uptime' = '前回の起動から {0} 稼働中。起動理由: {1}'
'wake.recentboot' = 'テレビは {0} 前に再起動しました - 再起動（例: 夜間の更新）は勝手についたように見えることがあります。'
'wake.power' = 'Android の電源サービス:'
'wake.reason.hdmi' = '直近の起動は HDMI-CEC からです: 接続機器がテレビの電源を入れるよう要求しました。'
'wake.reason.button' = '直近の起動はボタン（リモコンまたはテレビ本体）からです。'
'wake.reason.app' = '直近の起動はアプリまたはシステムサービス（キャスト、Google Home、タイマーなど）の要求です。'
'wake.cec' = '接続機器から受け取った HDMI-CEC の「電源オン」コマンド:'
'wake.cec.none' = 'テレビの最近のログに HDMI-CEC の「電源オン」コマンドはありません。'
'wake.cec.from' = '電源オンのコマンド {0} 件、送信元: {1}'
'wake.dev.play' = '再生機器（PC、ゲーム機、ストリーミング端末）'
'wake.dev.rec' = 'レコーダー'
'wake.dev.tuner' = 'セットトップボックス / チューナー'
'wake.dev.audio' = 'サウンドバー / AV アンプ'
'wake.dev.other' = 'その他の HDMI 機器'
'wake.screen' = '最近の画面オン / オフ:'
'wake.screen.none' = 'イベントログに画面オン / オフの記録がありません（直近数時間分しか保存されません）。'
'wake.alarms' = 'テレビのプロセッサーを最も頻繁に起こすアプリ（起動以降）:'
'wake.tips' = 'その他のよくある原因: 家のスマホからのキャストや「テレビで見る」（Chromecast built-in はテレビを起動できます）、Google Home のルーティン、テレビ本体のオンタイマー、ネットワーク待機（電源設定の「Wi-Fi / LAN で電源オン」）、夜間にインストールされる更新。'
'wake.opt.cec' = 'HDMI-CEC 設定（機器がテレビの電源を入れないようにする）'
'wake.opt.bg' = 'アプリのバックグラウンド動作を制限'
'remote.title' = 'リモコン'
'remote.help' = '矢印 = 移動、Enter = 決定、Esc / Backspace = 戻る、Home または H = ホーム、+ / - = 音量、M = 消音、Space または P = 再生 / 一時停止、I = 情報、S = 設定、T = 文字入力、Delete = 1 文字削除、Q = 終了。'
'remote.typeprompt' = 'テレビに入力する文字（Enter = 送信、空 = キャンセル）'
'remote.ascii' = 'テレビの文字入力は半角英数字と記号のみ対応です - それ以外の文字は省略しました。'
'remote.sent' = '{0} 文字入力しました。'
'net.title' = 'アプリ別のインターネット使用量'
'net.reading' = 'ネットワーク統計を読み込み中...'
'net.none' = 'この端末はアプリ別のネットワーク統計を提供していません。'
'net.since' = '{0} 以降のデータ。アプリ別のダウンロード（v）/ アップロード（^）、全ネットワーク:'
'net.explain' = '動画配信アプリのダウンロード量が多いのは普通です。使っていないアプリや要注意（黄色）アプリのアップロードは、たいていテレメトリーや広告です。'
'net.total' = '合計: 受信 {0}、送信 {1}。'
'net.prompt' = '操作するアプリの番号、または文字'
'net.uid' = 'システムユーザー {0}'
'bg.title' = 'バックグラウンド動作'
'bg.explain' = '制限したアプリはバックグラウンドでサービスやジョブを動かしたり勝手に起動したりできません。開けば普通に使えます。無効化できないプリインストールアプリに便利です。記録されます - メインメニュー 9 で元に戻せます。'
'bg.reading' = 'バックグラウンド設定を読み込み中...'
'bg.restricted' = '制限中'
'bg.normal' = '通常'
'bg.none' = 'おすすめのアプリはありません - S で任意のアプリを検索できます。'
'bg.restrictall' = 'おすすめのアプリをすべて制限'
'bg.unrestrictall' = 'バックグラウンド制限をすべて解除'
'bg.search' = 'インストール済みアプリを検索'
'bg.searchprompt' = 'パッケージ名の一部'
'bg.nomatch' = '一致するインストール済みアプリはありません。'
'bg.done.on' = 'バックグラウンドを制限: {0}'
'bg.done.off' = 'バックグラウンドを許可: {0}'
'bg.failed' = '{0} の変更を端末が受け入れませんでした。'
'bg.skip' = '{0}: スキップ（ホーム画面、キーボード、音声アシスタント、ATools でインストール、または必須）。'
'bg.count' = '{0} 個のアプリを変更しました。'
'perm.title' = '権限'
'perm.explain' = '重要な機能を使えるアプリを確認します。グループを選ぶとアプリが表示されます。ブロックすると権限を取り消し、app-ops でもブロックするので、アプリは簡単に取り戻せません。記録されます - メインメニュー 9 で元に戻せます。'
'perm.reading' = '権限を読み込み中...'
'perm.g.camera' = 'カメラ'
'perm.g.location' = '位置情報'
'perm.g.contacts' = '連絡先'
'perm.g.files' = '写真、動画、ファイル'
'perm.g.overlay' = '他のアプリの上に重ねて表示'
'perm.g.install' = '他のアプリのインストール'
'perm.g.sms' = 'SMS'
'perm.g.calls' = '通話履歴'
'perm.g.phone' = '端末の識別情報（IMEI、電話番号）'
'perm.g.mic' = 'マイク（マイク画面を開く）'
'perm.count' = 'アクセスあり {0}、なし {1}'
'perm.access' = 'アクセスあり'
'perm.blocked' = 'アクセスなし'
'perm.none' = 'これを要求するインストール済みアプリはありません。'
'perm.allow' = '許可'
'perm.block' = 'ブロック'
'perm.allowed' = '許可しました: {0}'
'perm.blockdone' = 'ブロックしました: {0}'
'perm.blockall' = '必須アプリ以外の一覧の全アプリでブロック'
'mic.rec' = '音声認識: 音声を文字にするアプリ'
'mic.rec.title' = '音声認識'
'mic.rec.explain' = 'SmartTube などのアプリは、音声をこのアプリに渡して文字にします。Google の認識には Google TV Home が必要な場合があります。FUTO Voice Input のようなオフライン認識はなくても動きます。記録されます - メインメニュー 9 で元に戻せます。'
'mic.rec.current' = '現在の音声認識: {0}'
'mic.rec.none' = 'この端末に音声認識アプリが見つかりません。'
'mic.rec.done' = '音声認識を {0} に設定しました。'
'inst.futo.tip' = 'FUTO Voice Input: 端末で一度開いて設定を終え、音声モデルをダウンロードしてください。次に マイク > V（音声認識）で選びます。音声入力に使うアプリを Android に聞かれたら FUTO Voice Input を選んでください。何も聞こえない場合は、テレビがリモコンのマイクをこのアプリに渡していません - 同じ場所で Google に戻してください。'
'main.open' = 'テレビでアプリを開く'
'open.title' = 'アプリを開く'
'open.prompt' = '開くアプリの番号、または一覧を絞り込む文字（Enter = 戻る）'
'open.filter' = '絞り込み:「{0}」（{1} 個のアプリ）'
'open.none' = '一致するアプリはありません。'
'con.exit' = 'メインメニューに戻るには: exit と入力するか、空の行で Esc、または Ctrl+C を押します。上 / 下矢印 = 以前のコマンド。'
}


$Script:Strings['ko'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'
'yn.no' = '[y/N]'
'yn.invalid' = 'y(예) 또는 n(아니오)로 답하세요.'
'key.invalid' = '다음 중에서 선택하세요:'
'pause' = '계속하려면 Enter 키를 누르세요'
'choice' = '선택'
'back' = '뒤로'
'cancelled' = '취소했습니다.'
'invalid.number' = '잘못된 번호입니다.'
'continue.anyway' = '그래도 계속할까요?'
'installed' = '설치됨'
'downloading' = '다운로드 중...'
'download.failed' = '다운로드 실패:'
'report.saved' = '저장 위치: {0}'
'log.fail' = '변경 기록을 쓸 수 없습니다.'
'tv.refused' = 'TV가 거부했습니다:'
'bye' = '연결을 끊었습니다. 보안을 위해 TV의 "USB 디버깅"을 다시 끌 수 있습니다(설정 > 시스템 > 개발자 옵션).'
'start.reconnect' = '마지막 TV({0})에 다시 연결 중...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB는 Android 기기와 통신하는 Google 공식 도구입니다. 이 프로그램 옆에 압축이 풀리는 휴대용 폴더(약 7MB)로, Windows에는 아무것도 설치되지 않습니다. 다운로드하면 Google Platform-Tools 라이선스에 동의하는 것입니다.'
'adb.download' = '지금 다운로드할까요?'
'adb.needed' = '이 작업에는 ADB가 필요합니다.'
'adb.notfound' = '압축을 푼 뒤 adb.exe를 찾을 수 없습니다.'
'adb.ready' = 'ADB가 준비되었습니다.'
'adb.sigok' = 'adb.exe 서명이 유효합니다({0}).'
'adb.signo' = 'adb.exe 서명을 확인할 수 없습니다({0}).'
'find.nolan' = '홈 네트워크 어댑터가 없습니다(VPN / 가상만 있음). TV의 IP 주소를 입력하세요.'
'find.scanning' = '{0}에서 Android 기기를 찾는 중...'
'find.none' = 'TV를 찾지 못했습니다. "USB 디버깅"이 켜져 있고 같은 네트워크인지 확인하거나 IP 주소를 입력하세요.'
'find.found' = '찾은 기기:'
'find.pick' = '연결할 번호(Enter = 1)'
'conn.title' = 'TV에 연결'
'conn.last' = '마지막 TV에 연결({0})'
'conn.search' = '내 네트워크 자동 검색'
'conn.typeip' = 'TV IP 주소 입력'
'conn.pair' = '코드로 페어링("무선 디버깅", 최신 펌웨어)'
'conn.usb' = 'USB 케이블로 연결된 기기'
'conn.help' = 'TV에서 디버깅을 켜는 방법은?'
'conn.ipprompt' = 'IP 주소(예: 192.168.1.23 또는 192.168.1.23:5555)'
'conn.connecting' = '{0}에 연결 중...'
'conn.unreachable' = '그 주소로 TV에 연결할 수 없습니다.'
'conn.unreachable.hint' = 'IP, TV 전원, 디버깅 활성화를 확인하세요. "무선 디버깅"은 다른 포트를 쓰므로 검색이나 페어링을 사용하세요.'
'conn.lookattv' = 'TV를 보세요: "USB 디버깅을 허용하시겠습니까?" 창이 나타나야 합니다.'
'conn.allow' = '"이 컴퓨터에서 항상 허용"에 체크하고 허용을 선택하세요. 최대 2분 기다립니다...'
'conn.notauth' = 'TV가 이 PC를 허용하지 않았습니다.'
'conn.notauth.hint' = '창이 나타나지 않았다면 TV에서 디버깅을 껐다가 다시 켜고 다시 시도하세요.'
'conn.ok' = '{0}에 연결되었습니다.'
'conn.lost' = 'TV 연결이 끊겼습니다 - 다시 연결 중...'
'usb.none' = 'USB 기기를 찾지 못했습니다.'
'pair.explain' = 'TV에서: 개발자 옵션 > 무선 디버깅 > "페어링 코드로 기기 페어링". IP:포트와 6자리 코드가 표시됩니다.'
'pair.hostport' = '페어링 창에 표시된 IP:포트'
'pair.code' = '6자리 코드'
'pair.ok' = '페어링했습니다.'
'pair.next' = '이제 무선 디버깅 메인 화면에 표시된 IP:포트(다른 포트)를 사용하세요.'
'pair.connectport' = '무선 디버깅 메인 화면의 IP:포트'
'pair.fail' = '페어링에 실패했습니다. 코드는 금방 만료되니 페어링 창을 다시 열고 재시도하세요.'
'help.title' = '디버깅 켜기(한 번만)'
'help.1' = '1. 설정 > 시스템 > 정보(또는 기기 환경설정 > 정보). "빌드" / "Android TV OS 빌드"에서 OK를 7번 눌러 개발자가 되었다는 메시지가 나올 때까지 누르세요.'
'help.2' = '2. 설정 > 시스템 > 개발자 옵션: "USB 디버깅"을 켜세요. 많은 TV에서 이것으로 5555 포트의 네트워크 연결도 허용됩니다.'
'help.3' = '3. 대신 "무선 디버깅"이 있으면 켜고 페어링 옵션을 사용하세요.'
'help.4' = '4. TV IP: 설정 > 네트워크 및 인터넷 > 사용 중인 네트워크. 설정을 열 수 없으면 공유기의 연결 기기 목록을 확인하세요.'
'help.5' = '5. PC와 TV는 같은 홈 네트워크에 있어야 합니다. PC의 VPN 앱이 로컬 연결을 막을 수 있으니 LAN 접근을 허용하거나 일시 중지하세요.'
'help.6' = '6. 처음 연결할 때 TV에 "USB 디버깅을 허용하시겠습니까?"가 나오면 "항상 허용"에 체크하고 허용을 선택하세요.'
'help.7' = '작업을 마치면 디버깅을 다시 끌 수 있습니다 - 가장 안전합니다.'
'main.connected' = '연결됨: {0}  ({1})  Android {2}'
'main.notconnected' = '아직 연결된 TV가 없습니다 - [1]을 선택하거나 아무 작업이나 선택하면 물어봅니다.'
'main.connect' = 'TV에 연결 / TV 바꾸기'
'main.scan' = '애드웨어, 악성코드, 불필요한 앱 검사'
'main.list' = '설치된 앱 - 설명이 포함된 전체 목록(앱 관리)'
'main.install' = '유용한 앱 설치(이 PC가 다운로드, Play 스토어 불필요)'
'main.apk' = '이 PC에서 APK / APKS / XAPK 파일 설치'
'main.home' = '홈 화면: 런처 바꾸기 / 기본 런처 끄기'
'main.tweaks' = '조정: 광고 차단 DNS, HDMI-CEC 전원 켜짐, 애니메이션, 캐시'
'main.backup' = '앱 상태 및 설정 백업'
'main.undo' = '이 프로그램이 한 변경 되돌리기'
'main.restore' = '백업에서 앱 상태 복원'
'main.console' = 'ADB 명령 콘솔(고급)'
'main.emergency' = '긴급: 홈 화면 없음 / 설정을 열 수 없음'
'main.reboot' = 'TV 다시 시작'
'main.lang' = '언어'
'main.quit' = '종료'
'reboot.confirm' = '지금 TV를 다시 시작할까요?'
'reboot.done' = 'TV가 다시 시작됩니다. 다음 작업 전에 1분 정도 기다리세요.'
'state.enabled' = '사용'
'state.disabled' = '사용 안 함'
'state.removed' = '사용자에서 제거됨'
'state.absent' = '설치 안 됨'
'src.preinstalled' = '사전 설치'
'lbl.package' = '패키지'
'lbl.type' = '종류'
'lbl.risk' = '위험'
'lbl.state' = '상태'
'lbl.source' = '출처'
'lbl.version' = '버전'
'lbl.whatitis' = '설명:'
'lbl.youlose' = '잃는 것:'
'act.disable' = '사용 중지'
'act.enable' = '사용'
'act.remove' = '사용자에서 제거(되돌릴 수 있음)'
'act.uninstall' = '완전히 제거'
'act.restore' = '다시 설치(공장 사본)'
'act.skip' = '건너뛰기'
'act.stop' = '중지'
'act.open' = 'TV에서 열기'
'act.forcestop' = '지금 강제 중지'
'act.settings' = 'TV에서 이 앱의 설정 페이지 열기'
'act.cleardata' = '모든 데이터 삭제(되돌릴 수 없음)'
'app.disabled' = '사용 중지했습니다(되돌리기: 메인 메뉴 9).'
'app.enabled' = '사용하도록 했습니다.'
'app.removed' = '이 사용자에서 제거했습니다(되돌리기: 메인 메뉴 9).'
'app.restored' = '다시 설치했습니다.'
'app.uninstalled' = '제거했습니다.'
'app.tryremove' = '대신 "사용자에서 제거"를 시도할까요(이것도 되돌릴 수 있음)?'
'app.backupapk' = '먼저 APK 사본을 보관할까요(되돌리기로 다시 설치할 수 있게)?'
'app.nolaunch' = '이 앱에는 TV에서 열 수 있는 화면이 없습니다.'
'app.opened' = 'TV에서 열었습니다.'
'app.stopped' = '중지했습니다.'
'app.settingsopen' = 'TV에 설정 페이지가 열려 있습니다.'
'app.clearwarn' = '앱의 데이터, 로그인, 설정이 영구 삭제됩니다. 되돌릴 수 없습니다.'
'app.cleared' = '데이터를 삭제했습니다.'
'home.iscurrent' = '이 앱은 현재 홈 화면입니다. 다른 홈 화면 없이 끄면 TV에 홈 화면이 없어집니다(긴급 옵션으로 복구).'
'backup.title' = '백업'
'backup.explain' = '전체 앱 목록(사용 / 사용 안 함)과 모든 Android 설정을 이 PC의 backups\<기기>\<날짜와 시간>에 저장합니다. 메인 메뉴 0에서 각 앱을 여기 저장된 상태로 되돌릴 수 있습니다.'
'backup.saved' = '{0} 저장함'
'backup.askapk' = '직접 설치한 앱의 APK 파일도 복사할까요?(시간이 걸릴 수 있음)'
'backup.apkok' = 'APK 파일 {1}개 중 {0}개 저장함'
'backup.apkfail' = '{0}의 APK를 복사할 수 없습니다.'
'backup.done' = '백업 저장 위치: {0}'
'scan.title' = '애드웨어, 악성코드, 불필요한 앱 검사'
'scan.reading' = '앱 목록을 읽는 중...'
'scan.noread' = '앱 목록을 읽을 수 없습니다.'
'scan.checksec' = '보안 검사 중...'
'scan.summary' = '앱: {0}.  알려진 애드웨어 / 불필요한 앱: {1}.  보안 발견 사항: {2}.  의심스러운 이름: {3}.'
'scan.sechead' = '보안 검사:'
'scan.secfinding' = '보안 발견 사항'
'scan.unrecognised' = '알 수 없음'
'scan.unrec.info' = '이 프로그램의 목록에 없습니다. 이름이 광고, 추적, 추천과 관련된 것 같으니 확실할 때만 끄세요.'
'scan.unrec.lose' = '알 수 없음 - 아무것도 아닐 수도, 제조사 기능일 수도 있습니다.'
'scan.nothing' = '처리할 활성 항목이 더 없습니다.'
'scan.review' = '활성 항목 {0}개를 하나씩 검토할까요?'
'scan.keys' = 'D = 사용 중지(권장, 기기에 남지만 실행되지 않음), R = 사용자에서 제거(되돌릴 수 있음), U = 완전히 제거(직접 설치한 앱), Enter = 건너뛰기, Q = 중지.'
'scan.notfactory' = '별도로 설치됨 - 공장 소프트웨어가 아닙니다.'
'scan.done' = '검토를 마쳤습니다.'
'scan.updatenote' = '큰 펌웨어 업데이트가 사용 중지한 앱을 다시 켜는 경우가 있으니 업데이트 후 다시 검사하세요.'
'sec.fakesys' = '{0}: Android / Google 시스템 구성 요소처럼 이름이 붙었지만 별도로 설치됨 - 전형적인 악성코드 위장입니다.'
'sec.access' = '{0}에 접근성 권한이 있습니다: 화면의 모든 내용을 읽고 버튼을 누를 수 있습니다. 직접 고른 런처 / 버튼 매핑 앱이라면 괜찮습니다.'
'sec.notif' = '{0}은(는) 모든 알림을 읽을 수 있습니다.'
'sec.admin' = '{0}은(는) 기기 관리자입니다(기기를 잠그고 제거를 막을 수 있음).'
'sec.overlay' = '{0}은(는) 다른 앱 위에 표시할 수 있습니다(팝업 광고에 흔히 쓰이는 방법).'
'sec.installer' = '{0}은(는) 다른 앱을 설치할 수 있습니다.'
'sec.sideload' = '{0}은(는) 앱 스토어 밖에서 설치되었습니다.'
'sec.vo1d' = '시스템 파티션에서 TV 박스 악성코드 Android.Vo1d 파일이 발견되었습니다. 앱을 끄는 것으로는 제거되지 않으니 제조사 공식 펌웨어를 설치하세요.'
'sec.root' = '기기가 루팅되어 있습니다("su" 있음). 직접 한 경우에만 괜찮습니다.'
'list.title' = '설치된 앱'
'list.reading' = '설치된 모든 앱을 읽는 중(몇 초)...'
'list.legend' = 'ON / OFF / DEL = 상태.  SYS = 공장 앱, SYS+ = 업데이트된 공장 앱, USER = 나중에 설치.  노란색 = 광고/불필요, 빨간색 = 의심.'
'list.status' = '앱 {1}개 중 {0}개 표시({2}). 설명이 있는 앱: {3}.'
'list.textfilter' = '텍스트 필터: "{0}"'
'list.f.USER' = '직접 설치 + 표시된 앱'
'list.f.ALL' = '모든 앱'
'list.f.SYS' = '공장 앱'
'list.f.OFF' = '사용 안 함 / 제거됨'
'list.find' = '텍스트 검색'
'list.export' = 'CSV로 내보내기'
'list.refresh' = '새로 고침'
'list.prompt' = '세부 정보/작업할 앱 번호 또는 문자'
'list.findprompt' = '검색할 텍스트(Enter = 지우기)'
'list.nodesc' = '이 패키지에 대한 설명이 없습니다.'
'list.essential' = '필수 시스템 구성 요소입니다. 변경하면 기기가 고장날 수 있습니다.'
'cat.launchers' = '홈 화면(런처)'
'cat.vpn' = 'VPN / 프록시'
'cat.browsers' = '브라우저'
'cat.media' = '동영상 및 미디어'
'cat.tools' = '도구'
'inst.title' = '유용한 앱 설치'
'inst.explain' = '이 PC가 각 앱을 공식 출처(개발자 GitHub, F-Droid 또는 공식 사이트)에서 다운로드해 기기에 직접 설치합니다. Play 스토어나 Google 계정이 필요 없습니다. 이 앱들은 Play 스토어로 업데이트되지 않으니, 업데이트하려면 이 메뉴를 다시 실행하세요.'
'inst.prompt' = '설치할 번호(예: 2 또는 2,7,9), B = 뒤로'
'inst.skiptok' = '"{0}" 건너뜀'
'inst.already' = '이미 설치됨({0}).'
'inst.update' = '최신 버전을 다운로드해 다시 설치(업데이트)할까요?'
'inst.abi' = '프로세서 종류: {0}'
'inst.fdroid' = 'F-Droid: 버전 {0}'
'inst.fdroidnone' = 'F-Droid에 이 프로세서용 빌드가 없습니다.'
'inst.ghrelease' = 'GitHub 릴리스 {0}, 파일 {1}'
'inst.noapkasset' = '최신 GitHub 릴리스({0})에 APK 파일이 없습니다.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = '다운로드를 찾을 수 없습니다:'
'inst.downloading' = '{0} 다운로드 중'
'inst.toosmall' = '다운로드한 파일이 너무 작습니다 - 앱이 아닙니다.'
'inst.saved' = '저장함 {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = '기기에 설치 중...'
'inst.failed' = '설치 실패:'
'inst.ok' = '설치됨: {0}'
'inst.okupdate' = '설치됨(기존 앱 업데이트).'
'inst.updatenote' = '나중에 업데이트하려면 이 메뉴를 다시 실행하세요(설정은 유지됨).'
'inst.opennow' = '지금 기기에서 열까요?'
'inst.tryplay' = '대신 기기에서 Play 스토어 페이지를 열까요?'
'inst.playopen' = '기기에 Play 스토어 페이지가 열려 있습니다.'
'inst.e.sig' = '다른 출처(예: Play 스토어)의 사본이 다른 서명으로 설치되어 있습니다. 먼저 제거하세요.'
'inst.e.abi' = '이 파일은 다른 종류의 프로세서용입니다.'
'inst.e.sdk' = '앱이 기기보다 최신 Android를 요구합니다.'
'inst.e.space' = '여유 공간이 부족합니다. 조정 > 캐시 지우기를 해보거나 앱을 제거하세요.'
'inst.e.downgrade' = '더 새로운 버전이 이미 설치되어 있습니다.'
'inst.e.parse' = '파일이 올바른 앱이 아니거나, 손상되었거나, .apks / .xapk로 설치해야 하는 패키지입니다.'
'apk.title' = '이 PC에서 앱 파일 설치'
'apk.warn' = '공식 사이트나 개발자 GitHub의 파일만 설치하세요. 아무 다운로드 사이트의 APK가 애드웨어의 주요 경로입니다. 지원: .apk(하나 또는 여러 조각 함께), .apks 및 .xapk 패키지.'
'apk.dialog' = '설치할 앱 파일 선택'
'apk.typepath' = '창에서 파일을 고르지 않았습니다 - 이 창에 파일을 붙여넣거나 끌어다 놓을 수도 있습니다.'
'apk.path' = '파일 경로(여러 개: "경로1" "경로2")'
'apk.notfound' = '파일을 찾을 수 없습니다: {0}'
'apk.apkm' = '.apkm 파일은 APKMirror가 암호화해 직접 설치할 수 없습니다 - .apk 또는 .apks 버전을 받으세요.'
'apk.confirm' = '지금 설치할까요?'
'apk.multi' = '.apk 파일 여러 개: 하나의 분할 앱으로 함께 설치합니다.'
'apk.bundleparts' = '패키지를 열었습니다: 이 기기에 맞는 {0}개 부분을 설치합니다.'
'apk.emptybundle' = '패키지에 앱 파일이 없습니다.'
'apk.bundlefail' = '패키지를 열 수 없습니다:'
'apk.obb' = '추가 게임 데이터(OBB)를 복사했습니다.'
'home.title' = '홈 화면(런처)'
'home.explain' = '광고 없는 홈 화면을 고르세요. 프로그램이 이 PC로 다운로드해 설치하고 홈 버튼이 이를 열도록 하며, 기본 홈 화면이 홈 버튼을 내주지 않으면 기본 화면을 끌 수 있습니다(메모리 절약, 자동 안전 확인 포함).'
'home.current' = '현재 홈 화면: {0}'
'home.currentmark' = '현재 홈'
'home.nohome' = '긴급 대체 - 진짜 홈 화면이 아닙니다!'
'home.otherinstalled' = '이 TV에 설치된 다른 홈 화면 앱.'
'home.stockdisabled' = '꺼진 기본 홈 화면: {0}'
'home.menu.disablestock' = '지금 기본 홈 화면 끄기(현재 런처는 유지)'
'home.menu.restore' = '기본 홈 화면 다시 켜기'
'home.needother' = '먼저 다른 런처를 설정하세요(목록에서 선택).'
'home.installing' = '{0} 설치 중...'
'home.notinstalled' = '런처를 설치할 수 없습니다.'
'home.openonce' = '초기 설정을 마치도록 한 번 여는 중(TV의 요청을 수락하세요)...'
'home.setting' = '기본 홈 화면으로 설정 중...'
'home.isdefault' = '{0}이(가) 이제 기본 홈 앱입니다.'
'home.rejected' = '시스템이 다른 기본 홈 앱을 받아들이지 않았습니다(Google TV에서는 정상).'
'home.testing' = '테스트: TV의 홈 버튼을 누르는 중...'
'home.works' = '홈 버튼이 새 홈 화면을 엽니다.'
'home.stillopens' = '홈 버튼이 여전히 여는 것: {0}'
'home.offerstock' = '기본 홈 화면이 아직 설치되어 백그라운드에서 실행 중입니다. 끄면 메모리가 확보되고 광고 / 추천이 로드되지 않습니다.'
'home.disablestock.q' = '기본 홈 화면도 끌까요?'
'home.options' = '기본 홈 화면이 홈 버튼을 붙잡고 있습니다. 해결 방법을 고르세요:'
'home.opt.disable' = '기본 홈 화면 끄기(가장 확실, 메모리 확보, 자동 확인)'
'home.opt.override' = '기본은 두고 새 런처가 홈 버튼을 가로채게 하기(접근성 서비스)'
'home.opt.leave' = '그대로 두기'
'home.override.on' = '홈 버튼 서비스를 켰습니다.'
'home.override.projectivy' = 'Projectivy에서: 설정 > 일반 > "Override current launcher"가 켜져 있어야 합니다.'
'home.override.tvlauncher' = 'TV Launcher 설정에서 "Home key override"를 켜세요.'
'home.override.manual' = '런처 설정을 열어 홈 버튼 가로채기를 켠 다음 홈을 누르세요.'
'home.override.none' = '{0}에는 홈 버튼 서비스가 없습니다 - 옵션 1을 사용하세요.'
'home.notahome' = '{0}은(는) 홈 화면 앱이 아닙니다.'
'home.nostock' = '켜져 있는 기본 홈 화면이 없습니다.'
'home.disablestock.title' = '기본 홈 화면 끄기'
'home.stocklist' = '끌 항목: {0}'
'home.disablestock.warn' = '기본 화면의 추천, 광고, 제조사 바로가기가 사라집니다(Google TV에서는 프로필 선택과 "추천" 탭도). 앱, Play 스토어, 입력 전환, 음성 검색은 계속 작동합니다. 이후 설정은 새 런처에서 열어야 합니다.'
'home.settingsvisible' = 'TV 설정이 앱 목록에 있으므로 새 런처에서 열 수 있습니다.'
'home.settingshidden' = 'TV 설정이 앱 목록에 없습니다. 자체 설정 버튼이 있는 런처(Projectivy에 있음)를 쓰거나 메인 메뉴 E > 설정 열기를 사용하세요.'
'home.emergencynote' = '문제가 생기면: 메인 메뉴 [E] 긴급에서 기본 홈 화면을 다시 켭니다.'
'home.disablestock.confirm' = '지금 끌까요?'
'home.stockoff' = '기본 홈 화면을 껐습니다(앱 {0}개). 새 런처가 홈 화면입니다.'
'home.safety' = '안전 확인 실패: 새 런처가 이어받지 못했습니다. 기본 홈 화면을 다시 켜는 중...'
'home.restoredstock' = '기본 홈 화면을 복원했습니다.'
'emerg.title' = '긴급 - 홈 화면 없음 / 설정 없음'
'emerg.explain' = 'TV가 검은 화면이나 "홈 앱 없음"을 보여주거나 설정을 열 수 없을 때 사용하세요(예: 기본 런처를 직접 끈 뒤).'
'emerg.noconn' = '연결되지 않았습니다. 공유기의 연결 기기 목록에서 TV IP를 찾아 "TV IP 주소 입력"을 사용하세요. "무선 디버깅"을 썼다면 네트워크 검색을 사용하세요(무작위 포트를 찾음). 연결 없이: 리모컨의 설정 / 톱니바퀴 버튼, 입력 버튼 패널을 누르거나 어시스턴트에게 "설정 열어줘"라고 말한 뒤 설정 > 앱 > 모든 앱 보기 > 시스템 앱 표시 > 홈 앱 > 사용.'
'emerg.opt.home' = '기본 홈 화면을 다시 켜고 홈 버튼 고치기'
'emerg.opt.settings' = '지금 화면에 설정 열기'
'emerg.opt.undoall' = '이 프로그램이 한 변경 되돌리기'
'emerg.enabled' = '다시 켬: {0}'
'emerg.result' = '기본 앱 {0}개를 다시 켰습니다. 현재 화면: {1}'
'emerg.settingsopen' = '이제 TV에 설정이 열려 있어야 합니다.'
'tw.title' = '조정'
'tw.dns' = '비공개 DNS로 기기 전체 광고 차단'
'tw.cec' = 'HDMI-CEC: 다른 기기가 TV를 켜지 못하게 하기'
'tw.anim' = '애니메이션 속도(더 빠른 메뉴)'
'tw.cache' = '모든 앱 캐시 지우기(공간 확보, 안전)'
'tw.privacy' = '개인정보 설정 체크리스트'
'tw.anim.off' = '끔'
'tw.anim.normal' = '보통'
'tw.anim.done' = '애니메이션 설정 3개 중 {0}개를 바꿨습니다.'
'tw.cache.done' = '앱 캐시를 지웠습니다.'
'dns.old' = '비공개 DNS는 Android 9 이상이 필요합니다.'
'dns.current' = '현재: 모드={0}, 서버={1}'
'dns.explain' = '비공개 DNS는 기기 전체가 광고·추적 도메인을 차단하는 필터 서버로 주소를 조회하게 합니다 - 모든 앱에 적용됩니다. 동영상과 같은 서버에서 나오는 광고(YouTube)는 막지 못합니다. 문제가 생기면 "끔"을 고르세요.'
'dns.adguard' = '광고와 추적기 차단'
'dns.mullvad' = '광고와 추적기 차단'
'dns.custom' = '사용자 지정 DNS-over-TLS 호스트 이름'
'dns.off' = '끔(일반 DNS)'
'dns.hostprompt' = '호스트 이름(예: dns.example.com)'
'dns.badhost' = '올바른 호스트 이름이 아닙니다.'
'dns.ok' = '비공개 DNS를 {0}(으)로 설정했습니다.'
'dns.fail' = '기기가 설정을 받아들이지 않았습니다.'
'dns.offok' = '비공개 DNS를 껐습니다.'
'cec.state' = 'CEC 켜짐: {0}  HDMI 명령으로 켜짐: {1}  (전역 설정: {2} / {3})'
'cec.explain' = '게임기, 사운드바, 리시버, 일부 PC는 TV를 켜는 HDMI-CEC 명령을 보냅니다. 제조사 자체 메뉴(T-Link, Bravia Sync, Anynet+...)가 있을 수 있으니 그것도 확인하세요.'
'cec.nowake' = 'CEC는 유지하되 기기가 TV를 켜지 못하게 하기'
'cec.off' = 'HDMI-CEC 완전히 끄기'
'cec.on' = 'HDMI-CEC 다시 완전히 켜기'
'cec.done' = '완료했습니다.'
'cec.fail' = '이 TV는 PC에서 변경을 허용하지 않습니다 - TV 자체 메뉴를 사용하세요.'
'priv.1' = '1. 설정 > 개인정보 보호 > 광고: 광고 ID를 삭제하거나 재설정하고 맞춤 광고를 거부하세요.'
'priv.2' = '2. 설정 > 개인정보 보호 > 사용 및 진단: 끄세요.'
'priv.3' = '3. 설정 > 개인정보 보호 > 위치: 필요 없으면 끄세요.'
'priv.4' = '4. 제조사 개인정보 메뉴(보통 설정 > 개인정보 보호, 시스템 또는 "사용자 계약"): "시청 정보", ACR / 콘텐츠 인식, "경험 개선" 프로그램 동의를 철회하세요.'
'priv.5' = '5. Google TV: 설정 > 계정 > 내 계정 > "앱 전용 모드"로 모든 추천 행을 없앨 수 있습니다.'
'priv.6' = '6. 설정 > 앱 > 보안 > 알 수 없는 출처: 필요하지 않다면 어떤 앱도 다른 앱을 설치하지 못하게 하세요.'
'undo.title' = '변경 되돌리기'
'undo.none' = '이 기기에서 되돌릴 것이 없습니다.'
'undo.all' = '모두 되돌리기'
'undo.one' = '하나씩'
'undo.pick' = '번호 선택'
'undo.pickprompt' = '되돌릴 번호(예: 1,3)'
'undo.ask' = '{0} {1}을(를) 되돌릴까요?'
'undo.done' = '되돌림: {0} {1}'
'undo.fail' = '되돌릴 수 없음: {0} {1}'
'undo.noapk' = '{0}의 APK 백업이 없습니다 - 출처에서 다시 설치하세요(앱 설치 메뉴 또는 Play 스토어).'
'undo.restartnote' = '일부 변경은 다시 시작해야 완전히 적용됩니다.'
'restore.title' = '백업에서 앱 상태 복원'
'restore.none' = '백업이 없습니다.'
'restore.pick' = '백업 번호(Enter = 취소)'
'restore.nothing' = '백업 당시 켜져 있던 앱은 모두 아직 켜져 있습니다.'
'restore.count' = '백업 당시 켜져 있던 앱 {0}개가 지금은 꺼져 있습니다:'
'restore.confirm' = '모두 다시 켤까요?'
'con.title' = 'ADB 명령 콘솔'
'con.warn' = '경고: 여기 입력한 명령은 안전장치 없이 기기로 바로 전달됩니다. 일부(uninstall, clear, settings put, rm, wipe...)는 되돌릴 수 없거나 기기를 못 쓰게 만들 수 있으며, 되돌리기용으로 기록되지 않습니다. 이해하는 명령만 실행하세요.'
'con.help' = 'adb 명령(예: "shell pm list packages", "reboot")이나 기기 셸 명령(예: "pm list packages -d", "dumpsys battery")을 바로 입력하세요. "adb"와 기기는 자동으로 붙습니다. Esc는 실행 중인 명령(예: logcat)을 멈춥니다. 나가려면 exit를 입력하세요.'
'con.accept' = '이해했습니다 - 콘솔을 열까요?'
'con.nointeractive' = '여기서는 대화형 셸을 지원하지 않습니다 - 명령을 바로 입력하세요.'
'con.nos' = '기기는 자동으로 선택됩니다 - "-s"는 빼세요.'
'con.danger' = '이 명령은 기기의 내용을 바꾸거나 지울 수 있으며 되돌릴 수 없을 수도 있습니다.'
'con.runanyway' = '그래도 실행할까요?'
'con.stopped' = '중지했습니다.'
'main.files' = '이 PC에서 TV의 다운로드 폴더로 파일 보내기'
'files.title' = 'TV로 파일 보내기'
'files.explain' = '이 PC의 파일이나 폴더 전체를 기기의 다운로드 폴더(/sdcard/Download)로 복사합니다. 동영상, 음악, 사진, APK, 문서 등 모든 파일 형식. 파일 관리자(예: Material Files)나 VLC, Kodi 같은 플레이어로 여세요.'
'files.pickfiles' = '파일 선택'
'files.pickfolder' = '폴더 전체 선택'
'files.show' = 'TV 다운로드 폴더 내용 보기'
'files.dialog' = '보낼 파일 선택'
'files.folderdialog' = '보낼 폴더 선택'
'files.space' = 'TV 여유 공간: {0} GB. 보낼 크기: {1} MB.'
'files.nospace' = 'TV에 여유 공간이 부족할 수 있습니다.'
'files.esc' = '큰 파일은 시간이 걸릴 수 있습니다. Esc는 현재 파일을 취소합니다.'
'files.sending' = '{0} 보내는 중...'
'files.ok' = '보냄: {0}'
'files.fail' = '보낼 수 없음: {0}'
'files.done' = '항목 {0}개가 이제 TV의 {1}에 있습니다.'
'files.where' = 'TV에서: 파일 관리자("유용한 앱 설치"의 Material Files)나 VLC / Kodi를 열고 Download로 이동하세요.'
'files.listing' = 'TV의 {0} 내용:'
'cat.games' = '게임 및 게임 스트리밍'
'inst.matvt.setup' = 'MATVT 설정 중: 먼저 다른 앱 위에 표시 권한, 그다음 서비스를 켭니다...'
'inst.matvt.ok' = 'MATVT가 준비되었습니다. 리모컨의 Info 버튼(또는 설정한 키)으로 포인터를 표시 / 숨깁니다. 리모컨이 반응하지 않으면 ATools > 되돌리기를 쓰거나 USB 마우스를 연결해 설정 > 접근성에서 MATVT를 끄세요.'
'inst.matvt.fail' = 'MATVT 설정을 자동으로 끝내지 못했습니다. TV에서: 먼저 설정 > 앱 > 특별한 앱 액세스 > 다른 앱 위에 표시 > MATVT: 허용, 그다음 설정 > 접근성 > MATVT: 켜기.'
'dev.title' = '어떤 종류의 기기를 다루나요?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV 박스...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind 등 Alice 탑재 TV)'
'dev.salute' = 'Salute TV - Sber  (StarOS TV, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, Fire TV Edition TV)'
'dev.phone' = 'Android 스마트폰 또는 태블릿  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = '기타 TV OS(Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - 할 수 있는 일'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android 휴대폰 / 태블릿'
'dev.detected' = '연결된 기기는 다음으로 보입니다: {0}.'
'dev.switch' = '이 기기 종류로 바꿀까요(권장)?'
'main.devtype' = '기기 종류: {0}'
'main.changedev' = '기기 종류 바꾸기'
'other.title' = '기타 TV OS'
'other.why' = 'Samsung Tizen, LG webOS, Roku, Hisense VIDAA는 컴퓨터에서 앱을 관리할 수 없습니다(ADB 없음). 개발자 도구는 제조사 계정이 필요하고 시스템 앱을 제거하거나 끌 수 없어서 ATools로 정리할 수 없습니다. 대신 메뉴에서 추적과 광고를 끌 수 있습니다(이름은 모델과 연식에 따라 다름):'
'other.tizen' = 'Samsung (Tizen): 설정 > 지원(또는 일반 및 개인정보) > 약관 및 개인정보: 시청 정보 서비스, 관심 기반 광고, 음성 인식 서비스를 끄세요.'
'other.webos' = 'LG (webOS): 설정 > 전체 설정 > 일반 > 시스템 > 추가 설정: Live Plus와 홈 프로모션을 끄세요. 사용자 계약에서 시청 정보, 음성 정보, 관심 기반 광고 동의를 철회하세요.'
'other.roku' = 'Roku: 설정 > 개인정보 > 스마트 TV 경험: "TV 입력의 정보 사용"을 끄세요. 설정 > 개인정보 > 광고: "광고 추적 제한"을 켜세요.'
'other.vidaa' = 'Hisense (VIDAA): 설정 > 시스템 / 지원 > 개인정보: 시청 정보(스마트 콘텐츠 / ACR)와 광고 맞춤 설정을 끄세요.'
'other.router' = '이런 TV에 가장 좋은 광고 차단: 공유기 DNS를 AdGuard DNS(94.140.14.14와 94.140.15.15) 같은 광고 차단 DNS로 설정하거나 Pi-hole / AdGuard Home을 쓰세요. 집 안 모든 기기의 광고와 추적이 차단됩니다.'
'other.android' = 'TV가 실제로 Android TV / Google TV, YaOS, Salute TV, Fire OS로 동작한다면 그 종류를 선택하세요 - ATools의 모든 기능이 작동합니다.'
'help.phone.1' = '설정 > 휴대전화 정보: 개발자가 되었다는 메시지가 나올 때까지 "빌드 번호"를 7번 탭하세요(Xiaomi: "MIUI 버전" / "OS 버전", Samsung: 휴대전화 정보 > 소프트웨어 정보 > 빌드번호).'
'help.phone.2' = '설정 > 시스템 > 개발자 옵션(Xiaomi: 추가 설정 > 개발자 옵션): "USB 디버깅"을 켜세요. Xiaomi는 앱 설치에 "USB 디버깅(보안 설정)"과 "USB로 설치"도 필요합니다(Mi 계정과 SIM 카드 필요).'
'help.phone.3' = '휴대폰을 USB 케이블로 연결하고(물으면 "파일 전송" 선택) 옵션 [4] USB를 사용하세요. 또는 "무선 디버깅"(Android 11+)을 옵션 [3]으로 - 휴대폰과 PC는 같은 Wi-Fi에.'
'help.phone.4' = '휴대폰에서 "USB 디버깅을 허용하시겠습니까?"를 수락하고 "이 컴퓨터에서 항상 허용"에 체크하세요.'
'help.phone.5' = 'Windows가 휴대폰을 인식하지 못하면: 다른 케이블 / USB 포트를 써보세요. Samsung은 Samsung USB 드라이버, 다른 브랜드는 Google USB 드라이버가 필요할 수 있습니다.'
'help.yaos.1' = '설정 > 기기 > 정보(이름은 다를 수 있음): 빌드 번호에서 OK를 7번 눌러 개발자 옵션을 연 뒤 "USB 디버깅" / "ADB"를 켜세요.'
'help.yaos.2' = '2025년 이후 펌웨어에는 스위치가 없는 경우가 많습니다. 많은 YaOS TV(Hartens, DEXP, Hyundai, Leff, Novex, Starwind...)는 엔지니어링 메뉴가 있는 CVTE 보드를 씁니다: Menu 버튼이 있는 IR 리모컨으로 Menu를 약 1초 누르고 놓은 뒤 왼쪽 위 왼쪽 위, 그다음 뒤로를 누르세요(다른 코드: Menu 1 1 4 7 또는 입력 2 5 8 0). 그다음 DEBUG > ADB ENABLE > On.'
'help.yaos.3' = '위험: 엔지니어링 메뉴의 다른 항목은 건드리지 마세요 - Panel Type, LVDS, Shipping / Board Init, Aging mode는 화면을 영구적으로 망가뜨릴 수 있습니다.'
'help.yaos.4' = 'ADB를 켠 뒤 TV 전원을 약 10초 뽑으세요. 구독 / 할부로 산 TV는 완납 전까지 앱 설치를 막습니다.'
'help.yaos.5' = '네트워크 설정이나 공유기에서 TV IP를 찾아 [1] 또는 [2]로 연결하세요. 참고: YaOS는 꺼진 앱을 늦게 저장하므로 전원을 뽑지 말고 ATools의 다시 시작(대기함)을 쓰세요.'
'help.salute.1' = 'StarOS 1.71+: 설정 > 정보에서 기기 ID를 복사해 같은 Sber ID로 developers.sber.ru/studio에 로그인하고, "내 기기"에 기기를 추가해 ADB를 켠 뒤 TV를 다시 시작하세요.'
'help.salute.2' = 'Android 13의 SberBox / StarOS: 빌드 번호를 7번 탭한 뒤 Wi-Fi 디버깅을 켜세요. 5555 포트는 다시 시작할 때마다 닫히므로 매번 다시 켜세요.'
'help.salute.3' = 'Salute TV 홈 화면은 절대 끄면 안 됩니다(끝없는 복구 루프). ATools는 런처의 홈 버튼 서비스로만 대체합니다.'
'help.fire.1' = '설정 > 내 Fire TV > 정보: 개발자가 되었다는 메시지가 나올 때까지 기기 이름에서 OK를 7번 누르세요.'
'help.fire.2' = '설정 > 내 Fire TV > 개발자 옵션: "ADB 디버깅"을 켜세요.'
'help.fire.3' = 'IP 주소: 설정 > 내 Fire TV > 정보 > 네트워크. Fire OS는 Amazon 홈 화면을 끌 수 없으므로 ATools는 런처의 홈 버튼 서비스를 사용합니다.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: 설정 > 비밀번호 및 보안 > 인증 및 취소: "msa"를 취소하세요. 설정 > 비밀번호 및 보안 > 개인정보 > 광고 서비스: 맞춤 광고 끄기. 파일 관리자, 보안, 음악, 동영상, 테마, 다운로드, 정리 앱의 설정에서 "추천 받기"를 끄세요.'
'privp.samsung' = 'Samsung: 설정 > 개인정보 보호 > 맞춤 서비스: 끔. 설정 > 개인정보 보호 > 기타 개인정보 설정 > 광고: 광고 ID 삭제. 홈 화면 길게 누르기 > 오른쪽으로 밀기: Samsung Free 끄기. Galaxy Store와 Samsung 앱의 마케팅 알림을 끄세요.'
'privp.oppo' = 'OPPO / Realme / OnePlus: 파일 관리자, 음악, 동영상, 테마 스토어, App Market, 브라우저 설정에서 "추천 받기" / "콘텐츠 추천"을 끄세요. 설정 > 개인정보 > 광고: 끔.'
'privp.vivo' = 'Vivo: i Manager, V-Appstore, 브라우저 설정에서 추천을 끄세요. 설정 > 보안 및 개인정보 > 광고: 끔.'
'privp.transsion' = 'Tecno / Infinix / itel: Phone Master, Palm Store, Phoenix의 알림과 추천을 끄세요. Transsion 시스템 원격 측정은 *.shalltry.com과 *.transsion-os.com으로 갑니다 - RethinkDNS(사용자 지정 차단 목록)로 이 도메인을 차단하세요.'
'privp.general' = '모든 휴대폰: 설정 > Google > 광고: 광고 ID 삭제. 광고 차단 비공개 DNS를 켜세요(조정 > 1) - 제거할 수 없는 시스템 앱의 광고 대부분이 사라집니다. 남겨야 하지만 광고를 띄우는 앱은 RethinkDNS 방화벽으로 인터넷을 차단하세요(유용한 앱 설치).'
'uad.loading' = '커뮤니티 정리 목록 업데이트 중(Universal Android Debloater, 약 3MB)...'
'uad.failed' = '커뮤니티 목록을 가져올 수 없습니다 - ATools 자체 목록으로 계속합니다.'
'uad.count' = '커뮤니티 목록: 알려진 패키지 {0}개.'
'scan.uadcat' = '커뮤니티 목록'
'scan.uadsum' = '커뮤니티 목록: 설치된 앱 {0}개가 추가로 "제거 권장", {1}개가 "고급"으로 표시되어 있습니다.'
'scan.uadreview' = '커뮤니티 목록의 "권장" 앱 {0}개를 지금 검토할까요?'
'scan.uadadv' = '"고급" {0}개도 검토할까요(대개 안전하지만 사용하는 기능이 사라질 수 있음)?'
'lbl.repl' = '대체 앱(유용한 앱 설치에 있음):'
'list.factory' = '서비스 / 공장 메뉴 - 절대 열지 마세요(공장 설정을 바꾸거나 입력을 망가뜨릴 수 있음).'
'home.notallowed' = '이 시스템에서는 기본 홈 화면을 끄면 안 됩니다(복구 / 부팅 루프 위험). 새 런처가 접근성 서비스로 홈 버튼을 가져갑니다.'
'home.wifiowner' = '저장된 Wi-Fi 네트워크의 소유자는 {0}입니다 - 끄면 삭제됩니다. 취소했습니다.'
'reboot.sync' = '다시 시작하기 전에 Android가 변경을 저장하도록 15초 기다리는 중...'
'dns.tvnote' = '일부 TV(특히 YaOS / Salute TV와 일부 스트리밍 앱)에서는 비공개 DNS 때문에 서비스가 고장납니다 - 문제가 생기면 끔을 선택하세요.'
'cat.adblock' = '광고 차단'
'cat.replace' = '광고 없는 시스템 앱 대체'
'restore.thisdev' = '이 기기'
'restore.showall' = '모든 기기의 백업 보기'
'restore.nonefordev' = '이 기기의 백업이 아직 없습니다 - 모든 기기의 백업을 표시합니다(이 기기에 있는 앱만 다시 켜짐).'
'main.mic' = '마이크: 들을 수 있는 앱 확인, 켜기 / 끄기'
'mic.title' = '마이크'
'mic.explain' = '아래 앱은 모두 Android에 마이크 사용 권한을 요청했습니다. ON = 실행 중에 녹음 가능, OFF는 녹음할 수 없는 이유를 보여줍니다. 변경 사항은 기록되며 되돌릴 수 있습니다(메인 메뉴 9).'
'mic.tvnote' = '대부분의 TV는 리모컨에 마이크가 있습니다: 음성 버튼이 소리를 음성 비서 앱(아래 표시)으로 보냅니다. 그 앱을 차단하면 음성 검색이 꺼집니다.'
'mic.reading' = '마이크 접근 확인 중...'
'mic.sys.on' = '시스템 마이크 스위치: ON'
'mic.sys.off' = '시스템 마이크 스위치: OFF - 어떤 앱도 녹음할 수 없음'
'mic.sys.turnoff' = '시스템 마이크 스위치 끄기(모든 앱을 한 번에 차단)'
'mic.sys.turnon' = '시스템 마이크 스위치 켜기'
'mic.summary' = '마이크 사용 가능 앱 {0}개, 불가 {1}개.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF(앱 사용 중지)'
'mic.off.revoked' = 'OFF(권한 제거됨)'
'mic.off.blocked' = 'OFF(차단됨)'
'mic.main' = '음성 비서'
'mic.lastused' = '마지막 사용 {0} 전'
'mic.inuse' = '지금 마이크 사용 중'
'mic.none' = '마이크를 요청하는 설치된 앱이 없습니다.'
'mic.prompt' = '세부 정보를 볼 앱 번호 또는 문자'
'mic.allon' = '차단된 모든 앱에 마이크 다시 허용(사용 중지된 음성 비서도 다시 켬)'
'mic.alloff' = '필수 앱(통화, 블루투스)을 제외한 모든 앱의 마이크 차단'
'mic.allow' = '마이크 허용'
'mic.block' = '마이크 차단(앱은 계속 작동하지만 녹음은 못 함)'
'mic.allowed' = '마이크 허용됨: {0}'
'mic.blocked' = '마이크 차단됨: {0}'
'mic.failed' = '기기가 {0}에 대한 변경을 받아들이지 않았습니다.'
'mic.essential' = '통화 / 블루투스 헤드셋에 필요 - 그대로 둡니다.'
'mic.perm' = '권한: {0}'
'mic.op' = '차단 스위치(app-ops): {0}'
'mic.granted' = '허용됨'
'mic.notgranted' = '허용 안 됨'
'mic.sys.failed' = '기기가 변경을 받아들이지 않았습니다(이 모델에는 시스템 마이크 스위치가 없을 수 있음).'
'mic.done' = '완료: 앱 {0}개 변경.'
'inst.tvbro.tip' = 'TV Bro: 광고 차단이 기본으로 켜져 있습니다(설정 > 광고 차단: 필터 목록, 켜기 / 끄기). GitHub 페이지에서 스스로 업데이트하므로 Play 스토어가 필요 없습니다.'
'main.wake' = 'TV가 왜 저절로 켜졌을까?(켜짐 원인 확인)'
'main.remote' = '리모컨 및 PC 키보드로 입력'
'main.net' = '인터넷 사용: 데이터를 주고받는 앱'
'main.bg' = '백그라운드 활동: 사용하지 않을 때 앱 실행 막기'
'main.perms' = '권한: 카메라, 위치, 연락처, 파일, 다른 앱 위에 표시...'
'wake.title' = '켜짐 원인 확인: TV가 왜 켜졌을까?'
'wake.reading' = 'TV의 전원, HDMI-CEC, 이벤트 기록을 읽는 중...'
'wake.uptime' = '마지막 시작 후 {0} 동안 실행 중. 시작 이유: {1}'
'wake.recentboot' = 'TV가 {0} 전에 다시 시작되었습니다 - 재시작(예: 야간 업데이트)은 저절로 켜진 것처럼 보일 수 있습니다.'
'wake.power' = 'Android 전원 서비스:'
'wake.reason.hdmi' = '마지막 켜짐은 HDMI-CEC에서 왔습니다: 연결된 기기가 TV를 켜라고 요청했습니다.'
'wake.reason.button' = '마지막 켜짐은 버튼(리모컨 또는 TV)에서 왔습니다.'
'wake.reason.app' = '마지막 켜짐은 앱이나 시스템 서비스(전송, Google Home, 타이머...)가 요청했습니다.'
'wake.cec' = '연결된 기기에서 받은 HDMI-CEC "켜기" 명령:'
'wake.cec.none' = 'TV의 최근 기록에 HDMI-CEC "켜기" 명령이 없습니다.'
'wake.cec.from' = '켜기 명령 {0}개, 보낸 기기: {1}'
'wake.dev.play' = '재생 기기(PC, 게임기, 스트리밍 박스)'
'wake.dev.rec' = '녹화기'
'wake.dev.tuner' = '셋톱박스 / 튜너'
'wake.dev.audio' = '사운드바 / AV 리시버'
'wake.dev.other' = '다른 HDMI 기기'
'wake.screen' = '최근 화면 켜짐 / 꺼짐 기록:'
'wake.screen.none' = '이벤트 기록에 화면 켜짐 / 꺼짐 기록이 없습니다(최근 몇 시간만 보관).'
'wake.alarms' = 'TV 프로세서를 가장 자주 깨우는 앱(시작 이후):'
'wake.tips' = '다른 흔한 원인: 집에 있는 휴대폰에서 전송하거나 "TV에서 보기"(내장 Chromecast는 TV를 켤 수 있음), Google Home 루틴, TV 자체 켜짐 타이머, 네트워크 대기(전원 설정의 "Wi-Fi / LAN으로 켜기"), 밤에 설치되는 업데이트.'
'wake.opt.cec' = 'HDMI-CEC 설정(기기가 TV를 켜지 못하게)'
'wake.opt.bg' = '앱의 백그라운드 활동 제한'
'remote.title' = '리모컨'
'remote.help' = '화살표 = 이동, Enter = 확인, Esc / Backspace = 뒤로, Home 또는 H = 홈, + / - = 볼륨, M = 음소거, Space 또는 P = 재생 / 일시정지, I = 정보, S = 설정, T = 글자 입력, Delete = 한 글자 지우기, Q = 종료.'
'remote.typeprompt' = 'TV에 입력할 글자(Enter = 보내기, 비우면 취소)'
'remote.ascii' = 'TV의 글자 입력은 영문자, 숫자, 기호만 받습니다 - 나머지 문자는 건너뛰었습니다.'
'remote.sent' = '{0}자를 입력했습니다.'
'net.title' = '앱별 인터넷 사용량'
'net.reading' = '네트워크 통계를 읽는 중...'
'net.none' = '이 기기는 앱별 네트워크 통계를 제공하지 않습니다.'
'net.since' = '{0}부터의 데이터. 앱별 다운로드(v) / 업로드(^), 모든 네트워크:'
'net.explain' = '스트리밍 앱은 다운로드가 많은 것이 정상입니다. 전혀 쓰지 않는 앱이나 표시된(노란색) 앱의 업로드는 대개 원격 측정이나 광고입니다.'
'net.total' = '합계: 받음 {0}, 보냄 {1}.'
'net.prompt' = '작업할 앱 번호 또는 문자'
'net.uid' = '시스템 사용자 {0}'
'bg.title' = '백그라운드 활동'
'bg.explain' = '제한된 앱은 백그라운드에서 서비스나 작업을 실행하거나 스스로 시작할 수 없습니다. 열면 평소처럼 작동합니다. 사용 중지할 수 없는 기본 앱에 유용합니다. 기록되며 메인 메뉴 9로 되돌릴 수 있습니다.'
'bg.reading' = '백그라운드 설정을 읽는 중...'
'bg.restricted' = '제한됨'
'bg.normal' = '보통'
'bg.none' = '추천 앱이 없습니다 - S로 아무 앱이나 찾으세요.'
'bg.restrictall' = '추천 앱 모두 제한'
'bg.unrestrictall' = '백그라운드 제한 모두 해제'
'bg.search' = '설치된 앱 찾기'
'bg.searchprompt' = '패키지 이름의 일부'
'bg.nomatch' = '일치하는 설치된 앱이 없습니다.'
'bg.done.on' = '백그라운드 제한됨: {0}'
'bg.done.off' = '백그라운드 허용됨: {0}'
'bg.failed' = '기기가 {0}에 대한 변경을 받아들이지 않았습니다.'
'bg.skip' = '{0}: 건너뜀(홈 화면, 키보드, 음성 비서, ATools로 설치 또는 필수).'
'bg.count' = '앱 {0}개 변경.'
'perm.title' = '권한'
'perm.explain' = '민감한 기능을 쓸 수 있는 앱입니다. 그룹을 고르면 앱이 표시됩니다. 차단하면 권한을 회수하고 app-ops에서도 막아 앱이 쉽게 되찾지 못합니다. 기록되며 메인 메뉴 9로 되돌릴 수 있습니다.'
'perm.reading' = '권한을 읽는 중...'
'perm.g.camera' = '카메라'
'perm.g.location' = '위치'
'perm.g.contacts' = '연락처'
'perm.g.files' = '사진, 동영상, 파일'
'perm.g.overlay' = '다른 앱 위에 표시'
'perm.g.install' = '다른 앱 설치'
'perm.g.sms' = 'SMS 메시지'
'perm.g.calls' = '통화 기록'
'perm.g.phone' = '휴대폰 식별 정보(IMEI, 번호)'
'perm.g.mic' = '마이크(마이크 화면 열기)'
'perm.count' = '접근 가능 {0}개, 불가 {1}개'
'perm.access' = '접근 가능'
'perm.blocked' = '접근 불가'
'perm.none' = '이것을 요청하는 설치된 앱이 없습니다.'
'perm.allow' = '허용'
'perm.block' = '차단'
'perm.allowed' = '허용됨: {0}'
'perm.blockdone' = '차단됨: {0}'
'perm.blockall' = '필수 앱을 제외한 목록의 모든 앱 차단'
'mic.rec' = '음성 인식: 말을 글자로 바꾸는 앱'
'mic.rec.title' = '음성 인식'
'mic.rec.explain' = 'SmartTube 같은 앱은 목소리를 이 앱에 보내 글자로 바꿉니다. Google 인식기는 Google TV Home이 필요할 수 있고, FUTO Voice Input 같은 오프라인 인식기는 없어도 작동합니다. 기록되며 메인 메뉴 9로 되돌릴 수 있습니다.'
'mic.rec.current' = '현재 음성 인식기: {0}'
'mic.rec.none' = '이 기기에서 음성 인식기를 찾지 못했습니다.'
'mic.rec.done' = '음성 인식기를 {0}(으)로 설정했습니다.'
'inst.futo.tip' = 'FUTO Voice Input: 기기에서 한 번 열어 설정을 마치고 음성 모델을 다운로드하세요. 그다음 마이크 > V(음성 인식)에서 선택하세요. 음성 입력에 쓸 앱을 Android가 물으면 FUTO Voice Input을 고르세요. 아무것도 듣지 못하면 TV가 리모컨 마이크를 이 앱에 넘기지 않는 것이니 같은 곳에서 Google로 되돌리세요.'
'main.open' = 'TV에서 앱 열기'
'open.title' = '앱 열기'
'open.prompt' = '열 앱 번호 또는 목록을 거를 글자(Enter = 뒤로)'
'open.filter' = '필터: "{0}"(앱 {1}개)'
'open.none' = '일치하는 앱이 없습니다.'
'con.exit' = '메인 메뉴로 돌아가기: exit 입력, 빈 줄에서 Esc 또는 Ctrl+C. 위 / 아래 화살표 = 이전 명령.'
}


$Script:Strings['pl'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[T/n]'
'yn.no' = '[t/N]'
'yn.invalid' = 'Odpowiedz t (tak) lub n (nie).'
'key.invalid' = 'Wybierz jedno z:'
'pause' = 'Naciśnij Enter, aby kontynuować'
'choice' = 'Twój wybór'
'back' = 'Wstecz'
'cancelled' = 'Anulowano.'
'invalid.number' = 'Nieprawidłowy numer.'
'continue.anyway' = 'Kontynuować mimo to?'
'installed' = 'zainstalowana'
'downloading' = 'Pobieranie...'
'download.failed' = 'Pobieranie nie powiodło się:'
'report.saved' = 'Zapisano w: {0}'
'log.fail' = 'Nie można zapisać dziennika zmian.'
'tv.refused' = 'Telewizor odmówił:'
'bye' = 'Rozłączono. Dla bezpieczeństwa możesz ponownie wyłączyć „Debugowanie USB” na telewizorze (Ustawienia > System > Opcje programisty).'
'start.reconnect' = 'Ponowne łączenie z ostatnim telewizorem ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB to oficjalne narzędzie Google do komunikacji z urządzeniami Android. To przenośny folder (ok. 7 MB) rozpakowany obok tego programu - nic nie jest instalowane w Windows. Pobierając go, akceptujesz licencję Google Platform-Tools.'
'adb.download' = 'Pobrać teraz?'
'adb.needed' = 'Ta czynność wymaga ADB.'
'adb.notfound' = 'Nie znaleziono adb.exe po rozpakowaniu.'
'adb.ready' = 'ADB jest gotowe.'
'adb.sigok' = 'Podpis adb.exe jest prawidłowy ({0}).'
'adb.signo' = 'Nie można sprawdzić podpisu adb.exe ({0}).'
'find.nolan' = 'Nie znaleziono karty sieci domowej (tylko VPN / wirtualne). Wpisz adres IP telewizora.'
'find.scanning' = 'Szukanie urządzeń Android w {0} ...'
'find.none' = 'Nie znaleziono telewizora. Sprawdź, czy „Debugowanie USB” jest włączone i telewizor jest w tej samej sieci, lub wpisz jego adres IP.'
'find.found' = 'Znaleziono:'
'find.pick' = 'Numer do połączenia (Enter = 1)'
'conn.title' = 'Połącz z telewizorem'
'conn.last' = 'Połącz z ostatnim telewizorem ({0})'
'conn.search' = 'Automatycznie przeszukaj moją sieć'
'conn.typeip' = 'Wpisz adres IP telewizora'
'conn.pair' = 'Sparuj kodem („Debugowanie bezprzewodowe”, nowsze oprogramowanie)'
'conn.usb' = 'Urządzenie podłączone kablem USB'
'conn.help' = 'Jak włączyć debugowanie na telewizorze?'
'conn.ipprompt' = 'Adres IP (np. 192.168.1.23 lub 192.168.1.23:5555)'
'conn.connecting' = 'Łączenie z {0} ...'
'conn.unreachable' = 'Nie można połączyć się z telewizorem pod tym adresem.'
'conn.unreachable.hint' = 'Sprawdź IP, czy telewizor jest włączony i debugowanie aktywne. „Debugowanie bezprzewodowe” używa innego portu - użyj wyszukiwania lub parowania.'
'conn.lookattv' = 'Spójrz na telewizor: powinno pojawić się okno „Zezwolić na debugowanie USB?”.'
'conn.allow' = 'Zaznacz „Zawsze zezwalaj z tego komputera” i wybierz Zezwól. Czekam do 2 minut...'
'conn.notauth' = 'Telewizor nie autoryzował tego komputera.'
'conn.notauth.hint' = 'Jeśli okno się nie pojawiło, wyłącz i włącz debugowanie na telewizorze i spróbuj ponownie.'
'conn.ok' = 'Połączono z {0}.'
'conn.lost' = 'Utracono połączenie z telewizorem - ponowne łączenie...'
'usb.none' = 'Nie znaleziono urządzenia USB.'
'pair.explain' = 'Na telewizorze: Opcje programisty > Debugowanie bezprzewodowe > „Sparuj urządzenie za pomocą kodu parowania”. Pokaże IP:port i 6-cyfrowy kod.'
'pair.hostport' = 'IP:port z okna parowania'
'pair.code' = '6-cyfrowy kod'
'pair.ok' = 'Sparowano.'
'pair.next' = 'Teraz użyj IP:port z głównego ekranu Debugowania bezprzewodowego (inny port).'
'pair.connectport' = 'IP:port z głównego ekranu Debugowania bezprzewodowego'
'pair.fail' = 'Parowanie nie powiodło się. Kody szybko wygasają - otwórz okno parowania ponownie i spróbuj jeszcze raz.'
'help.title' = 'Włączanie debugowania (jednorazowo)'
'help.1' = '1. Ustawienia > System > Informacje (lub Ustawienia urządzenia > Informacje). Naciśnij OK 7 razy na „Kompilacja” / „Kompilacja Android TV OS”, aż pojawi się komunikat, że jesteś programistą.'
'help.2' = '2. Ustawienia > System > Opcje programisty: włącz „Debugowanie USB”. Na wielu telewizorach umożliwia to też połączenia sieciowe na porcie 5555.'
'help.3' = '3. Jeśli zamiast tego jest „Debugowanie bezprzewodowe”, włącz je i użyj opcji parowania.'
'help.4' = '4. IP telewizora: Ustawienia > Sieć i internet > Twoja sieć. Jeśli nie możesz otworzyć Ustawień, sprawdź listę urządzeń w routerze.'
'help.5' = '5. Komputer i telewizor muszą być w tej samej sieci domowej. Aplikacje VPN na komputerze mogą blokować połączenia lokalne - zezwól na dostęp do LAN lub je wstrzymaj.'
'help.6' = '6. Przy pierwszym połączeniu telewizor pokaże „Zezwolić na debugowanie USB?”: zaznacz „Zawsze zezwalaj” i wybierz Zezwól.'
'help.7' = 'Po zakończeniu możesz ponownie wyłączyć debugowanie - tak jest najbezpieczniej.'
'main.connected' = 'Połączono: {0}  ({1})  Android {2}'
'main.notconnected' = 'Brak połączonego telewizora - wybierz [1] lub dowolną czynność, a program o to zapyta.'
'main.connect' = 'Połącz z telewizorem / zmień telewizor'
'main.scan' = 'Skanuj w poszukiwaniu adware, malware i bloatware'
'main.list' = 'Zainstalowane aplikacje - pełna lista z opisami (zarządzanie aplikacjami)'
'main.install' = 'Zainstaluj przydatne aplikacje (pobierane przez ten komputer, bez Sklepu Play)'
'main.apk' = 'Zainstaluj plik APK / APKS / XAPK z tego komputera'
'main.home' = 'Ekran główny: zamień launcher / wyłącz domyślny'
'main.tweaks' = 'Ulepszenia: DNS blokujący reklamy, włączanie przez HDMI-CEC, animacje, pamięć podręczna'
'main.backup' = 'Kopia zapasowa stanu aplikacji i ustawień'
'main.undo' = 'Cofnij zmiany wprowadzone przez ten program'
'main.restore' = 'Przywróć stan aplikacji z kopii zapasowej'
'main.console' = 'Konsola poleceń ADB (zaawansowane)'
'main.emergency' = 'AWARIA: brak ekranu głównego / brak dostępu do Ustawień'
'main.reboot' = 'Uruchom ponownie telewizor'
'main.lang' = 'Język'
'main.quit' = 'Zakończ'
'reboot.confirm' = 'Uruchomić ponownie telewizor teraz?'
'reboot.done' = 'Telewizor uruchamia się ponownie. Odczekaj około minuty przed następną czynnością.'
'state.enabled' = 'włączona'
'state.disabled' = 'wyłączona'
'state.removed' = 'usunięta dla użytkownika'
'state.absent' = 'nie zainstalowana'
'src.preinstalled' = 'preinstalowana'
'lbl.package' = 'Pakiet'
'lbl.type' = 'Typ'
'lbl.risk' = 'Ryzyko'
'lbl.state' = 'Stan'
'lbl.source' = 'Źródło'
'lbl.version' = 'Wersja'
'lbl.whatitis' = 'Co to jest:'
'lbl.youlose' = 'Tracisz:'
'act.disable' = 'Wyłącz'
'act.enable' = 'Włącz'
'act.remove' = 'Usuń dla użytkownika (odwracalne)'
'act.uninstall' = 'Odinstaluj całkowicie'
'act.restore' = 'Zainstaluj ponownie (kopia fabryczna)'
'act.skip' = 'Pomiń'
'act.stop' = 'Stop'
'act.open' = 'Otwórz na telewizorze'
'act.forcestop' = 'Wymuś zatrzymanie'
'act.settings' = 'Otwórz jej stronę ustawień na telewizorze'
'act.cleardata' = 'Wyczyść wszystkie jej dane (nieodwracalne)'
'app.disabled' = 'Wyłączono (cofnięcie: menu główne 9).'
'app.enabled' = 'Włączono.'
'app.removed' = 'Usunięto dla tego użytkownika (cofnięcie: menu główne 9).'
'app.restored' = 'Zainstalowano ponownie.'
'app.uninstalled' = 'Odinstalowano.'
'app.tryremove' = 'Spróbować zamiast tego „usuń dla użytkownika” (też odwracalne)?'
'app.backupapk' = 'Najpierw zachować kopię jej APK (aby cofnięcie mogło ją ponownie zainstalować)?'
'app.nolaunch' = 'Ta aplikacja nie ma ekranu, który można otworzyć na telewizorze.'
'app.opened' = 'Otwarto na telewizorze.'
'app.stopped' = 'Zatrzymano.'
'app.settingsopen' = 'Jej strona ustawień jest otwarta na telewizorze.'
'app.clearwarn' = 'To trwale usuwa dane, logowania i ustawienia aplikacji. Nie można tego cofnąć.'
'app.cleared' = 'Dane wyczyszczone.'
'home.iscurrent' = 'Ta aplikacja to AKTUALNY EKRAN GŁÓWNY. Wyłączenie jej bez innego ekranu głównego zostawi telewizor bez ekranu głównego (napraw opcją AWARIA).'
'backup.title' = 'Kopia zapasowa'
'backup.explain' = 'Zapisuje pełną listę aplikacji (włączone / wyłączone) i wszystkie ustawienia Androida w backups\<urządzenie>\<data i godzina> na tym komputerze. Menu główne 0 może przywrócić każdą aplikację do zapisanego tu stanu.'
'backup.saved' = 'zapisano {0}'
'backup.askapk' = 'Skopiować też pliki APK aplikacji zainstalowanych przez Ciebie? (może potrwać)'
'backup.apkok' = 'Zapisano {0} z {1} plików APK'
'backup.apkfail' = 'Nie można skopiować APK aplikacji {0}.'
'backup.done' = 'Kopia zapasowa zapisana w: {0}'
'scan.title' = 'Skanuj w poszukiwaniu adware, malware i bloatware'
'scan.reading' = 'Odczyt listy aplikacji...'
'scan.noread' = 'Nie można odczytać listy aplikacji.'
'scan.checksec' = 'Sprawdzanie bezpieczeństwa...'
'scan.summary' = 'Aplikacje: {0}.  Znane adware / bloatware: {1}.  Uwagi dotyczące bezpieczeństwa: {2}.  Podejrzane nazwy: {3}.'
'scan.sechead' = 'Sprawdzenia bezpieczeństwa:'
'scan.secfinding' = 'Uwaga dotycząca bezpieczeństwa'
'scan.unrecognised' = 'Nieznana'
'scan.unrec.info' = 'Brak na listach programu. Nazwa sugeruje reklamy, śledzenie lub rekomendacje - wyłącz tylko, jeśli masz pewność.'
'scan.unrec.lose' = 'Nieznane - może nic, może funkcja producenta.'
'scan.nothing' = 'Nie ma już nic aktywnego do obsłużenia.'
'scan.review' = 'Przejrzeć teraz {0} aktywnych pozycji po kolei?'
'scan.keys' = 'D = wyłącz (zalecane; zostaje na urządzeniu, ale nigdy nie działa), R = usuń dla użytkownika (odwracalne), U = odinstaluj całkowicie (aplikacje zainstalowane przez Ciebie), Enter = pomiń, Q = stop.'
'scan.notfactory' = 'Zainstalowana osobno - nie jest częścią oprogramowania fabrycznego.'
'scan.done' = 'Przegląd zakończony.'
'scan.updatenote' = 'Duże aktualizacje oprogramowania czasem ponownie włączają wyłączone aplikacje - przeskanuj ponownie po aktualizacji.'
'sec.fakesys' = '{0}: nazwana jak komponent systemu Android / Google, ale zainstalowana osobno - typowe przebranie malware.'
'sec.access' = '{0} ma dostęp do ułatwień dostępu: może czytać cały ekran i naciskać przyciski. W porządku dla wybranych przez Ciebie launcherów / aplikacji do mapowania przycisków.'
'sec.notif' = '{0} może czytać wszystkie powiadomienia.'
'sec.admin' = '{0} jest administratorem urządzenia (może je zablokować i utrudniać odinstalowanie).'
'sec.overlay' = '{0} może wyświetlać się nad innymi aplikacjami (częsty sposób na wyskakujące reklamy).'
'sec.installer' = '{0} może instalować inne aplikacje.'
'sec.sideload' = '{0} została zainstalowana spoza sklepu z aplikacjami.'
'sec.vo1d' = 'W partycji systemowej znaleziono pliki malware dla TV boxów Android.Vo1d. Wyłączanie aplikacji go nie usunie - wgraj oficjalne oprogramowanie producenta.'
'sec.root' = 'Urządzenie ma roota (istnieje „su”). W porządku tylko, jeśli zrobiłeś to sam.'
'list.title' = 'Zainstalowane aplikacje'
'list.reading' = 'Odczyt wszystkich zainstalowanych aplikacji (kilka sekund)...'
'list.legend' = 'ON / OFF / DEL = stan.  SYS = aplikacja fabryczna, SYS+ = zaktualizowana fabryczna, USER = zainstalowana później.  Żółty = adware/bloat, czerwony = podejrzana.'
'list.status' = 'Wyświetlono {0} z {1} aplikacji ({2}). Znane opisy: {3}.'
'list.textfilter' = 'Filtr tekstu: „{0}”'
'list.f.USER' = 'zainstalowane przez Ciebie + oznaczone'
'list.f.ALL' = 'wszystkie aplikacje'
'list.f.SYS' = 'aplikacje fabryczne'
'list.f.OFF' = 'wyłączone / usunięte'
'list.find' = 'Szukaj tekstu'
'list.export' = 'Eksportuj do CSV'
'list.refresh' = 'Odśwież'
'list.prompt' = 'Numer aplikacji (szczegóły/czynności) lub litera'
'list.findprompt' = 'Szukany tekst (Enter = wyczyść)'
'list.nodesc' = 'Brak znanego opisu tego pakietu.'
'list.essential' = 'To niezbędny komponent systemu. Zmiana może uszkodzić urządzenie.'
'cat.launchers' = 'Ekrany główne (launchery)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Przeglądarki'
'cat.media' = 'Wideo i multimedia'
'cat.tools' = 'Narzędzia'
'inst.title' = 'Zainstaluj przydatne aplikacje'
'inst.explain' = 'Ten komputer pobiera każdą aplikację z oficjalnego źródła (GitHub twórcy, F-Droid lub oficjalna strona) i instaluje ją bezpośrednio na urządzeniu. Bez Sklepu Play i konta Google. Takie aplikacje nie aktualizują się przez Sklep Play - uruchom tę opcję ponownie, aby je zaktualizować.'
'inst.prompt' = 'Numer(y) do instalacji (np. 2 lub 2,7,9), B = wstecz'
'inst.skiptok' = 'Pominięto „{0}”'
'inst.already' = 'Już zainstalowana ({0}).'
'inst.update' = 'Pobrać i zainstalować najnowszą wersję (aktualizacja)?'
'inst.abi' = 'Typ procesora: {0}'
'inst.fdroid' = 'F-Droid: wersja {0}'
'inst.fdroidnone' = 'F-Droid nie ma wersji dla tego procesora.'
'inst.ghrelease' = 'Wydanie GitHub {0}, plik {1}'
'inst.noapkasset' = 'Najnowsze wydanie GitHub ({0}) nie ma pliku APK.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Nie znaleziono pliku do pobrania:'
'inst.downloading' = 'Pobieranie {0}'
'inst.toosmall' = 'Pobrany plik jest za mały - to nie jest aplikacja.'
'inst.saved' = 'Zapisano {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Instalowanie na urządzeniu...'
'inst.failed' = 'Instalacja nie powiodła się:'
'inst.ok' = 'Zainstalowano: {0}'
'inst.okupdate' = 'Zainstalowano (zaktualizowano istniejącą aplikację).'
'inst.updatenote' = 'Aby zaktualizować później, uruchom tę opcję ponownie (ustawienia zostaną zachowane).'
'inst.opennow' = 'Otworzyć ją teraz na urządzeniu?'
'inst.tryplay' = 'Otworzyć zamiast tego stronę w Sklepie Play na urządzeniu?'
'inst.playopen' = 'Strona Sklepu Play jest otwarta na urządzeniu.'
'inst.e.sig' = 'Zainstalowana jest kopia z innego źródła (np. Sklep Play) z innym podpisem. Najpierw ją odinstaluj.'
'inst.e.abi' = 'Ten plik jest przeznaczony dla innego typu procesora.'
'inst.e.sdk' = 'Aplikacja wymaga nowszego Androida niż ma urządzenie.'
'inst.e.space' = 'Za mało wolnego miejsca. Spróbuj Ulepszenia > wyczyść pamięć podręczną lub odinstaluj aplikacje.'
'inst.e.downgrade' = 'Zainstalowana jest już nowsza wersja.'
'inst.e.parse' = 'Plik nie jest prawidłową aplikacją, jest uszkodzony lub to pakiet, który trzeba zainstalować jako .apks / .xapk.'
'apk.title' = 'Zainstaluj plik aplikacji z tego komputera'
'apk.warn' = 'Instaluj tylko pliki z oficjalnej strony lub GitHuba twórcy. APK z przypadkowych stron to główne źródło adware. Obsługiwane: .apk (jedna lub kilka części razem), pakiety .apks i .xapk.'
'apk.dialog' = 'Wybierz plik(i) aplikacji do instalacji'
'apk.typepath' = 'Nie wybrano pliku w oknie - możesz też wkleić lub przeciągnąć plik do tego okna.'
'apk.path' = 'Ścieżka pliku (kilka: "ścieżka1" "ścieżka2")'
'apk.notfound' = 'Nie znaleziono pliku: {0}'
'apk.apkm' = 'Pliki .apkm są szyfrowane przez APKMirror i nie instalują się bezpośrednio - pobierz wersję .apk lub .apks.'
'apk.confirm' = 'Zainstalować teraz?'
'apk.multi' = 'Kilka plików .apk: instaluję je razem jako jedną podzieloną aplikację.'
'apk.bundleparts' = 'Otwarto pakiet: instaluję {0} części pasujących do tego urządzenia.'
'apk.emptybundle' = 'W pakiecie nie ma plików aplikacji.'
'apk.bundlefail' = 'Nie można otworzyć pakietu:'
'apk.obb' = 'Skopiowano dodatkowe dane gry (OBB).'
'home.title' = 'Ekran główny (launcher)'
'home.explain' = 'Wybierz ekran główny bez reklam. Program pobiera go na ten komputer, instaluje, przypisuje mu przycisk Home i - jeśli domyślny ekran nie oddaje przycisku Home - może wyłączyć domyślny (oszczędza pamięć, z automatycznym sprawdzeniem bezpieczeństwa).'
'home.current' = 'Aktualny ekran główny: {0}'
'home.currentmark' = 'aktualny ekran główny'
'home.nohome' = 'awaryjny zastępnik - to nie jest prawdziwy ekran główny!'
'home.otherinstalled' = 'Inna aplikacja ekranu głównego zainstalowana na tym telewizorze.'
'home.stockdisabled' = 'Wyłączone domyślne ekrany główne: {0}'
'home.menu.disablestock' = 'Wyłącz teraz domyślny ekran główny (obecny launcher zostaje)'
'home.menu.restore' = 'Włącz ponownie domyślny ekran główny'
'home.needother' = 'Najpierw skonfiguruj inny launcher (wybierz go z listy).'
'home.installing' = 'Instalowanie {0}...'
'home.notinstalled' = 'Nie udało się zainstalować launchera.'
'home.openonce' = 'Otwieram go raz, aby dokończył konfigurację (zaakceptuj monity na telewizorze)...'
'home.setting' = 'Ustawianie jako domyślny ekran główny...'
'home.isdefault' = '{0} jest teraz domyślną aplikacją ekranu głównego.'
'home.rejected' = 'System nie przyjął innej domyślnej aplikacji ekranu głównego (normalne w Google TV).'
'home.testing' = 'Test: naciskam przycisk Home telewizora...'
'home.works' = 'Przycisk Home otwiera nowy ekran główny.'
'home.stillopens' = 'Przycisk Home nadal otwiera: {0}'
'home.offerstock' = 'Domyślny ekran główny jest nadal zainstalowany i działa w tle. Wyłączenie go zwalnia pamięć i blokuje ładowanie jego reklam / rekomendacji.'
'home.disablestock.q' = 'Wyłączyć też domyślny ekran główny?'
'home.options' = 'Domyślny ekran główny zatrzymuje przycisk Home. Wybierz rozwiązanie:'
'home.opt.disable' = 'Wyłącz domyślny ekran główny (najpewniejsze, zwalnia pamięć; automatyczne sprawdzenie)'
'home.opt.override' = 'Zostaw domyślny i pozwól nowemu launcherowi przechwytywać przycisk Home (usługa ułatwień dostępu)'
'home.opt.leave' = 'Zostaw bez zmian'
'home.override.on' = 'Usługa przycisku Home włączona.'
'home.override.projectivy' = 'W Projectivy: Ustawienia > Ogólne > „Override current launcher” musi być WŁĄCZONE.'
'home.override.tvlauncher' = 'W ustawieniach TV Launcher włącz „Home key override”.'
'home.override.manual' = 'Otwórz ustawienia launchera, włącz przechwytywanie przycisku Home, a potem naciśnij Home.'
'home.override.none' = '{0} nie ma usługi przycisku Home - użyj opcji 1.'
'home.notahome' = '{0} nie jest aplikacją ekranu głównego.'
'home.nostock' = 'Brak aktywnego domyślnego ekranu głównego.'
'home.disablestock.title' = 'Wyłącz domyślny ekran główny'
'home.stocklist' = 'Zostanie wyłączone: {0}'
'home.disablestock.warn' = 'Tracisz rekomendacje, reklamy i skróty producenta z domyślnego ekranu (w Google TV także wybór profilu i kartę „Dla Ciebie”). Aplikacje, Sklep Play, wejścia i wyszukiwanie głosowe działają dalej. Ustawienia trzeba będzie otwierać z nowego launchera.'
'home.settingsvisible' = 'Ustawienia telewizora są na liście aplikacji, nowy launcher może je otworzyć.'
'home.settingshidden' = 'Ustawień telewizora NIE MA na liście aplikacji. Użyj launchera z własnym przyciskiem Ustawień (Projectivy go ma) lub menu główne E > otwórz Ustawienia.'
'home.emergencynote' = 'Jeśli coś pójdzie nie tak: menu główne [E] AWARIA włącza ponownie domyślny ekran główny.'
'home.disablestock.confirm' = 'Wyłączyć teraz?'
'home.stockoff' = 'Domyślny ekran główny wyłączony ({0} aplikacji). Nowy launcher jest Twoim ekranem głównym.'
'home.safety' = 'Sprawdzenie nie powiodło się: nowy launcher nie przejął ekranu. Włączam ponownie domyślny ekran główny...'
'home.restoredstock' = 'Przywrócono domyślny ekran główny.'
'emerg.title' = 'AWARIA - brak ekranu głównego / brak Ustawień'
'emerg.explain' = 'Użyj, jeśli telewizor pokazuje czarny ekran lub „brak aplikacji ekranu głównego” albo nie możesz otworzyć Ustawień (np. po ręcznym wyłączeniu domyślnego launchera).'
'emerg.noconn' = 'Brak połączenia. Znajdź IP telewizora na liście urządzeń routera i użyj „Wpisz adres IP”. Jeśli używałeś „Debugowania bezprzewodowego”, użyj wyszukiwania w sieci (znajdzie losowy port). Bez połączenia: naciśnij przycisk Ustawienia / zębatkę na pilocie, panel przycisku Źródło lub powiedz Asystentowi „otwórz ustawienia”, a potem Ustawienia > Aplikacje > Wszystkie aplikacje > Pokaż aplikacje systemowe > Twoja aplikacja ekranu głównego > Włącz.'
'emerg.opt.home' = 'Włącz ponownie domyślne ekrany główne i napraw przycisk Home'
'emerg.opt.settings' = 'Otwórz teraz Ustawienia na ekranie'
'emerg.opt.undoall' = 'Cofnij zmiany wprowadzone przez ten program'
'emerg.enabled' = 'Włączono ponownie: {0}'
'emerg.result' = 'Włączono ponownie {0} domyślnych aplikacji. Ekran pokazuje teraz: {1}'
'emerg.settingsopen' = 'Ustawienia powinny być teraz otwarte na telewizorze.'
'tw.title' = 'Ulepszenia'
'tw.dns' = 'Blokuj reklamy na całym urządzeniu za pomocą Prywatnego DNS'
'tw.cec' = 'HDMI-CEC: nie pozwól innym urządzeniom włączać telewizora'
'tw.anim' = 'Szybkość animacji (szybsze menu)'
'tw.cache' = 'Wyczyść pamięć podręczną wszystkich aplikacji (zwalnia miejsce, bezpieczne)'
'tw.privacy' = 'Lista kontrolna prywatności'
'tw.anim.off' = 'wyłączone'
'tw.anim.normal' = 'normalna'
'tw.anim.done' = 'Zmieniono {0} z 3 ustawień animacji.'
'tw.cache.done' = 'Wyczyszczono pamięć podręczną aplikacji.'
'dns.old' = 'Prywatny DNS wymaga Androida 9 lub nowszego.'
'dns.current' = 'Obecnie: tryb={0}, serwer={1}'
'dns.explain' = 'Prywatny DNS sprawia, że całe urządzenie rozwiązuje adresy przez serwer filtrujący, który blokuje domeny reklam i śledzenia - w każdej aplikacji. Nie blokuje reklam wysyłanych z tych samych serwerów co wideo (YouTube). Jeśli coś przestanie działać, wybierz „wyłączony”.'
'dns.adguard' = 'blokuje reklamy i trackery'
'dns.mullvad' = 'blokuje reklamy i trackery'
'dns.custom' = 'Własna nazwa hosta DNS-over-TLS'
'dns.off' = 'Wyłączony (zwykły DNS)'
'dns.hostprompt' = 'Nazwa hosta (np. dns.example.com)'
'dns.badhost' = 'To nie jest prawidłowa nazwa hosta.'
'dns.ok' = 'Prywatny DNS ustawiony na {0}.'
'dns.fail' = 'Urządzenie nie przyjęło ustawienia.'
'dns.offok' = 'Prywatny DNS wyłączony.'
'cec.state' = 'CEC włączone: {0}  włączanie poleceniem HDMI: {1}  (ustawienia globalne: {2} / {3})'
'cec.explain' = 'Konsole, soundbary, odbiorniki i niektóre komputery wysyłają polecenia HDMI-CEC, które włączają telewizor. Producenci mogą mieć własne menu do tego (T-Link, Bravia Sync, Anynet+...) - sprawdź je też.'
'cec.nowake' = 'Zostaw CEC, ale nie pozwól urządzeniom włączać telewizora'
'cec.off' = 'Całkowicie wyłącz HDMI-CEC'
'cec.on' = 'Całkowicie włącz ponownie HDMI-CEC'
'cec.done' = 'Gotowe.'
'cec.fail' = 'Ten telewizor nie pozwala na tę zmianę z komputera - użyj jego menu.'
'priv.1' = '1. Ustawienia > Prywatność > Reklamy: usuń lub zresetuj identyfikator reklamowy i odmów reklam spersonalizowanych.'
'priv.2' = '2. Ustawienia > Prywatność > Użytkowanie i diagnostyka: wyłącz.'
'priv.3' = '3. Ustawienia > Prywatność > Lokalizacja: wyłącz, jeśli nie jest potrzebna.'
'priv.4' = '4. Menu prywatności producenta (często w Ustawienia > Prywatność, System lub „Umowa użytkownika”): wycofaj zgodę na „informacje o oglądaniu”, ACR / rozpoznawanie treści i programy „poprawy jakości”.'
'priv.5' = '5. Google TV: Ustawienia > Konta > Twoje konto > „Tryb tylko aplikacje” usuwa wszystkie rzędy rekomendacji.'
'priv.6' = '6. Ustawienia > Aplikacje > Bezpieczeństwo > Nieznane źródła: nie pozwalaj żadnej aplikacji instalować innych, chyba że to konieczne.'
'undo.title' = 'Cofanie zmian'
'undo.none' = 'Nie ma nic do cofnięcia dla tego urządzenia.'
'undo.all' = 'Cofnij wszystko'
'undo.one' = 'Po kolei'
'undo.pick' = 'Wybierz numery'
'undo.pickprompt' = 'Numery do cofnięcia (np. 1,3)'
'undo.ask' = 'Cofnąć {0} {1}?'
'undo.done' = 'Cofnięto: {0} {1}'
'undo.fail' = 'Nie można cofnąć: {0} {1}'
'undo.noapk' = 'Brak kopii APK aplikacji {0} - zainstaluj ją ponownie ze źródła (menu Zainstaluj aplikacje lub Sklep Play).'
'undo.restartnote' = 'Niektóre zmiany zaczną w pełni działać dopiero po ponownym uruchomieniu.'
'restore.title' = 'Przywróć stan aplikacji z kopii zapasowej'
'restore.none' = 'Nie znaleziono kopii zapasowych.'
'restore.pick' = 'Numer kopii (Enter = anuluj)'
'restore.nothing' = 'Wszystkie aplikacje włączone w chwili kopii są nadal włączone.'
'restore.count' = '{0} aplikacji było włączonych w chwili kopii, ale teraz nie są:'
'restore.confirm' = 'Włączyć je wszystkie ponownie?'
'con.title' = 'Konsola poleceń ADB'
'con.warn' = 'UWAGA: wpisane tu polecenia trafiają prosto do urządzenia, bez zabezpieczeń. Niektóre (uninstall, clear, settings put, rm, wipe...) mogą być nieodwracalne lub uszkodzić urządzenie i NIE są zapisywane do cofnięcia. Uruchamiaj tylko polecenia, które rozumiesz.'
'con.help' = 'Wpisz polecenie adb (np. „shell pm list packages”, „reboot”) lub bezpośrednio polecenie powłoki urządzenia (np. „pm list packages -d”, „dumpsys battery”). „adb” i urządzenie są dodawane automatycznie. Esc przerywa działające polecenie (np. logcat). Wpisz exit, aby wyjść.'
'con.accept' = 'Rozumiem - otworzyć konsolę?'
'con.nointeractive' = 'Interaktywna powłoka nie jest tu obsługiwana - wpisuj polecenia bezpośrednio.'
'con.nos' = 'Urządzenie jest wybierane automatycznie - pomiń „-s”.'
'con.danger' = 'To polecenie może zmienić lub usunąć dane na urządzeniu i może być nieodwracalne.'
'con.runanyway' = 'Uruchomić mimo to?'
'con.stopped' = 'Zatrzymano.'
'main.files' = 'Wyślij pliki z tego komputera do folderu Pobrane na telewizorze'
'files.title' = 'Wysyłanie plików na telewizor'
'files.explain' = 'Kopiuje pliki lub całe foldery z tego komputera do folderu Pobrane urządzenia (/sdcard/Download). Filmy, muzyka, zdjęcia, APK, dokumenty - dowolny typ pliku. Otwórz je menedżerem plików (np. Material Files) lub odtwarzaczem jak VLC albo Kodi.'
'files.pickfiles' = 'Wybierz pliki'
'files.pickfolder' = 'Wybierz cały folder'
'files.show' = 'Pokaż zawartość folderu Pobrane na telewizorze'
'files.dialog' = 'Wybierz plik(i) do wysłania'
'files.folderdialog' = 'Wybierz folder do wysłania'
'files.space' = 'Wolne miejsce na telewizorze: {0} GB. Do wysłania: {1} MB.'
'files.nospace' = 'Prawdopodobnie na telewizorze jest za mało wolnego miejsca.'
'files.esc' = 'Duże pliki mogą chwilę potrwać. Esc anuluje bieżący plik.'
'files.sending' = 'Wysyłanie {0} ...'
'files.ok' = 'Wysłano: {0}'
'files.fail' = 'Nie można wysłać: {0}'
'files.done' = '{0} elementów jest teraz w {1} na telewizorze.'
'files.where' = 'Na telewizorze: otwórz menedżer plików (Material Files w „Zainstaluj przydatne aplikacje”) lub VLC / Kodi i przejdź do Download.'
'files.listing' = 'Zawartość {0} na telewizorze:'
'cat.games' = 'Gry i strumieniowanie gier'
'inst.matvt.setup' = 'Konfiguracja MATVT: najpierw zgoda na wyświetlanie nad innymi aplikacjami, potem włączenie usługi...'
'inst.matvt.ok' = 'MATVT jest gotowy. Przycisk Info na pilocie (lub ustawiony klawisz) pokazuje i ukrywa kursor. Jeśli pilot przestanie reagować, użyj ATools > Cofnij lub podłącz mysz USB i wyłącz MATVT w Ustawienia > Ułatwienia dostępu.'
'inst.matvt.fail' = 'Nie udało się automatycznie skonfigurować MATVT. Na telewizorze: najpierw Ustawienia > Aplikacje > Specjalny dostęp aplikacji > Wyświetlanie nad innymi aplikacjami > MATVT: zezwól; dopiero potem Ustawienia > Ułatwienia dostępu > MATVT: włącz.'
'dev.title' = 'Z jakim typem urządzenia chcesz pracować?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV boxy...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind i inne telewizory z Alicją)'
'dev.salute' = 'Salute TV - Sber  (telewizory StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, telewizory Fire TV Edition)'
'dev.phone' = 'Smartfon lub tablet z Androidem  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Inny system TV (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - co można zrobić'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Telefon / tablet z Androidem'
'dev.detected' = 'Podłączone urządzenie wygląda na: {0}.'
'dev.switch' = 'Przełączyć na ten typ urządzenia (zalecane)?'
'main.devtype' = 'Typ urządzenia: {0}'
'main.changedev' = 'Zmień typ urządzenia'
'other.title' = 'Inne systemy TV'
'other.why' = 'Samsung Tizen, LG webOS, Roku i Hisense VIDAA nie pozwalają zarządzać aplikacjami z komputera (brak ADB). Ich narzędzia programistyczne wymagają konta producenta i nie mogą usuwać ani wyłączać aplikacji systemowych - dlatego ATools nie może ich oczyścić. Możesz jednak wyłączyć śledzenie i reklamy w ich menu (nazwy zależą od modelu i roku):'
'other.tizen' = 'Samsung (Tizen): Ustawienia > Pomoc techniczna (lub Ogólne i prywatność) > Warunki i prywatność: wyłącz Usługi informacji o oglądaniu, Reklamy oparte na zainteresowaniach i Usługi rozpoznawania głosu.'
'other.webos' = 'LG (webOS): Ustawienia > Wszystkie ustawienia > Ogólne > System > Ustawienia dodatkowe: wyłącz Live Plus i Promocje na ekranie głównym. W Umowach użytkownika wycofaj Informacje o oglądaniu, Informacje głosowe i Reklamy oparte na zainteresowaniach.'
'other.roku' = 'Roku: Ustawienia > Prywatność > Smart TV: wyłącz „Używaj informacji z wejść TV”. Ustawienia > Prywatność > Reklamy: włącz „Ogranicz śledzenie reklam”.'
'other.vidaa' = 'Hisense (VIDAA): Ustawienia > System / Pomoc > Prywatność: wyłącz informacje o oglądaniu (Smart Content / ACR) i personalizację reklam.'
'other.router' = 'Najlepsza blokada reklam dla tych telewizorów: ustaw w routerze DNS blokujący reklamy, np. AdGuard DNS (94.140.14.14 i 94.140.15.15), lub użyj Pi-hole / AdGuard Home. To blokuje reklamy i śledzenie na wszystkich urządzeniach w domu.'
'other.android' = 'Jeśli Twój telewizor w rzeczywistości działa na Android TV / Google TV, YaOS, Salute TV lub Fire OS, wybierz ten typ - wtedy działa wszystko w ATools.'
'help.phone.1' = 'Ustawienia > Informacje o telefonie: dotknij 7 razy „Numer kompilacji”, aż pojawi się komunikat, że jesteś programistą (Xiaomi: „Wersja MIUI” / „Wersja OS”; Samsung: Informacje o telefonie > Informacje o oprogramowaniu > Numer wersji).'
'help.phone.2' = 'Ustawienia > System > Opcje programisty (Xiaomi: Dodatkowe ustawienia > Opcje programisty): włącz „Debugowanie USB”. Xiaomi do instalowania aplikacji wymaga też „Debugowanie USB (ustawienia zabezpieczeń)” i „Instaluj przez USB” (potrzebne konto Mi i karta SIM).'
'help.phone.3' = 'Podłącz telefon kablem USB (wybierz „Przesyłanie plików”, jeśli zapyta) i użyj opcji [4] USB. Lub użyj „Debugowania bezprzewodowego” (Android 11+) z opcją [3] - telefon i komputer w tej samej sieci Wi-Fi.'
'help.phone.4' = 'Zaakceptuj „Zezwolić na debugowanie USB?” na telefonie i zaznacz „Zawsze zezwalaj z tego komputera”.'
'help.phone.5' = 'Jeśli Windows nie widzi telefonu: spróbuj innego kabla / portu USB; Samsung może wymagać sterownika Samsung USB, inne marki sterownika Google USB.'
'help.yaos.1' = 'Ustawienia > Urządzenie > Informacje (nazwy się różnią): naciśnij OK 7 razy na numerze kompilacji, aby odblokować opcje programisty, potem włącz „Debugowanie USB” / „ADB”.'
'help.yaos.2' = 'W oprogramowaniu z 2025+ często brakuje przełącznika. Wiele telewizorów YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) ma płyty CVTE z menu serwisowym: pilotem IR z przyciskiem Menu przytrzymaj Menu ok. 1 s, puść, naciśnij Lewo Góra Lewo Góra, potem Wstecz (inne kody: Menu 1 1 4 7 lub Źródło 2 5 8 0). Potem DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'NIEBEZPIECZEŃSTWO: nie zmieniaj niczego innego w menu serwisowym - Panel Type, LVDS, Shipping / Board Init i Aging mode mogą trwale zepsuć obraz.'
'help.yaos.4' = 'Po włączeniu ADB odłącz telewizor od prądu na ok. 10 sekund. Telewizory kupione w abonamencie / na raty blokują instalację aplikacji do spłaty.'
'help.yaos.5' = 'Znajdź IP telewizora w ustawieniach sieci lub w routerze, potem połącz się przez [1] lub [2]. Uwaga: YaOS zapisuje wyłączone aplikacje z opóźnieniem - używaj Uruchom ponownie z ATools (czeka) zamiast wyciągać wtyczkę.'
'help.salute.1' = 'StarOS 1.71+: skopiuj ID urządzenia z Ustawienia > Informacje, zaloguj się na developers.sber.ru/studio tym samym Sber ID, dodaj urządzenie w „Moje urządzenia”, włącz tam ADB i uruchom telewizor ponownie.'
'help.salute.2' = 'SberBox / StarOS na Androidzie 13: dotknij 7 razy numer kompilacji, potem włącz debugowanie przez Wi-Fi. Port 5555 zamyka się po każdym restarcie - włączaj go za każdym razem.'
'help.salute.3' = 'Ekranu głównego Salute TV nigdy nie wolno wyłączać (niekończąca się pętla odzyskiwania). ATools zastępuje go tylko przez usługę przycisku Home launchera.'
'help.fire.1' = 'Ustawienia > Mój Fire TV > Informacje: naciśnij OK 7 razy na nazwie urządzenia, aż pojawi się komunikat, że jesteś programistą.'
'help.fire.2' = 'Ustawienia > Mój Fire TV > Opcje programisty: włącz „Debugowanie ADB”.'
'help.fire.3' = 'Adres IP: Ustawienia > Mój Fire TV > Informacje > Sieć. Fire OS nie pozwala wyłączyć ekranu głównego Amazona; ATools używa usługi przycisku Home launchera.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Ustawienia > Hasła i zabezpieczenia > Autoryzacja i odwołanie: odwołaj „msa”. Ustawienia > Hasła i zabezpieczenia > Prywatność > Usługi reklamowe: wyłącz reklamy spersonalizowane. W Menedżerze plików, Zabezpieczeniach, Muzyce, Wideo, Motywach, Pobranych i Czyszczeniu otwórz ustawienia i wyłącz „Otrzymuj rekomendacje”.'
'privp.samsung' = 'Samsung: Ustawienia > Prywatność > Usługa dostosowywania: wyłączona. Ustawienia > Prywatność > Inne ustawienia prywatności > Reklamy: usuń identyfikator reklamowy. Przytrzymaj ekran główny > przesuń w prawo: wyłącz Samsung Free. Wyłącz powiadomienia marketingowe w Galaxy Store i aplikacjach Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: wyłącz „Otrzymuj rekomendacje” / „Rekomendacje treści” w ustawieniach Menedżera plików, Muzyki, Wideo, Sklepu motywów, App Market i przeglądarki; Ustawienia > Prywatność > Reklamy: wyłączone.'
'privp.vivo' = 'Vivo: wyłącz rekomendacje w i Manager, V-Appstore i ustawieniach przeglądarki; Ustawienia > Bezpieczeństwo i prywatność > Reklamy: wyłączone.'
'privp.transsion' = 'Tecno / Infinix / itel: wyłącz powiadomienia i rekomendacje w Phone Master, Palm Store i Phoenix. Telemetria systemu Transsion trafia do *.shalltry.com i *.transsion-os.com - zablokuj te domeny w RethinkDNS (własna lista blokad).'
'privp.general' = 'Wszystkie telefony: Ustawienia > Google > Reklamy: usuń identyfikator reklamowy. Włącz Prywatny DNS blokujący reklamy (Ulepszenia > 1) - usuwa większość reklam w aplikacjach systemowych, których nie da się odinstalować. Jeśli aplikacja musi zostać, ale pokazuje reklamy, odetnij jej internet zaporą RethinkDNS (Zainstaluj przydatne aplikacje).'
'uad.loading' = 'Aktualizacja społecznościowej listy czyszczenia (Universal Android Debloater, ok. 3 MB)...'
'uad.failed' = 'Nie udało się pobrać listy społecznościowej - kontynuuję z listami ATools.'
'uad.count' = 'Lista społecznościowa: {0} znanych pakietów.'
'scan.uadcat' = 'Lista społecznościowa'
'scan.uadsum' = 'Lista społecznościowa: kolejne {0} zainstalowanych aplikacji oznaczono jako „zalecane do usunięcia”, {1} jako „zaawansowane”.'
'scan.uadreview' = 'Przejrzeć teraz {0} „zalecanych” aplikacji z listy społecznościowej?'
'scan.uadadv' = 'Przejrzeć też {0} „zaawansowanych” (zwykle bezpieczne, ale mogą usunąć funkcje, których używasz)?'
'lbl.repl' = 'Zamiennik (w Zainstaluj przydatne aplikacje):'
'list.factory' = 'Menu serwisowe / fabryczne - nigdy go nie otwieraj (może zmienić ustawienia fabryczne lub zepsuć wejścia).'
'home.notallowed' = 'W tym systemie nie wolno wyłączać domyślnego ekranu głównego (ryzyko pętli odzyskiwania / rozruchu). Nowy launcher przejmuje przycisk Home przez swoją usługę ułatwień dostępu.'
'home.wifiowner' = 'Zapisane sieci Wi-Fi należą do {0} - wyłączenie usunęłoby je. Anulowano.'
'reboot.sync' = 'Czekam 15 sekund, aż Android zapisze zmiany przed ponownym uruchomieniem...'
'dns.tvnote' = 'Na niektórych telewizorach (zwłaszcza YaOS / Salute TV i w niektórych aplikacjach streamingowych) Prywatny DNS psuje usługi - jeśli coś przestanie działać, wybierz Wyłączony.'
'cat.adblock' = 'Blokowanie reklam'
'cat.replace' = 'Zamienniki aplikacji systemowych bez reklam'
'restore.thisdev' = 'to urządzenie'
'restore.showall' = 'Pokaż kopie wszystkich urządzeń'
'restore.nonefordev' = 'Brak jeszcze kopii tego urządzenia - pokazuję kopie wszystkich urządzeń (włączane są tylko aplikacje obecne na tym urządzeniu).'
'main.mic' = 'Mikrofon: które aplikacje mogą słuchać, włącz / wyłącz'
'mic.title' = 'Mikrofon'
'mic.explain' = 'Każda aplikacja poniżej poprosiła Androida o dostęp do mikrofonu. ON = może nagrywać, gdy działa; OFF pokazuje, dlaczego nie może. Zmiany są zapisywane i można je cofnąć (menu główne 9).'
'mic.tvnote' = 'W większości telewizorów mikrofon jest w pilocie: przycisk głosowy wysyła dźwięk do aplikacji asystenta głosowego (oznaczonej poniżej). Zablokowanie jej wyłącza wyszukiwanie głosowe.'
'mic.reading' = 'Sprawdzanie dostępu do mikrofonu...'
'mic.sys.on' = 'Systemowy przełącznik mikrofonu: ON'
'mic.sys.off' = 'Systemowy przełącznik mikrofonu: OFF - żadna aplikacja nie może nagrywać'
'mic.sys.turnoff' = 'Wyłącz systemowy przełącznik mikrofonu (blokuje wszystkie aplikacje naraz)'
'mic.sys.turnon' = 'Włącz systemowy przełącznik mikrofonu'
'mic.summary' = 'Aplikacje z dostępem do mikrofonu: {0}, bez dostępu: {1}.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (aplikacja wyłączona)'
'mic.off.revoked' = 'OFF (uprawnienie cofnięte)'
'mic.off.blocked' = 'OFF (zablokowana)'
'mic.main' = 'asystent głosowy'
'mic.lastused' = 'ostatnio użyty {0} temu'
'mic.inuse' = 'UŻYWA TERAZ MIKROFONU'
'mic.none' = 'Żadna zainstalowana aplikacja nie prosi o mikrofon.'
'mic.prompt' = 'Numer aplikacji (szczegóły) lub litera'
'mic.allon' = 'Ponownie zezwól na mikrofon wszystkim zablokowanym aplikacjom (włącza wyłączonych asystentów głosowych)'
'mic.alloff' = 'Zablokuj mikrofon wszystkim aplikacjom poza niezbędnymi (połączenia, Bluetooth)'
'mic.allow' = 'Zezwól na mikrofon'
'mic.block' = 'Zablokuj mikrofon (aplikacja dalej działa, tylko nie może nagrywać)'
'mic.allowed' = 'Mikrofon dozwolony: {0}'
'mic.blocked' = 'Mikrofon zablokowany: {0}'
'mic.failed' = 'Urządzenie nie przyjęło zmiany dla {0}.'
'mic.essential' = 'Potrzebna do połączeń / słuchawek Bluetooth - bez zmian.'
'mic.perm' = 'Uprawnienie: {0}'
'mic.op' = 'Blokada (app-ops): {0}'
'mic.granted' = 'przyznane'
'mic.notgranted' = 'nieprzyznane'
'mic.sys.failed' = 'Urządzenie nie przyjęło zmiany (ten model może nie mieć systemowego przełącznika mikrofonu).'
'mic.done' = 'Gotowe: zmieniono aplikacji: {0}.'
'inst.tvbro.tip' = 'TV Bro: blokowanie reklam jest domyślnie włączone (Ustawienia > Blokowanie reklam: listy filtrów, wł. / wył.). Aktualizuje się sam ze swojej strony GitHub - bez Sklepu Play.'
'main.wake' = 'Dlaczego telewizor włączył się sam? (sprawdzanie włączeń)'
'main.remote' = 'Pilot i pisanie z klawiatury komputera'
'main.net' = 'Internet: które aplikacje wysyłają i odbierają dane'
'main.bg' = 'Aktywność w tle: nie pozwalaj aplikacjom działać, gdy nie są używane'
'main.perms' = 'Uprawnienia: aparat, lokalizacja, kontakty, pliki, nakładki...'
'wake.title' = 'Sprawdzanie włączeń: dlaczego telewizor się włączył?'
'wake.reading' = 'Odczyt dzienników zasilania, HDMI-CEC i zdarzeń telewizora...'
'wake.uptime' = 'Działa od {0} od ostatniego uruchomienia. Powód uruchomienia: {1}'
'wake.recentboot' = 'Telewizor uruchomił się ponownie {0} temu - restart (np. nocna aktualizacja) może wyglądać jak samoczynne włączenie.'
'wake.power' = 'Usługa zasilania Androida:'
'wake.reason.hdmi' = 'Ostatnie włączenie przyszło przez HDMI-CEC: podłączone urządzenie kazało telewizorowi się włączyć.'
'wake.reason.button' = 'Ostatnie włączenie przyszło z przycisku (pilot lub telewizor).'
'wake.reason.app' = 'Ostatnie włączenie zleciła aplikacja lub usługa systemowa (przesyłanie, Google Home, minutnik...).'
'wake.cec' = 'Polecenia HDMI-CEC „włącz” od podłączonych urządzeń:'
'wake.cec.none' = 'Brak poleceń HDMI-CEC „włącz” w ostatnim dzienniku telewizora.'
'wake.cec.from' = 'Polecenia włączenia: {0}, od: {1}'
'wake.dev.play' = 'odtwarzacz (komputer, konsola, przystawka)'
'wake.dev.rec' = 'nagrywarka'
'wake.dev.tuner' = 'dekoder / tuner'
'wake.dev.audio' = 'soundbar / amplituner AV'
'wake.dev.other' = 'inne urządzenie HDMI'
'wake.screen' = 'Ostatnie włączenia / wyłączenia ekranu:'
'wake.screen.none' = 'Dziennik zdarzeń nie ma wpisów o włączeniu / wyłączeniu ekranu (przechowuje tylko ostatnie godziny).'
'wake.alarms' = 'Aplikacje najczęściej budzące procesor telewizora (od uruchomienia):'
'wake.tips' = 'Inne częste przyczyny: przesyłanie lub „Oglądaj na telewizorze” z telefonu w domu (wbudowany Chromecast może włączyć telewizor), procedury Google Home, minutnik włączania telewizora, tryb czuwania sieci („włącz przez Wi-Fi / LAN” w ustawieniach zasilania) i aktualizacje instalowane w nocy.'
'wake.opt.cec' = 'Ustawienia HDMI-CEC (nie pozwalaj urządzeniom włączać telewizora)'
'wake.opt.bg' = 'Ogranicz aktywność aplikacji w tle'
'remote.title' = 'Pilot'
'remote.help' = 'Strzałki = ruch, Enter = OK, Esc / Backspace = Wstecz, Home lub H = Ekran główny, + / - = głośność, M = wycisz, Spacja lub P = odtwarzaj / pauza, I = info, S = ustawienia, T = wpisz tekst, Delete = usuń znak, Q = wyjście.'
'remote.typeprompt' = 'Tekst do wpisania na telewizorze (Enter = wyślij, puste = anuluj)'
'remote.ascii' = 'Wpisywanie tekstu na telewizorze przyjmuje tylko litery łacińskie, cyfry i symbole - pozostałe znaki pominięto.'
'remote.sent' = 'Wpisano znaków: {0}.'
'net.title' = 'Użycie internetu przez aplikacje'
'net.reading' = 'Odczyt statystyk sieci...'
'net.none' = 'To urządzenie nie udostępnia statystyk sieci dla aplikacji.'
'net.since' = 'Dane od {0}. Pobieranie (v) / wysyłanie (^) na aplikację, wszystkie sieci:'
'net.explain' = 'Aplikacje streamingowe dużo pobierają - to normalne. Wysyłanie danych przez aplikacje, których nie używasz, lub oznaczone (żółte) zwykle oznacza telemetrię lub reklamy.'
'net.total' = 'Razem: pobrano {0}, wysłano {1}.'
'net.prompt' = 'Numer aplikacji (czynności) lub litera'
'net.uid' = 'użytkownik systemowy {0}'
'bg.title' = 'Aktywność w tle'
'bg.explain' = 'Ograniczone aplikacje nie mogą uruchamiać usług ani zadań w tle ani startować same; po otwarciu działają normalnie. Przydatne dla fabrycznych aplikacji, których nie można wyłączyć. Zapisywane - cofnij w menu głównym 9.'
'bg.reading' = 'Odczyt ustawień pracy w tle...'
'bg.restricted' = 'OGRANICZONA'
'bg.normal' = 'normalna'
'bg.none' = 'Brak sugerowanych aplikacji - użyj S, aby znaleźć dowolną.'
'bg.restrictall' = 'Ogranicz wszystkie sugerowane aplikacje'
'bg.unrestrictall' = 'Zdejmij wszystkie ograniczenia pracy w tle'
'bg.search' = 'Znajdź dowolną zainstalowaną aplikację'
'bg.searchprompt' = 'Fragment nazwy pakietu'
'bg.nomatch' = 'Brak pasujących zainstalowanych aplikacji.'
'bg.done.on' = 'Praca w tle ograniczona: {0}'
'bg.done.off' = 'Praca w tle dozwolona: {0}'
'bg.failed' = 'Urządzenie nie przyjęło zmiany dla {0}.'
'bg.skip' = '{0}: pominięto (ekran główny, klawiatura, asystent głosowy, zainstalowana przez ATools lub niezbędna).'
'bg.count' = 'Zmieniono aplikacji: {0}.'
'perm.title' = 'Uprawnienia'
'perm.explain' = 'Które aplikacje mogą korzystać z wrażliwych funkcji. Wybierz grupę, aby zobaczyć aplikacje. Blokada odbiera uprawnienie i dodatkowo blokuje je w app-ops, by aplikacja nie mogła go po prostu odzyskać. Zapisywane - cofnij w menu głównym 9.'
'perm.reading' = 'Odczyt uprawnień...'
'perm.g.camera' = 'Aparat'
'perm.g.location' = 'Lokalizacja'
'perm.g.contacts' = 'Kontakty'
'perm.g.files' = 'Zdjęcia, filmy i pliki'
'perm.g.overlay' = 'Wyświetlanie nad innymi aplikacjami'
'perm.g.install' = 'Instalowanie innych aplikacji'
'perm.g.sms' = 'SMS-y'
'perm.g.calls' = 'Rejestr połączeń'
'perm.g.phone' = 'Tożsamość telefonu (IMEI, numer)'
'perm.g.mic' = 'Mikrofon (otwiera ekran Mikrofon)'
'perm.count' = 'z dostępem: {0}, bez dostępu: {1}'
'perm.access' = 'DOSTĘP'
'perm.blocked' = 'brak dostępu'
'perm.none' = 'Żadna zainstalowana aplikacja o to nie prosi.'
'perm.allow' = 'Zezwól'
'perm.block' = 'Zablokuj'
'perm.allowed' = 'Dozwolono: {0}'
'perm.blockdone' = 'Zablokowano: {0}'
'perm.blockall' = 'Zablokuj wszystkim aplikacjom z listy poza niezbędnymi'
'mic.rec' = 'Rozpoznawanie mowy: która aplikacja zamienia głos na tekst'
'mic.rec.title' = 'Rozpoznawanie mowy'
'mic.rec.explain' = 'Aplikacje takie jak SmartTube przekazują Twój głos tej aplikacji, by zamienić go na tekst. Rozpoznawanie Google może wymagać Google TV Home; offline, np. FUTO Voice Input, działa bez niego. Zapisywane - cofnij w menu głównym 9.'
'mic.rec.current' = 'Obecne rozpoznawanie mowy: {0}'
'mic.rec.none' = 'Na tym urządzeniu nie znaleziono rozpoznawania mowy.'
'mic.rec.done' = 'Rozpoznawanie mowy ustawione na {0}.'
'inst.futo.tip' = 'FUTO Voice Input: otwórz ją raz na urządzeniu, aby dokończyć konfigurację i pobrać model mowy. Potem wybierz ją w Mikrofon > V (rozpoznawanie mowy). Jeśli Android zapyta, której aplikacji użyć do wprowadzania głosowego, wybierz FUTO Voice Input. Jeśli nic nie słyszy, telewizor nie przekazuje jej mikrofonu pilota - wróć tam do Google.'
'main.open' = 'Otwórz aplikację na telewizorze'
'open.title' = 'Otwórz aplikację'
'open.prompt' = 'Numer aplikacji do otwarcia lub tekst do filtrowania listy (Enter = wstecz)'
'open.filter' = 'Filtr: „{0}” (aplikacji: {1})'
'open.none' = 'Brak pasujących aplikacji.'
'con.exit' = 'Powrót do menu głównego: wpisz exit, naciśnij Esc na pustej linii albo Ctrl+C. Strzałki w górę / w dół = poprzednie polecenia.'
}


$Script:Strings['pt'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[S/n]'
'yn.no' = '[s/N]'
'yn.invalid' = 'Responda s (sim) ou n (não).'
'key.invalid' = 'Escolha uma opção:'
'pause' = 'Pressione Enter para continuar'
'choice' = 'Sua escolha'
'back' = 'Voltar'
'cancelled' = 'Cancelado.'
'invalid.number' = 'Número inválido.'
'continue.anyway' = 'Continuar mesmo assim?'
'installed' = 'instalado'
'downloading' = 'Baixando...'
'download.failed' = 'Falha no download:'
'report.saved' = 'Salvo em: {0}'
'log.fail' = 'Não foi possível gravar o registro de alterações.'
'tv.refused' = 'O televisor recusou:'
'bye' = 'Desconectado. Por segurança, você pode desativar novamente a "Depuração USB" no televisor (Configurações > Sistema > Opções do desenvolvedor).'
'start.reconnect' = 'Reconectando ao último televisor ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB é a ferramenta oficial do Google para se comunicar com dispositivos Android. É uma pasta portátil (cerca de 7 MB) extraída ao lado deste programa - nada é instalado no Windows. Ao baixá-lo, você aceita a licença Platform-Tools do Google.'
'adb.download' = 'Baixar agora?'
'adb.needed' = 'Esta ação precisa do ADB.'
'adb.notfound' = 'adb.exe não encontrado após a extração.'
'adb.ready' = 'ADB está pronto.'
'adb.sigok' = 'A assinatura do adb.exe é válida ({0}).'
'adb.signo' = 'Não foi possível verificar a assinatura do adb.exe ({0}).'
'find.nolan' = 'Nenhum adaptador de rede doméstica encontrado (apenas VPN / virtuais). Digite o endereço IP do televisor.'
'find.scanning' = 'Procurando dispositivos Android em {0} ...'
'find.none' = 'Nenhum televisor encontrado. Verifique se a "Depuração USB" está ativa e se o televisor está na mesma rede, ou digite o endereço IP.'
'find.found' = 'Encontrado:'
'find.pick' = 'Número para conectar (Enter = 1)'
'conn.title' = 'Conectar a um televisor'
'conn.last' = 'Conectar ao último televisor ({0})'
'conn.search' = 'Procurar automaticamente na minha rede'
'conn.typeip' = 'Digitar o endereço IP do televisor'
'conn.pair' = 'Parear com código ("Depuração sem fio", firmware mais novo)'
'conn.usb' = 'Dispositivo conectado por cabo USB'
'conn.help' = 'Como ativar a depuração no televisor?'
'conn.ipprompt' = 'Endereço IP (ex. 192.168.1.23 ou 192.168.1.23:5555)'
'conn.connecting' = 'Conectando a {0} ...'
'conn.unreachable' = 'Não foi possível alcançar o televisor nesse endereço.'
'conn.unreachable.hint' = 'Verifique o IP, se o televisor está ligado e se a depuração está ativa. A "Depuração sem fio" usa outra porta - use a busca ou o pareamento.'
'conn.lookattv' = 'Olhe para o televisor: deve aparecer "Permitir depuração USB?".'
'conn.allow' = 'Marque "Sempre permitir deste computador" e escolha Permitir. Aguardando até 2 minutos...'
'conn.notauth' = 'O televisor não autorizou este PC.'
'conn.notauth.hint' = 'Se nenhuma janela apareceu, desative e reative a depuração no televisor e tente de novo.'
'conn.ok' = 'Conectado a {0}.'
'conn.lost' = 'Conexão com o televisor perdida - reconectando...'
'usb.none' = 'Nenhum dispositivo USB encontrado.'
'pair.explain' = 'No televisor: Opções do desenvolvedor > Depuração sem fio > "Parear dispositivo com código". Ele mostra IP:porta e um código de 6 dígitos.'
'pair.hostport' = 'IP:porta mostrado na janela de pareamento'
'pair.code' = 'Código de 6 dígitos'
'pair.ok' = 'Pareado.'
'pair.next' = 'Agora use o IP:porta mostrado na tela principal da Depuração sem fio (porta diferente).'
'pair.connectport' = 'IP:porta da tela principal da Depuração sem fio'
'pair.fail' = 'Falha no pareamento. Os códigos expiram rápido - abra a janela de pareamento de novo e tente outra vez.'
'help.title' = 'Ativar a depuração (uma vez)'
'help.1' = '1. Configurações > Sistema > Sobre (ou Preferências do dispositivo > Sobre). Pressione OK 7 vezes em "Build" / "Build do Android TV OS" até dizer que você é desenvolvedor.'
'help.2' = '2. Configurações > Sistema > Opções do desenvolvedor: ative "Depuração USB". Em muitos televisores isso também permite conexões de rede pela porta 5555.'
'help.3' = '3. Se houver "Depuração sem fio", ative-a e use a opção de pareamento.'
'help.4' = '4. IP do televisor: Configurações > Rede e Internet > sua rede. Se não conseguir abrir as Configurações, veja a lista de dispositivos do seu roteador.'
'help.5' = '5. PC e televisor devem estar na mesma rede doméstica. Apps de VPN no PC podem bloquear conexões locais - permita acesso à LAN ou pause-os.'
'help.6' = '6. Na primeira conexão o televisor mostra "Permitir depuração USB?": marque "Sempre permitir" e escolha Permitir.'
'help.7' = 'Quando terminar, você pode desativar a depuração novamente - é o mais seguro.'
'main.connected' = 'Conectado: {0}  ({1})  Android {2}'
'main.notconnected' = 'Nenhum televisor conectado ainda - escolha [1], ou qualquer ação e será perguntado.'
'main.connect' = 'Conectar a um televisor / trocar de televisor'
'main.scan' = 'Procurar adware, malware e bloatware'
'main.list' = 'Apps instalados - lista completa com descrições (gerenciar apps)'
'main.install' = 'Instalar apps úteis (baixados por este PC, sem Play Store)'
'main.apk' = 'Instalar arquivo APK / APKS / XAPK deste PC'
'main.home' = 'Tela inicial: trocar o launcher / desativar o original'
'main.tweaks' = 'Ajustes: DNS bloqueador de anúncios, ligar por HDMI-CEC, animações, cache'
'main.backup' = 'Backup do estado dos apps e configurações'
'main.undo' = 'Desfazer alterações feitas por este programa'
'main.restore' = 'Restaurar estado dos apps a partir de um backup'
'main.console' = 'Console de comandos ADB (avançado)'
'main.emergency' = 'EMERGÊNCIA: sem tela inicial / Configurações inacessíveis'
'main.reboot' = 'Reiniciar o televisor'
'main.lang' = 'Idioma'
'main.quit' = 'Sair'
'reboot.confirm' = 'Reiniciar o televisor agora?'
'reboot.done' = 'O televisor está reiniciando. Aguarde cerca de um minuto antes da próxima ação.'
'state.enabled' = 'ativado'
'state.disabled' = 'desativado'
'state.removed' = 'removido para o usuário'
'state.absent' = 'não instalado'
'src.preinstalled' = 'pré-instalado'
'lbl.package' = 'Pacote'
'lbl.type' = 'Tipo'
'lbl.risk' = 'Risco'
'lbl.state' = 'Estado'
'lbl.source' = 'Origem'
'lbl.version' = 'Versão'
'lbl.whatitis' = 'O que é:'
'lbl.youlose' = 'Você perde:'
'act.disable' = 'Desativar'
'act.enable' = 'Ativar'
'act.remove' = 'Remover para o usuário (reversível)'
'act.uninstall' = 'Desinstalar completamente'
'act.restore' = 'Reinstalar (cópia de fábrica)'
'act.skip' = 'Pular'
'act.stop' = 'Parar'
'act.open' = 'Abrir no televisor'
'act.forcestop' = 'Forçar parada agora'
'act.settings' = 'Abrir a página de configurações dele no televisor'
'act.cleardata' = 'Apagar todos os dados (irreversível)'
'app.disabled' = 'Desativado (desfazer: menu principal 9).'
'app.enabled' = 'Ativado.'
'app.removed' = 'Removido para este usuário (desfazer: menu principal 9).'
'app.restored' = 'Reinstalado.'
'app.uninstalled' = 'Desinstalado.'
'app.tryremove' = 'Tentar "remover para o usuário" em vez disso (também reversível)?'
'app.backupapk' = 'Guardar antes uma cópia do APK (permite que o desfazer o reinstale)?'
'app.nolaunch' = 'Este app não tem tela para abrir em um televisor.'
'app.opened' = 'Aberto no televisor.'
'app.stopped' = 'Parado.'
'app.settingsopen' = 'A página de configurações está aberta no televisor.'
'app.clearwarn' = 'Isto apaga permanentemente os dados, logins e configurações do app. Não pode ser desfeito.'
'app.cleared' = 'Dados apagados.'
'home.iscurrent' = 'Este app é a TELA INICIAL ATUAL. Desativá-lo sem outra tela inicial deixa o televisor sem tela inicial (use a opção EMERGÊNCIA para corrigir).'
'backup.title' = 'Backup'
'backup.explain' = 'Salva a lista completa de apps (ativados / desativados) e todas as configurações do Android em backups\<dispositivo>\<data e hora> neste PC. O menu principal 0 pode devolver cada app ao estado salvo aqui.'
'backup.saved' = 'salvo {0}'
'backup.askapk' = 'Copiar também os arquivos APK dos apps que você instalou? (pode demorar)'
'backup.apkok' = '{0} arquivo(s) APK de {1} salvo(s)'
'backup.apkfail' = 'Não foi possível copiar o APK de {0}.'
'backup.done' = 'Backup salvo em: {0}'
'scan.title' = 'Procurar adware, malware e bloatware'
'scan.reading' = 'Lendo a lista de apps...'
'scan.noread' = 'Não foi possível ler a lista de apps.'
'scan.checksec' = 'Executando verificações de segurança...'
'scan.summary' = 'Apps: {0}.  Adware / bloatware conhecidos: {1}.  Alertas de segurança: {2}.  Nomes suspeitos: {3}.'
'scan.sechead' = 'Verificações de segurança:'
'scan.secfinding' = 'Alerta de segurança'
'scan.unrecognised' = 'Desconhecido'
'scan.unrec.info' = 'Não está nas listas deste programa. O nome sugere anúncios, rastreamento ou recomendações - desative só se tiver certeza.'
'scan.unrec.lose' = 'Desconhecido - talvez nada, talvez um recurso do fabricante.'
'scan.nothing' = 'Nada ativo para tratar.'
'scan.review' = 'Revisar agora os {0} item(ns) ativo(s) um por um?'
'scan.keys' = 'D = desativar (recomendado; fica no dispositivo mas nunca roda), R = remover para o usuário (reversível), U = desinstalar completamente (apps instalados por você), Enter = pular, Q = parar.'
'scan.notfactory' = 'Instalado à parte - não faz parte do software de fábrica.'
'scan.done' = 'Revisão concluída.'
'scan.updatenote' = 'Grandes atualizações de firmware às vezes reativam apps desativados - faça a busca de novo depois.'
'sec.fakesys' = '{0}: tem nome de componente do sistema Android / Google, mas foi instalado à parte - disfarce típico de malware.'
'sec.access' = '{0} tem acesso de acessibilidade: pode ler tudo na tela e pressionar botões. Normal para launchers / remapeadores escolhidos por você.'
'sec.notif' = '{0} pode ler todas as notificações.'
'sec.admin' = '{0} é administrador do dispositivo (pode bloqueá-lo e resistir à desinstalação).'
'sec.overlay' = '{0} pode se sobrepor a outros apps (forma comum de exibir anúncios pop-up).'
'sec.installer' = '{0} tem permissão para instalar outros apps.'
'sec.sideload' = '{0} foi instalado fora de uma loja de apps.'
'sec.vo1d' = 'Foram encontrados arquivos do malware Android.Vo1d para TV boxes na partição do sistema. Desativar apps não o remove - instale o firmware oficial do fabricante.'
'sec.root' = 'O dispositivo tem root (existe "su"). Normal só se você mesmo fez isso.'
'list.title' = 'Apps instalados'
'list.reading' = 'Lendo todos os apps instalados (alguns segundos)...'
'list.legend' = 'ON / OFF / DEL = estado.  SYS = app de fábrica, SYS+ = app de fábrica atualizado, USER = instalado depois.  Amarelo = adware/bloat, vermelho = suspeito.'
'list.status' = 'Mostrando {0} de {1} apps ({2}). Descrições conhecidas para {3}.'
'list.textfilter' = 'Filtro de texto: "{0}"'
'list.f.USER' = 'instalados por você + sinalizados'
'list.f.ALL' = 'todos os apps'
'list.f.SYS' = 'apps de fábrica'
'list.f.OFF' = 'desativados / removidos'
'list.find' = 'Buscar texto'
'list.export' = 'Exportar para CSV'
'list.refresh' = 'Atualizar'
'list.prompt' = 'Número do app para detalhes/ações, ou uma letra'
'list.findprompt' = 'Texto a buscar (Enter = limpar)'
'list.nodesc' = 'Nenhuma descrição conhecida para este pacote.'
'list.essential' = 'Este é um componente essencial do sistema. Alterá-lo pode quebrar o dispositivo.'
'cat.launchers' = 'Telas iniciais (launchers)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Navegadores'
'cat.media' = 'Vídeo e mídia'
'cat.tools' = 'Ferramentas'
'inst.title' = 'Instalar apps úteis'
'inst.explain' = 'Este PC baixa cada app da fonte oficial (GitHub do desenvolvedor, F-Droid ou site oficial) e o instala direto no dispositivo. Não precisa de Play Store nem de conta Google. Esses apps não se atualizam pela Play Store - execute esta opção de novo para atualizar.'
'inst.prompt' = 'Número(s) para instalar (ex. 2 ou 2,7,9), B = voltar'
'inst.skiptok' = '"{0}" ignorado'
'inst.already' = 'Já instalado ({0}).'
'inst.update' = 'Baixar e reinstalar a versão mais recente (atualizar)?'
'inst.abi' = 'Tipo de processador: {0}'
'inst.fdroid' = 'F-Droid: versão {0}'
'inst.fdroidnone' = 'O F-Droid não tem versão para este processador.'
'inst.ghrelease' = 'Release do GitHub {0}, arquivo {1}'
'inst.noapkasset' = 'A última release do GitHub ({0}) não tem arquivo APK.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Download não encontrado:'
'inst.downloading' = 'Baixando {0}'
'inst.toosmall' = 'O arquivo baixado é pequeno demais - não é um app.'
'inst.saved' = 'Salvo {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Instalando no dispositivo...'
'inst.failed' = 'Falha na instalação:'
'inst.ok' = 'Instalado: {0}'
'inst.okupdate' = 'Instalado (atualizou um app existente).'
'inst.updatenote' = 'Para atualizar depois, execute esta opção de novo (as configurações são mantidas).'
'inst.opennow' = 'Abrir agora no dispositivo?'
'inst.tryplay' = 'Abrir a página da Play Store no dispositivo em vez disso?'
'inst.playopen' = 'A página da Play Store está aberta no dispositivo.'
'inst.e.sig' = 'Uma cópia de outra fonte (ex. Play Store) está instalada com outra assinatura. Desinstale-a primeiro.'
'inst.e.abi' = 'Este arquivo é para outro tipo de processador.'
'inst.e.sdk' = 'O app precisa de uma versão do Android mais nova que a do dispositivo.'
'inst.e.space' = 'Espaço livre insuficiente. Tente Ajustes > limpar caches ou desinstale apps.'
'inst.e.downgrade' = 'Uma versão mais nova já está instalada.'
'inst.e.parse' = 'O arquivo não é um app válido, está corrompido ou é um pacote que deve ser instalado como .apks / .xapk.'
'apk.title' = 'Instalar arquivo de app deste PC'
'apk.warn' = 'Instale apenas arquivos do site oficial ou do GitHub do desenvolvedor. APKs de sites de download aleatórios são a principal origem de adware. Formatos: .apk (uma ou várias partes juntas), pacotes .apks e .xapk.'
'apk.dialog' = 'Escolha o(s) arquivo(s) de app para instalar'
'apk.typepath' = 'Nenhum arquivo escolhido na janela - você também pode colar ou arrastar o arquivo para esta janela.'
'apk.path' = 'Caminho do arquivo (vários: "caminho1" "caminho2")'
'apk.notfound' = 'Arquivo não encontrado: {0}'
'apk.apkm' = 'Arquivos .apkm são criptografados pelo APKMirror e não instalam diretamente - baixe a versão .apk ou .apks.'
'apk.confirm' = 'Instalar agora?'
'apk.multi' = 'Vários arquivos .apk: instalando juntos como um único app dividido.'
'apk.bundleparts' = 'Pacote aberto: instalando {0} parte(s) adequada(s) a este dispositivo.'
'apk.emptybundle' = 'Nenhum arquivo de app no pacote.'
'apk.bundlefail' = 'Não foi possível abrir o pacote:'
'apk.obb' = 'Dados extras do jogo (OBB) copiados.'
'home.title' = 'Tela inicial (launcher)'
'home.explain' = 'Escolha uma tela inicial sem anúncios. O programa a baixa neste PC, instala, faz o botão Home abri-la e - se a tela original se recusar a liberar o botão Home - pode desativar a original (economiza memória, com verificação de segurança automática).'
'home.current' = 'Tela inicial atual: {0}'
'home.currentmark' = 'início atual'
'home.nohome' = 'substituto de emergência - não é uma tela inicial real!'
'home.otherinstalled' = 'Outro app de tela inicial instalado neste televisor.'
'home.stockdisabled' = 'Tela(s) inicial(is) original(is) desativada(s): {0}'
'home.menu.disablestock' = 'Desativar agora a tela inicial original (o launcher atual continua)'
'home.menu.restore' = 'Reativar a tela inicial original'
'home.needother' = 'Configure primeiro outro launcher (escolha um da lista).'
'home.installing' = 'Instalando {0}...'
'home.notinstalled' = 'Não foi possível instalar o launcher.'
'home.openonce' = 'Abrindo uma vez para concluir a configuração inicial (aceite os pedidos no televisor)...'
'home.setting' = 'Definindo como tela inicial padrão...'
'home.isdefault' = '{0} agora é o app inicial padrão.'
'home.rejected' = 'O sistema não aceitou outro app inicial padrão (normal no Google TV).'
'home.testing' = 'Testando: pressionando o botão Home do televisor...'
'home.works' = 'O botão Home abre a nova tela inicial.'
'home.stillopens' = 'O botão Home ainda abre: {0}'
'home.offerstock' = 'A tela inicial original ainda está instalada e roda em segundo plano. Desativá-la libera memória e impede que seus anúncios / recomendações carreguem.'
'home.disablestock.q' = 'Desativar também a tela inicial original?'
'home.options' = 'A tela inicial original mantém o botão Home. Escolha como resolver:'
'home.opt.disable' = 'Desativar a tela inicial original (mais confiável, libera memória; verificação automática)'
'home.opt.override' = 'Manter a original e deixar o novo launcher capturar o botão Home (serviço de acessibilidade)'
'home.opt.leave' = 'Deixar como está'
'home.override.on' = 'Serviço do botão Home ativado.'
'home.override.projectivy' = 'No Projectivy: Configurações > Geral > "Override current launcher" deve estar ATIVADO.'
'home.override.tvlauncher' = 'Nas configurações do TV Launcher, ative "Home key override".'
'home.override.manual' = 'Abra as configurações do launcher, ative a captura do botão Home e pressione Home.'
'home.override.none' = '{0} não tem serviço de botão Home - use a opção 1.'
'home.notahome' = '{0} não é um app de tela inicial.'
'home.nostock' = 'Nenhuma tela inicial original ativa.'
'home.disablestock.title' = 'Desativar a tela inicial original'
'home.stocklist' = 'Será desativado: {0}'
'home.disablestock.warn' = 'Você perde recomendações, anúncios e atalhos do fabricante da tela original (no Google TV também a escolha de perfil e a aba "Para você"). Apps, Play Store, entradas e busca por voz continuam funcionando. As Configurações terão de ser abertas pelo novo launcher.'
'home.settingsvisible' = 'As Configurações do televisor estão na lista de apps, o novo launcher pode abri-las.'
'home.settingshidden' = 'As Configurações do televisor NÃO estão na lista de apps. Use um launcher com botão próprio de Configurações (o Projectivy tem) ou o menu principal E > abrir Configurações.'
'home.emergencynote' = 'Se algo der errado: o menu principal [E] EMERGÊNCIA reativa a tela inicial original.'
'home.disablestock.confirm' = 'Desativar agora?'
'home.stockoff' = 'Tela inicial original desativada ({0} app(s)). O novo launcher é sua tela inicial.'
'home.safety' = 'A verificação falhou: o novo launcher não assumiu. Reativando a tela inicial original...'
'home.restoredstock' = 'Tela inicial original restaurada.'
'emerg.title' = 'EMERGÊNCIA - sem tela inicial / sem Configurações'
'emerg.explain' = 'Use se o televisor mostra tela preta ou "nenhum app inicial", ou se não consegue abrir as Configurações (por exemplo, depois de desativar o launcher original manualmente).'
'emerg.noconn' = 'Não conectado. Encontre o IP do televisor na lista de dispositivos do roteador e use "Digitar o endereço IP". Se usava "Depuração sem fio", use a busca na rede (encontra a porta aleatória). Sem conexão: pressione o botão Configurações / engrenagem do controle, o painel do botão Fonte, ou diga "abrir configurações" ao Assistente, depois Configurações > Apps > Ver todos os apps > Mostrar apps do sistema > seu app inicial > Ativar.'
'emerg.opt.home' = 'Reativar a(s) tela(s) inicial(is) original(is) e corrigir o botão Home'
'emerg.opt.settings' = 'Abrir as Configurações na tela agora'
'emerg.opt.undoall' = 'Desfazer alterações feitas por este programa'
'emerg.enabled' = 'Reativado: {0}'
'emerg.result' = '{0} app(s) original(is) reativado(s). A tela mostra agora: {1}'
'emerg.settingsopen' = 'As Configurações devem estar abertas no televisor agora.'
'tw.title' = 'Ajustes'
'tw.dns' = 'Bloquear anúncios em todo o dispositivo com DNS privado'
'tw.cec' = 'HDMI-CEC: impedir que outros aparelhos liguem o televisor'
'tw.anim' = 'Velocidade das animações (menus mais rápidos)'
'tw.cache' = 'Limpar o cache de todos os apps (libera espaço, seguro)'
'tw.privacy' = 'Lista de verificação de privacidade'
'tw.anim.off' = 'desligadas'
'tw.anim.normal' = 'normal'
'tw.anim.done' = '{0} de 3 ajustes de animação alterados.'
'tw.cache.done' = 'Caches dos apps limpos.'
'dns.old' = 'O DNS privado requer Android 9 ou mais recente.'
'dns.current' = 'Atual: modo={0}, servidor={1}'
'dns.explain' = 'O DNS privado faz o dispositivo inteiro resolver endereços por um servidor de filtragem que bloqueia domínios de anúncios e rastreamento - em todos os apps. Não bloqueia anúncios servidos pelos mesmos servidores do vídeo (YouTube). Se algo parar de funcionar, escolha "desligado".'
'dns.adguard' = 'bloqueia anúncios e rastreadores'
'dns.mullvad' = 'bloqueia anúncios e rastreadores'
'dns.custom' = 'Nome de host DNS-over-TLS personalizado'
'dns.off' = 'Desligado (DNS normal)'
'dns.hostprompt' = 'Nome de host (ex. dns.example.com)'
'dns.badhost' = 'Isso não é um nome de host válido.'
'dns.ok' = 'DNS privado definido para {0}.'
'dns.fail' = 'O dispositivo não aceitou a configuração.'
'dns.offok' = 'DNS privado desligado.'
'cec.state' = 'CEC ativo: {0}  ligar por comando HDMI: {1}  (configurações globais: {2} / {3})'
'cec.explain' = 'Consoles, soundbars, receptores e alguns PCs enviam comandos HDMI-CEC que ligam o televisor. Fabricantes podem ter um menu próprio para isso (T-Link, Bravia Sync, Anynet+...) - verifique também.'
'cec.nowake' = 'Manter o CEC, mas impedir que aparelhos liguem o televisor'
'cec.off' = 'Desligar o HDMI-CEC completamente'
'cec.on' = 'Religar o HDMI-CEC completamente'
'cec.done' = 'Feito.'
'cec.fail' = 'Este televisor não permite a alteração pelo PC - use o menu dele.'
'priv.1' = '1. Configurações > Privacidade > Anúncios: exclua ou redefina o ID de publicidade e recuse anúncios personalizados.'
'priv.2' = '2. Configurações > Privacidade > Uso e diagnóstico: desligue.'
'priv.3' = '3. Configurações > Privacidade > Localização: desligue se não precisar.'
'priv.4' = '4. Menus de privacidade do fabricante (geralmente em Configurações > Privacidade, Sistema ou "Contrato do usuário"): retire o consentimento para "informações de visualização", ACR / reconhecimento de conteúdo e programas de "melhoria da experiência".'
'priv.5' = '5. Google TV: Configurações > Contas > sua conta > "Modo somente apps" remove todas as linhas de recomendações.'
'priv.6' = '6. Configurações > Apps > Segurança > Fontes desconhecidas: não permita que nenhum app instale outros, a menos que precise.'
'undo.title' = 'Desfazer alterações'
'undo.none' = 'Nada para desfazer neste dispositivo.'
'undo.all' = 'Desfazer tudo'
'undo.one' = 'Um por um'
'undo.pick' = 'Escolher números'
'undo.pickprompt' = 'Números para desfazer (ex. 1,3)'
'undo.ask' = 'Desfazer {0} {1}?'
'undo.done' = 'Desfeito: {0} {1}'
'undo.fail' = 'Não foi possível desfazer: {0} {1}'
'undo.noapk' = 'Sem backup APK de {0} - reinstale da fonte (menu Instalar apps ou Play Store).'
'undo.restartnote' = 'Algumas alterações só têm efeito total após reiniciar.'
'restore.title' = 'Restaurar estado dos apps a partir de um backup'
'restore.none' = 'Nenhum backup encontrado.'
'restore.pick' = 'Número do backup (Enter = cancelar)'
'restore.nothing' = 'Todos os apps que estavam ativos no backup continuam ativos.'
'restore.count' = '{0} app(s) estavam ativos no backup mas não estão mais:'
'restore.confirm' = 'Reativar todos?'
'con.title' = 'Console de comandos ADB'
'con.warn' = 'ATENÇÃO: os comandos digitados aqui vão direto ao dispositivo, sem rede de segurança. Alguns (uninstall, clear, settings put, rm, wipe...) podem ser irreversíveis ou deixar o dispositivo inutilizável, e NÃO são registrados para desfazer. Execute só comandos que você entende.'
'con.help' = 'Digite um comando adb (ex. "shell pm list packages", "reboot") ou direto um comando de shell do dispositivo (ex. "pm list packages -d", "dumpsys battery"). "adb" e o dispositivo são adicionados automaticamente. Esc interrompe um comando em execução (ex. logcat). Digite exit para sair.'
'con.accept' = 'Entendi - abrir o console?'
'con.nointeractive' = 'Shell interativo não é suportado aqui - digite os comandos diretamente.'
'con.nos' = 'O dispositivo é escolhido automaticamente - omita "-s".'
'con.danger' = 'Este comando pode alterar ou apagar coisas no dispositivo e pode ser irreversível.'
'con.runanyway' = 'Executar mesmo assim?'
'con.stopped' = 'Interrompido.'
'main.files' = 'Enviar arquivos deste PC para a pasta Downloads do televisor'
'files.title' = 'Enviar arquivos para o televisor'
'files.explain' = 'Copia arquivos ou pastas inteiras deste PC para a pasta Downloads do dispositivo (/sdcard/Download). Vídeos, músicas, fotos, APKs, documentos - qualquer tipo. Abra com um gerenciador de arquivos (ex. Material Files) ou um player como VLC ou Kodi.'
'files.pickfiles' = 'Escolher arquivos'
'files.pickfolder' = 'Escolher uma pasta inteira'
'files.show' = 'Mostrar o conteúdo da pasta Downloads do televisor'
'files.dialog' = 'Escolha o(s) arquivo(s) para enviar'
'files.folderdialog' = 'Escolha a pasta para enviar'
'files.space' = 'Espaço livre no televisor: {0} GB. A enviar: {1} MB.'
'files.nospace' = 'Provavelmente não há espaço livre suficiente no televisor.'
'files.esc' = 'Arquivos grandes podem demorar. Esc cancela o arquivo atual.'
'files.sending' = 'Enviando {0} ...'
'files.ok' = 'Enviado: {0}'
'files.fail' = 'Não foi possível enviar: {0}'
'files.done' = '{0} item(ns) estão agora em {1} no televisor.'
'files.where' = 'No televisor: abra um gerenciador de arquivos (Material Files em "Instalar apps úteis") ou VLC / Kodi e vá até Download.'
'files.listing' = 'Conteúdo de {0} no televisor:'
'cat.games' = 'Jogos e streaming de jogos'
'inst.matvt.setup' = 'Configurando o MATVT: primeiro a permissão de sobreposição, depois ativando o serviço...'
'inst.matvt.ok' = 'MATVT está pronto. O botão Info do controle (ou a tecla configurada) mostra e oculta o ponteiro. Se o controle parar de responder, use ATools > Desfazer, ou conecte um mouse USB e desligue o MATVT em Configurações > Acessibilidade.'
'inst.matvt.fail' = 'Não foi possível concluir a configuração do MATVT automaticamente. No televisor: primeiro Configurações > Apps > Acesso especial a apps > Sobrepor a outros apps > MATVT: permitir; só depois Configurações > Acessibilidade > MATVT: ativar.'
'dev.title' = 'Com que tipo de dispositivo você vai trabalhar?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV boxes...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind e outros TVs com Alice)'
'dev.salute' = 'Salute TV - Sber  (TVs StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, TVs Fire TV Edition)'
'dev.phone' = 'Smartphone ou tablet Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Outro sistema de TV (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - o que dá para fazer'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Celular / tablet Android'
'dev.detected' = 'O dispositivo conectado parece ser: {0}.'
'dev.switch' = 'Mudar para este tipo de dispositivo (recomendado)?'
'main.devtype' = 'Tipo de dispositivo: {0}'
'main.changedev' = 'Mudar o tipo de dispositivo'
'other.title' = 'Outros sistemas de TV'
'other.why' = 'Samsung Tizen, LG webOS, Roku e Hisense VIDAA não permitem gerenciar apps a partir de um computador (sem ADB). As ferramentas de desenvolvedor exigem conta do fabricante e não podem remover nem desativar apps do sistema - então o ATools não pode limpá-los. Mas você pode desligar o rastreamento e os anúncios nos menus deles (os nomes variam por modelo e ano):'
'other.tizen' = 'Samsung (Tizen): Configurações > Suporte (ou Geral e Privacidade) > Termos e Privacidade: desligue Serviços de informações de visualização, Publicidade baseada em interesses e Serviços de reconhecimento de voz.'
'other.webos' = 'LG (webOS): Configurações > Todas as configurações > Geral > Sistema > Configurações adicionais: desligue Live Plus e Promoção da tela inicial. Em Contratos do usuário, retire Informações de visualização, Informações de voz e Publicidade baseada em interesses.'
'other.roku' = 'Roku: Configurações > Privacidade > Experiência Smart TV: desligue "Usar informações das entradas de TV". Configurações > Privacidade > Publicidade: ative "Limitar rastreamento de anúncios".'
'other.vidaa' = 'Hisense (VIDAA): Configurações > Sistema / Suporte > Privacidade: desligue informações de visualização (conteúdo inteligente / ACR) e personalização de anúncios.'
'other.router' = 'Melhor bloqueador de anúncios para essas TVs: configure no roteador um DNS bloqueador como o AdGuard DNS (94.140.14.14 e 94.140.15.15), ou use Pi-hole / AdGuard Home. Isso bloqueia anúncios e rastreamento em todos os aparelhos da casa.'
'other.android' = 'Se o seu televisor na verdade roda Android TV / Google TV, YaOS, Salute TV ou Fire OS, escolha esse tipo - tudo no ATools funciona.'
'help.phone.1' = 'Configurações > Sobre o telefone: toque 7 vezes em "Número da versão" até dizer que você é desenvolvedor (Xiaomi: "Versão MIUI" / "Versão do SO"; Samsung: Sobre o telefone > Informações do software > Número de compilação).'
'help.phone.2' = 'Configurações > Sistema > Opções do desenvolvedor (Xiaomi: Configurações adicionais > Opções do desenvolvedor): ative "Depuração USB". A Xiaomi também exige "Depuração USB (configurações de segurança)" e "Instalar via USB" para instalar apps (precisam de conta Mi e chip SIM).'
'help.phone.3' = 'Conecte o celular por cabo USB (escolha "Transferência de arquivos" se perguntar) e use a opção [4] USB. Ou use a "Depuração sem fio" (Android 11+) com a opção [3] - celular e PC no mesmo Wi-Fi.'
'help.phone.4' = 'Aceite "Permitir depuração USB?" no celular e marque "Sempre permitir deste computador".'
'help.phone.5' = 'Se o Windows não vê o celular: tente outro cabo / porta USB; Samsung pode precisar do driver USB Samsung, outras marcas do driver USB do Google.'
'help.yaos.1' = 'Configurações > Dispositivo > Sobre (os nomes variam): pressione OK 7 vezes no número da versão para liberar as opções do desenvolvedor, depois ative "Depuração USB" / "ADB".'
'help.yaos.2' = 'Em firmwares 2025+ o botão costuma faltar. Muitas TVs YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) usam placas CVTE com menu de engenharia: com um controle IR com botão Menu, segure Menu cerca de 1 s, solte, pressione Esquerda Cima Esquerda Cima, depois Voltar (outros códigos: Menu 1 1 4 7, ou Fonte 2 5 8 0). Depois DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'PERIGO: não mexa em mais nada no menu de engenharia - Panel Type, LVDS, Shipping / Board Init e Aging mode podem estragar a imagem permanentemente.'
'help.yaos.4' = 'Depois de ativar o ADB, tire a TV da tomada por cerca de 10 segundos. TVs compradas por assinatura / a prazo bloqueiam a instalação de apps até a quitação.'
'help.yaos.5' = 'Encontre o IP da TV nas configurações de rede ou no roteador e conecte com [1] ou [2]. Nota: o YaOS grava apps desativados com atraso - use o Reiniciar do ATools (ele espera) em vez de tirar da tomada.'
'help.salute.1' = 'StarOS 1.71+: copie o ID do dispositivo em Configurações > Sobre, entre em developers.sber.ru/studio com o mesmo Sber ID, adicione o dispositivo em "Meus dispositivos", ative o ADB ali e reinicie a TV.'
'help.salute.2' = 'SberBox / StarOS em Android 13: toque 7 vezes no número da versão e ative a depuração por Wi-Fi. A porta 5555 fecha a cada reinício - reative toda vez.'
'help.salute.3' = 'A tela inicial do Salute TV nunca deve ser desativada (loop de recuperação infinito). O ATools a substitui apenas pelo serviço de botão Home de um launcher.'
'help.fire.1' = 'Configurações > Meu Fire TV > Sobre: pressione OK 7 vezes no nome do dispositivo até dizer que você é desenvolvedor.'
'help.fire.2' = 'Configurações > Meu Fire TV > Opções do desenvolvedor: ative "Depuração ADB".'
'help.fire.3' = 'Endereço IP: Configurações > Meu Fire TV > Sobre > Rede. O Fire OS não permite desativar a tela inicial da Amazon; o ATools usa o serviço de botão Home de um launcher.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Configurações > Senhas e segurança > Autorização e revogação: revogue "msa". Configurações > Senhas e segurança > Privacidade > Serviços de anúncios: desligue anúncios personalizados. Em Gerenciador de arquivos, Segurança, Música, Vídeo, Temas, Downloads e Limpeza, abra as configurações de cada um e desligue "Receber recomendações".'
'privp.samsung' = 'Samsung: Configurações > Privacidade > Serviço de personalização: desligado. Configurações > Privacidade > Outras configurações de privacidade > Anúncios: exclua o ID de publicidade. Toque longo na tela inicial > deslize para a direita: desligue o Samsung Free. Desligue notificações de marketing na Galaxy Store e nos apps Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: desligue "Receber recomendações" / "Recomendações de conteúdo" nas configurações de Gerenciador de arquivos, Música, Vídeo, Loja de temas, App Market e navegador; Configurações > Privacidade > Anúncios: desligado.'
'privp.vivo' = 'Vivo: desligue as recomendações no i Manager, V-Appstore e nas configurações do navegador; Configurações > Segurança e privacidade > Anúncios: desligado.'
'privp.transsion' = 'Tecno / Infinix / itel: desligue notificações e recomendações no Phone Master, Palm Store e Phoenix. A telemetria do sistema Transsion vai para *.shalltry.com e *.transsion-os.com - bloqueie esses domínios com o RethinkDNS (lista de bloqueio personalizada).'
'privp.general' = 'Todos os celulares: Configurações > Google > Anúncios: exclua o ID de publicidade. Ative o DNS privado bloqueador (Ajustes > 1) - ele remove a maioria dos anúncios em apps do sistema que não podem ser desinstalados. Para um app que precisa ficar mas mostra anúncios, bloqueie a internet dele com o firewall do RethinkDNS (Instalar apps úteis).'
'uad.loading' = 'Atualizando a lista comunitária de limpeza (Universal Android Debloater, cerca de 3 MB)...'
'uad.failed' = 'Não foi possível obter a lista comunitária - continuando com as listas do ATools.'
'uad.count' = 'Lista comunitária: {0} pacotes conhecidos.'
'scan.uadcat' = 'Lista comunitária'
'scan.uadsum' = 'Lista comunitária: mais {0} apps instalados estão marcados como "remoção recomendada", {1} como "avançado".'
'scan.uadreview' = 'Revisar agora os {0} apps "recomendados" da lista comunitária?'
'scan.uadadv' = 'Revisar também os {0} "avançados" (geralmente seguros, mas podem remover recursos que você usa)?'
'lbl.repl' = 'Substituto (em Instalar apps úteis):'
'list.factory' = 'Menu de serviço / fábrica - nunca abra (pode alterar configurações de fábrica ou quebrar entradas).'
'home.notallowed' = 'Neste sistema a tela inicial original não deve ser desativada (risco de loop de recuperação / inicialização). O novo launcher assume o botão Home pelo seu serviço de acessibilidade.'
'home.wifiowner' = 'As redes Wi-Fi salvas pertencem a {0} - desativá-lo as apagaria. Cancelado.'
'reboot.sync' = 'Aguardando 15 segundos para o Android gravar as alterações antes de reiniciar...'
'dns.tvnote' = 'Em algumas TVs (principalmente YaOS / Salute TV e alguns apps de streaming) o DNS privado quebra serviços - se algo parar de funcionar, escolha Desligado.'
'cat.adblock' = 'Bloqueio de anúncios'
'cat.replace' = 'Substitutos sem anúncios de apps do sistema'
'restore.thisdev' = 'este dispositivo'
'restore.showall' = 'Mostrar backups de todos os dispositivos'
'restore.nonefordev' = 'Ainda não há backups deste dispositivo - mostrando backups de todos os dispositivos (só os apps presentes neste dispositivo são reativados).'
'main.mic' = 'Microfone: quais apps podem ouvir, ligar / desligar'
'mic.title' = 'Microfone'
'mic.explain' = 'Cada app abaixo pediu ao Android permissão para usar o microfone. ON = pode gravar quando roda; OFF mostra por que não pode. As alterações são registradas e podem ser desfeitas (menu principal 9).'
'mic.tvnote' = 'Na maioria dos televisores o microfone fica no controle remoto: o botão de voz envia o som ao app de assistente de voz (marcado abaixo). Bloquear esse app desliga a busca por voz.'
'mic.reading' = 'Verificando o acesso ao microfone...'
'mic.sys.on' = 'Chave de microfone do sistema: ON'
'mic.sys.off' = 'Chave de microfone do sistema: OFF - nenhum app pode gravar'
'mic.sys.turnoff' = 'Desligar a chave de microfone do sistema (bloqueia todos os apps de uma vez)'
'mic.sys.turnon' = 'Ligar a chave de microfone do sistema'
'mic.summary' = '{0} app(s) podem usar o microfone, {1} não.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (app desativado)'
'mic.off.revoked' = 'OFF (permissão removida)'
'mic.off.blocked' = 'OFF (bloqueado)'
'mic.main' = 'assistente de voz'
'mic.lastused' = 'último uso há {0}'
'mic.inuse' = 'USANDO O MICROFONE AGORA'
'mic.none' = 'Nenhum app instalado pede o microfone.'
'mic.prompt' = 'Número do app para detalhes, ou uma letra'
'mic.allon' = 'Permitir de novo o microfone para todos os apps bloqueados (reativa assistentes de voz desativados)'
'mic.alloff' = 'Bloquear o microfone para todos os apps exceto os essenciais (chamadas, Bluetooth)'
'mic.allow' = 'Permitir o microfone'
'mic.block' = 'Bloquear o microfone (o app continua funcionando, só não pode gravar)'
'mic.allowed' = 'Microfone permitido: {0}'
'mic.blocked' = 'Microfone bloqueado: {0}'
'mic.failed' = 'O dispositivo não aceitou a alteração para {0}.'
'mic.essential' = 'Necessário para chamadas / fones Bluetooth - mantido como está.'
'mic.perm' = 'Permissão: {0}'
'mic.op' = 'Bloqueio (app-ops): {0}'
'mic.granted' = 'concedida'
'mic.notgranted' = 'não concedida'
'mic.sys.failed' = 'O dispositivo não aceitou a alteração (este modelo pode não ter a chave de microfone do sistema).'
'mic.done' = 'Feito: {0} app(s) alterado(s).'
'inst.tvbro.tip' = 'TV Bro: o bloqueio de anúncios vem ligado (Configurações > Bloqueio de anúncios: listas de filtros, ligar / desligar). Ele se atualiza sozinho pela página do GitHub - sem Play Store.'
'main.wake' = 'Por que o televisor ligou sozinho? (verificação de ligamento)'
'main.remote' = 'Controle remoto e digitação pelo teclado do PC'
'main.net' = 'Uso da Internet: quais apps enviam e recebem dados'
'main.bg' = 'Atividade em segundo plano: impedir apps de rodar quando não usados'
'main.perms' = 'Permissões: câmera, localização, contatos, arquivos, sobreposições...'
'wake.title' = 'Verificação de ligamento: por que o televisor ligou?'
'wake.reading' = 'Lendo os registros de energia, HDMI-CEC e eventos do televisor...'
'wake.uptime' = 'Ligado há {0} desde a última inicialização. Motivo da inicialização: {1}'
'wake.recentboot' = 'O televisor reiniciou há {0} - um reinício (por exemplo, uma atualização noturna) pode parecer que ligou sozinho.'
'wake.power' = 'Serviço de energia do Android:'
'wake.reason.hdmi' = 'O último ligamento veio do HDMI-CEC: um aparelho conectado pediu para o televisor ligar.'
'wake.reason.button' = 'O último ligamento veio de um botão (controle ou televisor).'
'wake.reason.app' = 'O último ligamento foi pedido por um app ou serviço do sistema (transmissão, Google Home, timer...).'
'wake.cec' = 'Comandos HDMI-CEC "ligar" recebidos de aparelhos conectados:'
'wake.cec.none' = 'Nenhum comando HDMI-CEC "ligar" no registro recente do televisor.'
'wake.cec.from' = '{0} comando(s) de ligar de: {1}'
'wake.dev.play' = 'um reprodutor (PC, console, TV box)'
'wake.dev.rec' = 'um gravador'
'wake.dev.tuner' = 'um decodificador / sintonizador'
'wake.dev.audio' = 'uma soundbar / receiver AV'
'wake.dev.other' = 'outro aparelho HDMI'
'wake.screen' = 'Eventos recentes de tela ligada / desligada:'
'wake.screen.none' = 'O registro de eventos não tem tela ligada / desligada (só guarda as últimas horas).'
'wake.alarms' = 'Apps que mais acordam o processador do televisor (desde a inicialização):'
'wake.tips' = 'Outras causas comuns: transmissão ou "Assistir na TV" de um celular da casa (o Chromecast integrado pode acordar o televisor), rotinas do Google Home, o timer de ligar do televisor, espera em rede ("ligar via Wi-Fi / LAN" nas configurações de energia) e atualizações instaladas à noite.'
'wake.opt.cec' = 'Configurações HDMI-CEC (impedir que aparelhos liguem o televisor)'
'wake.opt.bg' = 'Restringir a atividade em segundo plano dos apps'
'remote.title' = 'Controle remoto'
'remote.help' = 'Setas = mover, Enter = OK, Esc / Backspace = Voltar, Home ou H = Início, + / - = volume, M = mudo, Espaço ou P = reproduzir / pausar, I = informações, S = configurações, T = digitar texto, Delete = apagar um caractere, Q = sair.'
'remote.typeprompt' = 'Texto para digitar no televisor (Enter = enviar, vazio = cancelar)'
'remote.ascii' = 'A entrada de texto do televisor só aceita letras latinas, dígitos e símbolos - os outros caracteres foram ignorados.'
'remote.sent' = '{0} caractere(s) digitado(s).'
'net.title' = 'Uso da Internet por app'
'net.reading' = 'Lendo as estatísticas de rede...'
'net.none' = 'Este dispositivo não fornece estatísticas de rede por app.'
'net.since' = 'Dados desde {0}. Download (v) / upload (^) por app, todas as redes:'
'net.explain' = 'Apps de streaming baixam muito - isso é normal. Uploads de apps que você nunca usa, ou de apps sinalizados (amarelo), costumam ser telemetria ou anúncios.'
'net.total' = 'Total: {0} recebidos, {1} enviados.'
'net.prompt' = 'Número do app para ações, ou uma letra'
'net.uid' = 'usuário do sistema {0}'
'bg.title' = 'Atividade em segundo plano'
'bg.explain' = 'Apps restritos não podem rodar serviços ou tarefas em segundo plano nem iniciar sozinhos; funcionam normalmente quando você os abre. Útil para apps de fábrica que não podem ser desativados. Registrado - desfaça com o menu principal 9.'
'bg.reading' = 'Lendo as configurações de segundo plano...'
'bg.restricted' = 'RESTRITO'
'bg.normal' = 'normal'
'bg.none' = 'Nenhum app sugerido - use S para encontrar qualquer app.'
'bg.restrictall' = 'Restringir todos os apps sugeridos'
'bg.unrestrictall' = 'Remover todas as restrições de segundo plano'
'bg.search' = 'Encontrar qualquer app instalado'
'bg.searchprompt' = 'Parte do nome do pacote'
'bg.nomatch' = 'Nenhum app instalado corresponde.'
'bg.done.on' = 'Segundo plano restrito: {0}'
'bg.done.off' = 'Segundo plano permitido: {0}'
'bg.failed' = 'O dispositivo não aceitou a alteração para {0}.'
'bg.skip' = '{0}: ignorado (tela inicial, teclado, assistente de voz, instalado pelo ATools ou essencial).'
'bg.count' = '{0} app(s) alterado(s).'
'perm.title' = 'Permissões'
'perm.explain' = 'Quais apps podem usar recursos sensíveis. Escolha um grupo para ver seus apps. Bloquear remove a permissão e também a bloqueia no app-ops, para que o app não a recupere facilmente. Registrado - desfaça com o menu principal 9.'
'perm.reading' = 'Lendo permissões...'
'perm.g.camera' = 'Câmera'
'perm.g.location' = 'Localização'
'perm.g.contacts' = 'Contatos'
'perm.g.files' = 'Fotos, vídeos e arquivos'
'perm.g.overlay' = 'Sobrepor a outros apps'
'perm.g.install' = 'Instalar outros apps'
'perm.g.sms' = 'Mensagens SMS'
'perm.g.calls' = 'Registro de chamadas'
'perm.g.phone' = 'Identidade do telefone (IMEI, número)'
'perm.g.mic' = 'Microfone (abre a tela Microfone)'
'perm.count' = '{0} com acesso, {1} sem acesso'
'perm.access' = 'ACESSO'
'perm.blocked' = 'sem acesso'
'perm.none' = 'Nenhum app instalado pede isso.'
'perm.allow' = 'Permitir'
'perm.block' = 'Bloquear'
'perm.allowed' = 'Permitido: {0}'
'perm.blockdone' = 'Bloqueado: {0}'
'perm.blockall' = 'Bloquear para todos os apps da lista exceto os essenciais'
'mic.rec' = 'Reconhecimento de voz: qual app transforma voz em texto'
'mic.rec.title' = 'Reconhecimento de voz'
'mic.rec.explain' = 'Apps como o SmartTube enviam sua voz a este app para virar texto. O reconhecedor do Google pode precisar do Google TV Home; um offline como o FUTO Voice Input funciona sem ele. Registrado - desfaça com o menu principal 9.'
'mic.rec.current' = 'Reconhecedor de voz atual: {0}'
'mic.rec.none' = 'Nenhum reconhecedor de voz encontrado neste dispositivo.'
'mic.rec.done' = 'Reconhecedor de voz definido: {0}.'
'inst.futo.tip' = 'FUTO Voice Input: abra-o uma vez no dispositivo para concluir a configuração e baixar o modelo de voz. Depois escolha-o em Microfone > V (reconhecimento de voz). Se o Android perguntar qual app usar para entrada de voz, escolha FUTO Voice Input. Se ele não ouvir nada, o televisor não repassa o microfone do controle a ele - volte ao Google no mesmo lugar.'
'main.open' = 'Abrir um app no televisor'
'open.title' = 'Abrir um app'
'open.prompt' = 'Número do app para abrir, ou texto para filtrar a lista (Enter = voltar)'
'open.filter' = 'Filtro: "{0}" ({1} apps)'
'open.none' = 'Nenhum app corresponde.'
'con.exit' = 'Para voltar ao menu principal: digite exit, ou pressione Esc com a linha vazia, ou Ctrl+C. Setas para cima / baixo = comandos anteriores.'
}


$Script:Strings['th'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Y/n]'
'yn.no' = '[y/N]'
'yn.invalid' = 'ตอบ y (ใช่) หรือ n (ไม่)'
'key.invalid' = 'เลือกจาก:'
'pause' = 'กด Enter เพื่อดำเนินการต่อ'
'choice' = 'ตัวเลือกของคุณ'
'back' = 'กลับ'
'cancelled' = 'ยกเลิกแล้ว'
'invalid.number' = 'หมายเลขไม่ถูกต้อง'
'continue.anyway' = 'ดำเนินการต่อหรือไม่?'
'installed' = 'ติดตั้งแล้ว'
'downloading' = 'กำลังดาวน์โหลด...'
'download.failed' = 'ดาวน์โหลดล้มเหลว:'
'report.saved' = 'บันทึกไว้ที่: {0}'
'log.fail' = 'เขียนบันทึกการเปลี่ยนแปลงไม่ได้'
'tv.refused' = 'ทีวีปฏิเสธ:'
'bye' = 'ตัดการเชื่อมต่อแล้ว เพื่อความปลอดภัย คุณปิด "การแก้ไขข้อบกพร่อง USB" บนทีวีได้อีกครั้ง (การตั้งค่า > ระบบ > ตัวเลือกสำหรับนักพัฒนาซอฟต์แวร์)'
'start.reconnect' = 'กำลังเชื่อมต่อทีวีเครื่องล่าสุดอีกครั้ง ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB คือเครื่องมือทางการของ Google สำหรับสื่อสารกับอุปกรณ์ Android เป็นโฟลเดอร์พกพา (ประมาณ 7 MB) ที่แตกไฟล์ไว้ข้างโปรแกรมนี้ - ไม่มีการติดตั้งสิ่งใดใน Windows การดาวน์โหลดถือว่าคุณยอมรับสัญญาอนุญาต Platform-Tools ของ Google'
'adb.download' = 'ดาวน์โหลดเลยหรือไม่?'
'adb.needed' = 'การดำเนินการนี้ต้องใช้ ADB'
'adb.notfound' = 'ไม่พบ adb.exe หลังแตกไฟล์'
'adb.ready' = 'ADB พร้อมแล้ว'
'adb.sigok' = 'ลายเซ็นของ adb.exe ถูกต้อง ({0})'
'adb.signo' = 'ตรวจสอบลายเซ็นของ adb.exe ไม่ได้ ({0})'
'find.nolan' = 'ไม่พบอะแดปเตอร์เครือข่ายในบ้าน (มีแต่ VPN / เสมือน) โปรดพิมพ์ที่อยู่ IP ของทีวี'
'find.scanning' = 'กำลังค้นหาอุปกรณ์ Android ใน {0} ...'
'find.none' = 'ไม่พบทีวี ตรวจสอบว่าเปิด "การแก้ไขข้อบกพร่อง USB" และทีวีอยู่ในเครือข่ายเดียวกัน หรือพิมพ์ที่อยู่ IP'
'find.found' = 'พบ:'
'find.pick' = 'หมายเลขที่จะเชื่อมต่อ (Enter = 1)'
'conn.title' = 'เชื่อมต่อกับทีวี'
'conn.last' = 'เชื่อมต่อทีวีเครื่องล่าสุด ({0})'
'conn.search' = 'ค้นหาในเครือข่ายของฉันอัตโนมัติ'
'conn.typeip' = 'พิมพ์ที่อยู่ IP ของทีวี'
'conn.pair' = 'จับคู่ด้วยรหัส ("การแก้ไขข้อบกพร่องผ่าน Wi-Fi", เฟิร์มแวร์ใหม่)'
'conn.usb' = 'อุปกรณ์ที่เสียบสาย USB'
'conn.help' = 'จะเปิดการแก้ไขข้อบกพร่องบนทีวีได้อย่างไร?'
'conn.ipprompt' = 'ที่อยู่ IP (เช่น 192.168.1.23 หรือ 192.168.1.23:5555)'
'conn.connecting' = 'กำลังเชื่อมต่อ {0} ...'
'conn.unreachable' = 'เชื่อมต่อทีวีที่ที่อยู่นั้นไม่ได้'
'conn.unreachable.hint' = 'ตรวจสอบ IP ว่าทีวีเปิดอยู่และเปิดการแก้ไขข้อบกพร่องแล้ว "การแก้ไขข้อบกพร่องผ่าน Wi-Fi" ใช้พอร์ตอื่น - ใช้การค้นหาหรือการจับคู่'
'conn.lookattv' = 'ดูที่ทีวี: ควรมีหน้าต่าง "อนุญาตการแก้ไขข้อบกพร่อง USB หรือไม่" ปรากฏขึ้น'
'conn.allow' = 'ทำเครื่องหมาย "อนุญาตจากคอมพิวเตอร์เครื่องนี้เสมอ" แล้วเลือกอนุญาต รอสูงสุด 2 นาที...'
'conn.notauth' = 'ทีวีไม่ได้อนุญาต PC เครื่องนี้'
'conn.notauth.hint' = 'ถ้าไม่มีหน้าต่างปรากฏ ให้ปิดแล้วเปิดการแก้ไขข้อบกพร่องบนทีวีใหม่และลองอีกครั้ง'
'conn.ok' = 'เชื่อมต่อกับ {0} แล้ว'
'conn.lost' = 'การเชื่อมต่อกับทีวีหลุด - กำลังเชื่อมต่อใหม่...'
'usb.none' = 'ไม่พบอุปกรณ์ USB'
'pair.explain' = 'บนทีวี: ตัวเลือกสำหรับนักพัฒนาซอฟต์แวร์ > การแก้ไขข้อบกพร่องผ่าน Wi-Fi > "จับคู่อุปกรณ์ด้วยรหัสการจับคู่" จะแสดง IP:พอร์ต และรหัส 6 หลัก'
'pair.hostport' = 'IP:พอร์ต ที่แสดงในหน้าต่างจับคู่'
'pair.code' = 'รหัส 6 หลัก'
'pair.ok' = 'จับคู่แล้ว'
'pair.next' = 'ตอนนี้ใช้ IP:พอร์ต ที่แสดงบนหน้าจอหลักของการแก้ไขข้อบกพร่องผ่าน Wi-Fi (พอร์ตต่างกัน)'
'pair.connectport' = 'IP:พอร์ต จากหน้าจอหลักของการแก้ไขข้อบกพร่องผ่าน Wi-Fi'
'pair.fail' = 'จับคู่ล้มเหลว รหัสหมดอายุเร็ว - เปิดหน้าต่างจับคู่ใหม่แล้วลองอีกครั้ง'
'help.title' = 'เปิดการแก้ไขข้อบกพร่อง (ครั้งเดียว)'
'help.1' = '1. การตั้งค่า > ระบบ > เกี่ยวกับ (หรือ ค่ากำหนดของอุปกรณ์ > เกี่ยวกับ) กด OK ที่ "บิลด์" / "บิลด์ Android TV OS" 7 ครั้งจนแจ้งว่าคุณเป็นนักพัฒนา'
'help.2' = '2. การตั้งค่า > ระบบ > ตัวเลือกสำหรับนักพัฒนาซอฟต์แวร์: เปิด "การแก้ไขข้อบกพร่อง USB" ในทีวีหลายรุ่นสิ่งนี้จะอนุญาตการเชื่อมต่อเครือข่ายผ่านพอร์ต 5555 ด้วย'
'help.3' = '3. ถ้ามี "การแก้ไขข้อบกพร่องผ่าน Wi-Fi" แทน ให้เปิดและใช้ตัวเลือกจับคู่'
'help.4' = '4. IP ของทีวี: การตั้งค่า > เครือข่ายและอินเทอร์เน็ต > เครือข่ายของคุณ ถ้าเปิดการตั้งค่าไม่ได้ ให้ดูรายการอุปกรณ์ในเราเตอร์'
'help.5' = '5. PC และทีวีต้องอยู่ในเครือข่ายบ้านเดียวกัน แอป VPN บน PC อาจบล็อกการเชื่อมต่อภายใน - อนุญาตการเข้าถึง LAN หรือหยุดชั่วคราว'
'help.6' = '6. เมื่อเชื่อมต่อครั้งแรก ทีวีจะแสดง "อนุญาตการแก้ไขข้อบกพร่อง USB หรือไม่": ทำเครื่องหมาย "อนุญาตเสมอ" แล้วเลือกอนุญาต'
'help.7' = 'เมื่อเสร็จแล้วคุณปิดการแก้ไขข้อบกพร่องได้อีกครั้ง - ปลอดภัยที่สุด'
'main.connected' = 'เชื่อมต่อแล้ว: {0}  ({1})  Android {2}'
'main.notconnected' = 'ยังไม่ได้เชื่อมต่อทีวี - เลือก [1] หรือเลือกการทำงานใดก็ได้แล้วโปรแกรมจะถาม'
'main.connect' = 'เชื่อมต่อทีวี / เปลี่ยนทีวี'
'main.scan' = 'สแกนหาแอดแวร์ มัลแวร์ และแอปขยะ'
'main.list' = 'แอปที่ติดตั้ง - รายการทั้งหมดพร้อมคำอธิบาย (จัดการแอป)'
'main.install' = 'ติดตั้งแอปที่มีประโยชน์ (PC นี้ดาวน์โหลดให้ ไม่ต้องใช้ Play Store)'
'main.apk' = 'ติดตั้งไฟล์ APK / APKS / XAPK จาก PC นี้'
'main.home' = 'หน้าจอหลัก: เปลี่ยนลอนเชอร์ / ปิดลอนเชอร์เดิม'
'main.tweaks' = 'ปรับแต่ง: DNS บล็อกโฆษณา, การเปิดผ่าน HDMI-CEC, แอนิเมชัน, แคช'
'main.backup' = 'สำรองสถานะแอปและการตั้งค่า'
'main.undo' = 'เลิกทำการเปลี่ยนแปลงที่โปรแกรมนี้ทำ'
'main.restore' = 'กู้คืนสถานะแอปจากข้อมูลสำรอง'
'main.console' = 'คอนโซลคำสั่ง ADB (ขั้นสูง)'
'main.emergency' = 'ฉุกเฉิน: ไม่มีหน้าจอหลัก / เปิดการตั้งค่าไม่ได้'
'main.reboot' = 'รีสตาร์ททีวี'
'main.lang' = 'ภาษา'
'main.quit' = 'ออก'
'reboot.confirm' = 'รีสตาร์ททีวีเลยหรือไม่?'
'reboot.done' = 'ทีวีกำลังรีสตาร์ท รอประมาณหนึ่งนาทีก่อนทำขั้นตอนถัดไป'
'state.enabled' = 'เปิด'
'state.disabled' = 'ปิดใช้งาน'
'state.removed' = 'ลบสำหรับผู้ใช้'
'state.absent' = 'ไม่ได้ติดตั้ง'
'src.preinstalled' = 'ติดตั้งมาจากโรงงาน'
'lbl.package' = 'แพ็กเกจ'
'lbl.type' = 'ประเภท'
'lbl.risk' = 'ความเสี่ยง'
'lbl.state' = 'สถานะ'
'lbl.source' = 'แหล่งที่มา'
'lbl.version' = 'เวอร์ชัน'
'lbl.whatitis' = 'คืออะไร:'
'lbl.youlose' = 'สิ่งที่จะเสีย:'
'act.disable' = 'ปิดใช้งาน'
'act.enable' = 'เปิดใช้งาน'
'act.remove' = 'ลบสำหรับผู้ใช้ (ย้อนกลับได้)'
'act.uninstall' = 'ถอนการติดตั้งทั้งหมด'
'act.restore' = 'ติดตั้งใหม่ (สำเนาโรงงาน)'
'act.skip' = 'ข้าม'
'act.stop' = 'หยุด'
'act.open' = 'เปิดบนทีวี'
'act.forcestop' = 'บังคับหยุดเดี๋ยวนี้'
'act.settings' = 'เปิดหน้าการตั้งค่าของแอปบนทีวี'
'act.cleardata' = 'ล้างข้อมูลทั้งหมด (ย้อนกลับไม่ได้)'
'app.disabled' = 'ปิดใช้งานแล้ว (เลิกทำ: เมนูหลัก 9)'
'app.enabled' = 'เปิดใช้งานแล้ว'
'app.removed' = 'ลบสำหรับผู้ใช้นี้แล้ว (เลิกทำ: เมนูหลัก 9)'
'app.restored' = 'ติดตั้งใหม่แล้ว'
'app.uninstalled' = 'ถอนการติดตั้งแล้ว'
'app.tryremove' = 'ลอง "ลบสำหรับผู้ใช้" แทนไหม (ย้อนกลับได้เช่นกัน)?'
'app.backupapk' = 'เก็บสำเนา APK ก่อนไหม (เพื่อให้เลิกทำติดตั้งกลับได้)?'
'app.nolaunch' = 'แอปนี้ไม่มีหน้าจอให้เปิดบนทีวี'
'app.opened' = 'เปิดบนทีวีแล้ว'
'app.stopped' = 'หยุดแล้ว'
'app.settingsopen' = 'หน้าการตั้งค่าเปิดอยู่บนทีวี'
'app.clearwarn' = 'การกระทำนี้ลบข้อมูล การเข้าสู่ระบบ และการตั้งค่าของแอปถาวร ย้อนกลับไม่ได้'
'app.cleared' = 'ล้างข้อมูลแล้ว'
'home.iscurrent' = 'แอปนี้คือหน้าจอหลักปัจจุบัน ถ้าปิดโดยไม่มีหน้าจอหลักอื่น ทีวีจะไม่มีหน้าจอหลัก (แก้ด้วยตัวเลือกฉุกเฉิน)'
'backup.title' = 'สำรองข้อมูล'
'backup.explain' = 'บันทึกรายการแอปทั้งหมด (เปิด / ปิด) และการตั้งค่า Android ทั้งหมดไว้ที่ backups\<อุปกรณ์>\<วันที่และเวลา> บน PC นี้ เมนูหลัก 0 คืนแต่ละแอปกลับเป็นสถานะที่บันทึกไว้ได้'
'backup.saved' = 'บันทึก {0} แล้ว'
'backup.askapk' = 'คัดลอกไฟล์ APK ของแอปที่คุณติดตั้งเองด้วยไหม? (อาจใช้เวลา)'
'backup.apkok' = 'บันทึกไฟล์ APK {0} จาก {1} ไฟล์'
'backup.apkfail' = 'คัดลอก APK ของ {0} ไม่ได้'
'backup.done' = 'บันทึกข้อมูลสำรองไว้ที่: {0}'
'scan.title' = 'สแกนหาแอดแวร์ มัลแวร์ และแอปขยะ'
'scan.reading' = 'กำลังอ่านรายการแอป...'
'scan.noread' = 'อ่านรายการแอปไม่ได้'
'scan.checksec' = 'กำลังตรวจความปลอดภัย...'
'scan.summary' = 'แอป: {0}  แอดแวร์ / แอปขยะที่รู้จัก: {1}  ข้อสังเกตด้านความปลอดภัย: {2}  ชื่อที่น่าสงสัย: {3}'
'scan.sechead' = 'การตรวจความปลอดภัย:'
'scan.secfinding' = 'ข้อสังเกตด้านความปลอดภัย'
'scan.unrecognised' = 'ไม่รู้จัก'
'scan.unrec.info' = 'ไม่อยู่ในรายการของโปรแกรมนี้ ชื่อบ่งบอกถึงโฆษณา การติดตาม หรือการแนะนำ - ปิดเฉพาะเมื่อแน่ใจ'
'scan.unrec.lose' = 'ไม่ทราบ - อาจไม่มีอะไร หรืออาจเป็นฟีเจอร์ของผู้ผลิต'
'scan.nothing' = 'ไม่มีรายการที่เปิดอยู่ให้จัดการแล้ว'
'scan.review' = 'ตรวจทาน {0} รายการที่เปิดอยู่ทีละรายการเลยไหม?'
'scan.keys' = 'D = ปิดใช้งาน (แนะนำ; ยังอยู่ในเครื่องแต่ไม่ทำงาน), R = ลบสำหรับผู้ใช้ (ย้อนกลับได้), U = ถอนการติดตั้งทั้งหมด (แอปที่คุณติดตั้งเอง), Enter = ข้าม, Q = หยุด'
'scan.notfactory' = 'ติดตั้งแยกต่างหาก - ไม่ใช่ซอฟต์แวร์จากโรงงาน'
'scan.done' = 'ตรวจทานเสร็จแล้ว'
'scan.updatenote' = 'การอัปเดตเฟิร์มแวร์ครั้งใหญ่บางครั้งเปิดแอปที่ปิดไว้กลับมา - สแกนอีกครั้งหลังอัปเดต'
'sec.fakesys' = '{0}: ตั้งชื่อเหมือนส่วนประกอบระบบ Android / Google แต่ติดตั้งแยก - การปลอมตัวแบบทั่วไปของมัลแวร์'
'sec.access' = '{0} มีสิทธิ์การช่วยเหลือพิเศษ: อ่านทุกอย่างบนหน้าจอและกดปุ่มได้ ไม่เป็นไรถ้าเป็นลอนเชอร์ / แอปกำหนดปุ่มที่คุณเลือกเอง'
'sec.notif' = '{0} อ่านการแจ้งเตือนทั้งหมดได้'
'sec.admin' = '{0} เป็นผู้ดูแลอุปกรณ์ (ล็อกอุปกรณ์และขัดขวางการถอนการติดตั้งได้)'
'sec.overlay' = '{0} แสดงทับแอปอื่นได้ (วิธีทั่วไปในการแสดงโฆษณาป๊อปอัป)'
'sec.installer' = '{0} ได้รับอนุญาตให้ติดตั้งแอปอื่น'
'sec.sideload' = '{0} ติดตั้งจากนอกร้านค้าแอป'
'sec.vo1d' = 'พบไฟล์ของมัลแวร์กล่องทีวี Android.Vo1d ในพาร์ติชันระบบ การปิดแอปไม่สามารถลบได้ - ให้แฟลชเฟิร์มแวร์ทางการของผู้ผลิต'
'sec.root' = 'อุปกรณ์ถูกรูท (มี "su") ไม่เป็นไรเฉพาะเมื่อคุณทำเอง'
'list.title' = 'แอปที่ติดตั้ง'
'list.reading' = 'กำลังอ่านแอปที่ติดตั้งทั้งหมด (ไม่กี่วินาที)...'
'list.legend' = 'ON / OFF / DEL = สถานะ  SYS = แอปโรงงาน, SYS+ = แอปโรงงานที่อัปเดต, USER = ติดตั้งภายหลัง  เหลือง = แอดแวร์/แอปขยะ, แดง = น่าสงสัย'
'list.status' = 'แสดง {0} จาก {1} แอป ({2}) มีคำอธิบาย {3} แอป'
'list.textfilter' = 'ตัวกรองข้อความ: "{0}"'
'list.f.USER' = 'ที่คุณติดตั้ง + ที่ถูกตั้งธง'
'list.f.ALL' = 'แอปทั้งหมด'
'list.f.SYS' = 'แอปโรงงาน'
'list.f.OFF' = 'ปิดใช้งาน / ลบแล้ว'
'list.find' = 'ค้นหาข้อความ'
'list.export' = 'ส่งออกเป็น CSV'
'list.refresh' = 'รีเฟรช'
'list.prompt' = 'หมายเลขแอปเพื่อดูรายละเอียด/การทำงาน หรือตัวอักษร'
'list.findprompt' = 'ข้อความที่ค้นหา (Enter = ล้าง)'
'list.nodesc' = 'ไม่มีคำอธิบายสำหรับแพ็กเกจนี้'
'list.essential' = 'นี่คือส่วนประกอบระบบสำคัญ การเปลี่ยนแปลงอาจทำให้อุปกรณ์เสียได้'
'cat.launchers' = 'หน้าจอหลัก (ลอนเชอร์)'
'cat.vpn' = 'VPN / พร็อกซี'
'cat.browsers' = 'เบราว์เซอร์'
'cat.media' = 'วิดีโอและสื่อ'
'cat.tools' = 'เครื่องมือ'
'inst.title' = 'ติดตั้งแอปที่มีประโยชน์'
'inst.explain' = 'PC นี้ดาวน์โหลดแต่ละแอปจากแหล่งทางการ (GitHub ของผู้พัฒนา, F-Droid หรือเว็บไซต์ทางการ) และติดตั้งลงอุปกรณ์โดยตรง ไม่ต้องใช้ Play Store หรือบัญชี Google แอปเหล่านี้ไม่อัปเดตผ่าน Play Store - เรียกตัวเลือกนี้อีกครั้งเพื่ออัปเดต'
'inst.prompt' = 'หมายเลขที่จะติดตั้ง (เช่น 2 หรือ 2,7,9), B = กลับ'
'inst.skiptok' = 'ข้าม "{0}"'
'inst.already' = 'ติดตั้งแล้ว ({0})'
'inst.update' = 'ดาวน์โหลดและติดตั้งเวอร์ชันล่าสุดใหม่ (อัปเดต) ไหม?'
'inst.abi' = 'ประเภทหน่วยประมวลผล: {0}'
'inst.fdroid' = 'F-Droid: เวอร์ชัน {0}'
'inst.fdroidnone' = 'F-Droid ไม่มีบิลด์สำหรับหน่วยประมวลผลนี้'
'inst.ghrelease' = 'รีลีส GitHub {0}, ไฟล์ {1}'
'inst.noapkasset' = 'รีลีส GitHub ล่าสุด ({0}) ไม่มีไฟล์ APK'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'ไม่พบไฟล์ดาวน์โหลด:'
'inst.downloading' = 'กำลังดาวน์โหลด {0}'
'inst.toosmall' = 'ไฟล์ที่ดาวน์โหลดเล็กเกินไป - ไม่ใช่แอป'
'inst.saved' = 'บันทึกแล้ว {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'กำลังติดตั้งลงอุปกรณ์...'
'inst.failed' = 'ติดตั้งล้มเหลว:'
'inst.ok' = 'ติดตั้งแล้ว: {0}'
'inst.okupdate' = 'ติดตั้งแล้ว (อัปเดตแอปที่มีอยู่)'
'inst.updatenote' = 'หากต้องการอัปเดตภายหลัง ให้เรียกตัวเลือกนี้อีกครั้ง (การตั้งค่ายังอยู่)'
'inst.opennow' = 'เปิดบนอุปกรณ์เลยไหม?'
'inst.tryplay' = 'เปิดหน้า Play Store บนอุปกรณ์แทนไหม?'
'inst.playopen' = 'หน้า Play Store เปิดอยู่บนอุปกรณ์'
'inst.e.sig' = 'มีสำเนาจากแหล่งอื่น (เช่น Play Store) ที่มีลายเซ็นต่างกันติดตั้งอยู่ ถอนการติดตั้งก่อน'
'inst.e.abi' = 'ไฟล์นี้สำหรับหน่วยประมวลผลประเภทอื่น'
'inst.e.sdk' = 'แอปต้องใช้ Android ที่ใหม่กว่าในอุปกรณ์'
'inst.e.space' = 'พื้นที่ว่างไม่พอ ลอง ปรับแต่ง > ล้างแคช หรือถอนการติดตั้งแอป'
'inst.e.downgrade' = 'มีเวอร์ชันที่ใหม่กว่าติดตั้งอยู่แล้ว'
'inst.e.parse' = 'ไฟล์ไม่ใช่แอปที่ถูกต้อง เสียหาย หรือเป็นแพ็กเกจที่ต้องติดตั้งแบบ .apks / .xapk'
'apk.title' = 'ติดตั้งไฟล์แอปจาก PC นี้'
'apk.warn' = 'ติดตั้งเฉพาะไฟล์จากเว็บไซต์ทางการหรือ GitHub ของผู้พัฒนา APK จากเว็บดาวน์โหลดทั่วไปคือแหล่งหลักของแอดแวร์ รองรับ: .apk (หนึ่งหรือหลายส่วนพร้อมกัน), แพ็กเกจ .apks และ .xapk'
'apk.dialog' = 'เลือกไฟล์แอปที่จะติดตั้ง'
'apk.typepath' = 'ไม่ได้เลือกไฟล์ในหน้าต่าง - คุณวางหรือลากไฟล์มาที่หน้าต่างนี้ก็ได้'
'apk.path' = 'เส้นทางไฟล์ (หลายไฟล์: "เส้นทาง1" "เส้นทาง2")'
'apk.notfound' = 'ไม่พบไฟล์: {0}'
'apk.apkm' = 'ไฟล์ .apkm ถูก APKMirror เข้ารหัสและติดตั้งโดยตรงไม่ได้ - ดาวน์โหลดเวอร์ชัน .apk หรือ .apks'
'apk.confirm' = 'ติดตั้งเลยไหม?'
'apk.multi' = 'หลายไฟล์ .apk: ติดตั้งรวมกันเป็นแอปแยกส่วนเดียว'
'apk.bundleparts' = 'เปิดแพ็กเกจแล้ว: กำลังติดตั้ง {0} ส่วนที่เหมาะกับอุปกรณ์นี้'
'apk.emptybundle' = 'ไม่มีไฟล์แอปในแพ็กเกจ'
'apk.bundlefail' = 'เปิดแพ็กเกจไม่ได้:'
'apk.obb' = 'คัดลอกข้อมูลเกมเพิ่มเติม (OBB) แล้ว'
'home.title' = 'หน้าจอหลัก (ลอนเชอร์)'
'home.explain' = 'เลือกหน้าจอหลักที่ไม่มีโฆษณา โปรแกรมจะดาวน์โหลดบน PC นี้ ติดตั้ง ให้ปุ่ม Home เปิดหน้าจอนี้ และ - ถ้าหน้าจอเดิมไม่ยอมปล่อยปุ่ม Home - ปิดหน้าจอเดิมได้ (ประหยัดหน่วยความจำ พร้อมตรวจความปลอดภัยอัตโนมัติ)'
'home.current' = 'หน้าจอหลักปัจจุบัน: {0}'
'home.currentmark' = 'หน้าจอหลักปัจจุบัน'
'home.nohome' = 'ตัวสำรองฉุกเฉิน - ไม่ใช่หน้าจอหลักจริง!'
'home.otherinstalled' = 'แอปหน้าจอหลักอื่นที่ติดตั้งบนทีวีนี้'
'home.stockdisabled' = 'หน้าจอหลักเดิมที่ปิดไว้: {0}'
'home.menu.disablestock' = 'ปิดหน้าจอหลักเดิมเดี๋ยวนี้ (ลอนเชอร์ปัจจุบันยังอยู่)'
'home.menu.restore' = 'เปิดหน้าจอหลักเดิมกลับมา'
'home.needother' = 'ตั้งค่าลอนเชอร์อื่นก่อน (เลือกจากรายการ)'
'home.installing' = 'กำลังติดตั้ง {0}...'
'home.notinstalled' = 'ติดตั้งลอนเชอร์ไม่ได้'
'home.openonce' = 'กำลังเปิดหนึ่งครั้งเพื่อให้ตั้งค่าเริ่มต้นเสร็จ (ยอมรับคำขอบนทีวี)...'
'home.setting' = 'กำลังตั้งเป็นหน้าจอหลักเริ่มต้น...'
'home.isdefault' = '{0} เป็นแอปหน้าจอหลักเริ่มต้นแล้ว'
'home.rejected' = 'ระบบไม่ยอมรับแอปหน้าจอหลักเริ่มต้นอื่น (ปกติใน Google TV)'
'home.testing' = 'ทดสอบ: กำลังกดปุ่ม Home ของทีวี...'
'home.works' = 'ปุ่ม Home เปิดหน้าจอหลักใหม่'
'home.stillopens' = 'ปุ่ม Home ยังเปิด: {0}'
'home.offerstock' = 'หน้าจอหลักเดิมยังติดตั้งอยู่และทำงานเบื้องหลัง การปิดจะคืนหน่วยความจำและหยุดโหลดโฆษณา / คำแนะนำของมัน'
'home.disablestock.q' = 'ปิดหน้าจอหลักเดิมด้วยไหม?'
'home.options' = 'หน้าจอหลักเดิมยึดปุ่ม Home ไว้ เลือกวิธีแก้:'
'home.opt.disable' = 'ปิดหน้าจอหลักเดิม (เชื่อถือได้ที่สุด คืนหน่วยความจำ; ตรวจอัตโนมัติ)'
'home.opt.override' = 'เก็บของเดิมไว้และให้ลอนเชอร์ใหม่ดักปุ่ม Home (บริการการช่วยเหลือพิเศษ)'
'home.opt.leave' = 'ปล่อยไว้แบบเดิม'
'home.override.on' = 'เปิดบริการปุ่ม Home แล้ว'
'home.override.projectivy' = 'ใน Projectivy: การตั้งค่า > ทั่วไป > "Override current launcher" ต้องเปิดอยู่'
'home.override.tvlauncher' = 'ในการตั้งค่า TV Launcher ให้เปิด "Home key override"'
'home.override.manual' = 'เปิดการตั้งค่าของลอนเชอร์ เปิดการดักปุ่ม Home แล้วกด Home'
'home.override.none' = '{0} ไม่มีบริการปุ่ม Home - ใช้ตัวเลือก 1'
'home.notahome' = '{0} ไม่ใช่แอปหน้าจอหลัก'
'home.nostock' = 'ไม่มีหน้าจอหลักเดิมที่เปิดอยู่'
'home.disablestock.title' = 'ปิดหน้าจอหลักเดิม'
'home.stocklist' = 'จะปิด: {0}'
'home.disablestock.warn' = 'คุณจะเสียคำแนะนำ โฆษณา และทางลัดของผู้ผลิตบนหน้าจอเดิม (ใน Google TV รวมถึงการเลือกโปรไฟล์และแท็บ "สำหรับคุณ") แอป, Play Store, อินพุต และการค้นหาด้วยเสียงยังใช้ได้ หลังจากนี้ต้องเปิดการตั้งค่าจากลอนเชอร์ใหม่'
'home.settingsvisible' = 'การตั้งค่าทีวีอยู่ในรายการแอป ลอนเชอร์ใหม่เปิดได้'
'home.settingshidden' = 'การตั้งค่าทีวีไม่อยู่ในรายการแอป ใช้ลอนเชอร์ที่มีปุ่มการตั้งค่าของตัวเอง (Projectivy มี) หรือเมนูหลัก E > เปิดการตั้งค่า'
'home.emergencynote' = 'ถ้ามีปัญหา: เมนูหลัก [E] ฉุกเฉิน จะเปิดหน้าจอหลักเดิมกลับมา'
'home.disablestock.confirm' = 'ปิดเลยไหม?'
'home.stockoff' = 'ปิดหน้าจอหลักเดิมแล้ว ({0} แอป) ลอนเชอร์ใหม่คือหน้าจอหลักของคุณ'
'home.safety' = 'ตรวจความปลอดภัยไม่ผ่าน: ลอนเชอร์ใหม่ไม่ได้เข้ามาแทน กำลังเปิดหน้าจอหลักเดิมกลับ...'
'home.restoredstock' = 'คืนหน้าจอหลักเดิมแล้ว'
'emerg.title' = 'ฉุกเฉิน - ไม่มีหน้าจอหลัก / ไม่มีการตั้งค่า'
'emerg.explain' = 'ใช้เมื่อทีวีแสดงจอดำหรือ "ไม่มีแอปหน้าจอหลัก" หรือเปิดการตั้งค่าไม่ได้ (เช่น หลังปิดลอนเชอร์เดิมด้วยตัวเอง)'
'emerg.noconn' = 'ยังไม่ได้เชื่อมต่อ หา IP ของทีวีในรายการอุปกรณ์ของเราเตอร์แล้วใช้ "พิมพ์ที่อยู่ IP ของทีวี" ถ้าใช้ "การแก้ไขข้อบกพร่องผ่าน Wi-Fi" ให้ใช้การค้นหาเครือข่าย (จะหาพอร์ตสุ่มให้) ถ้าไม่มีการเชื่อมต่อ: กดปุ่มการตั้งค่า / รูปเฟืองบนรีโมท แผงของปุ่มแหล่งสัญญาณ หรือพูดกับผู้ช่วยว่า "เปิดการตั้งค่า" แล้วไปที่ การตั้งค่า > แอป > ดูแอปทั้งหมด > แสดงแอประบบ > แอปหน้าจอหลักของคุณ > เปิดใช้'
'emerg.opt.home' = 'เปิดหน้าจอหลักเดิมกลับมาและแก้ปุ่ม Home'
'emerg.opt.settings' = 'เปิดการตั้งค่าบนหน้าจอเดี๋ยวนี้'
'emerg.opt.undoall' = 'เลิกทำการเปลี่ยนแปลงที่โปรแกรมนี้ทำ'
'emerg.enabled' = 'เปิดกลับแล้ว: {0}'
'emerg.result' = 'เปิดแอปเดิมกลับ {0} แอป หน้าจอแสดง: {1}'
'emerg.settingsopen' = 'การตั้งค่าน่าจะเปิดอยู่บนทีวีแล้ว'
'tw.title' = 'ปรับแต่ง'
'tw.dns' = 'บล็อกโฆษณาทั้งเครื่องด้วย DNS ส่วนตัว'
'tw.cec' = 'HDMI-CEC: ไม่ให้อุปกรณ์อื่นเปิดทีวี'
'tw.anim' = 'ความเร็วแอนิเมชัน (เมนูเร็วขึ้น)'
'tw.cache' = 'ล้างแคชของทุกแอป (คืนพื้นที่ ปลอดภัย)'
'tw.privacy' = 'รายการตรวจสอบความเป็นส่วนตัว'
'tw.anim.off' = 'ปิด'
'tw.anim.normal' = 'ปกติ'
'tw.anim.done' = 'เปลี่ยนการตั้งค่าแอนิเมชัน {0} จาก 3 รายการ'
'tw.cache.done' = 'ล้างแคชแอปแล้ว'
'dns.old' = 'DNS ส่วนตัวต้องใช้ Android 9 ขึ้นไป'
'dns.current' = 'ปัจจุบัน: โหมด={0}, เซิร์ฟเวอร์={1}'
'dns.explain' = 'DNS ส่วนตัวทำให้ทั้งเครื่องแปลงที่อยู่เว็บผ่านเซิร์ฟเวอร์กรองที่บล็อกโดเมนโฆษณาและการติดตาม - ในทุกแอป ไม่บล็อกโฆษณาที่มาจากเซิร์ฟเวอร์เดียวกับวิดีโอ (YouTube) ถ้ามีอะไรใช้งานไม่ได้ ให้เลือก "ปิด"'
'dns.adguard' = 'บล็อกโฆษณาและตัวติดตาม'
'dns.mullvad' = 'บล็อกโฆษณาและตัวติดตาม'
'dns.custom' = 'ชื่อโฮสต์ DNS-over-TLS ที่กำหนดเอง'
'dns.off' = 'ปิด (DNS ปกติ)'
'dns.hostprompt' = 'ชื่อโฮสต์ (เช่น dns.example.com)'
'dns.badhost' = 'นี่ไม่ใช่ชื่อโฮสต์ที่ถูกต้อง'
'dns.ok' = 'ตั้ง DNS ส่วนตัวเป็น {0} แล้ว'
'dns.fail' = 'อุปกรณ์ไม่ยอมรับการตั้งค่า'
'dns.offok' = 'ปิด DNS ส่วนตัวแล้ว'
'cec.state' = 'CEC เปิด: {0}  เปิดเครื่องด้วยคำสั่ง HDMI: {1}  (การตั้งค่ารวม: {2} / {3})'
'cec.explain' = 'เครื่องเล่นเกม ซาวด์บาร์ เครื่องรับสัญญาณ และ PC บางเครื่องส่งคำสั่ง HDMI-CEC ที่เปิดทีวี ผู้ผลิตอาจมีเมนูของตัวเองสำหรับเรื่องนี้ (T-Link, Bravia Sync, Anynet+...) - ตรวจดูด้วย'
'cec.nowake' = 'ใช้ CEC ต่อ แต่ไม่ให้อุปกรณ์เปิดทีวี'
'cec.off' = 'ปิด HDMI-CEC ทั้งหมด'
'cec.on' = 'เปิด HDMI-CEC ทั้งหมดอีกครั้ง'
'cec.done' = 'เรียบร้อย'
'cec.fail' = 'ทีวีนี้ไม่อนุญาตให้เปลี่ยนจาก PC - ใช้เมนูของทีวีเอง'
'priv.1' = '1. การตั้งค่า > ความเป็นส่วนตัว > โฆษณา: ลบหรือรีเซ็ตรหัสโฆษณาและปฏิเสธโฆษณาที่ปรับตามบุคคล'
'priv.2' = '2. การตั้งค่า > ความเป็นส่วนตัว > การใช้งานและการวินิจฉัย: ปิด'
'priv.3' = '3. การตั้งค่า > ความเป็นส่วนตัว > ตำแหน่ง: ปิดถ้าไม่จำเป็น'
'priv.4' = '4. เมนูความเป็นส่วนตัวของผู้ผลิต (มักอยู่ใน การตั้งค่า > ความเป็นส่วนตัว, ระบบ หรือ "ข้อตกลงผู้ใช้"): ถอนความยินยอม "ข้อมูลการรับชม", ACR / การจดจำเนื้อหา และโปรแกรม "ปรับปรุงประสบการณ์"'
'priv.5' = '5. Google TV: การตั้งค่า > บัญชี > บัญชีของคุณ > "โหมดแอปเท่านั้น" จะลบแถวคำแนะนำทั้งหมด'
'priv.6' = '6. การตั้งค่า > แอป > ความปลอดภัย > แหล่งที่ไม่รู้จัก: อย่าอนุญาตให้แอปใดติดตั้งแอปอื่นถ้าไม่จำเป็น'
'undo.title' = 'เลิกทำการเปลี่ยนแปลง'
'undo.none' = 'ไม่มีอะไรให้เลิกทำสำหรับอุปกรณ์นี้'
'undo.all' = 'เลิกทำทั้งหมด'
'undo.one' = 'ทีละรายการ'
'undo.pick' = 'เลือกหมายเลข'
'undo.pickprompt' = 'หมายเลขที่จะเลิกทำ (เช่น 1,3)'
'undo.ask' = 'เลิกทำ {0} {1} ไหม?'
'undo.done' = 'เลิกทำแล้ว: {0} {1}'
'undo.fail' = 'เลิกทำไม่ได้: {0} {1}'
'undo.noapk' = 'ไม่มีสำเนา APK ของ {0} - ติดตั้งใหม่จากแหล่งที่มา (เมนูติดตั้งแอปหรือ Play Store)'
'undo.restartnote' = 'การเปลี่ยนแปลงบางอย่างมีผลเต็มที่หลังรีสตาร์ทเท่านั้น'
'restore.title' = 'กู้คืนสถานะแอปจากข้อมูลสำรอง'
'restore.none' = 'ไม่พบข้อมูลสำรอง'
'restore.pick' = 'หมายเลขข้อมูลสำรอง (Enter = ยกเลิก)'
'restore.nothing' = 'แอปทั้งหมดที่เปิดอยู่ตอนสำรองยังเปิดอยู่'
'restore.count' = 'มี {0} แอปที่เปิดอยู่ตอนสำรองแต่ตอนนี้ไม่ได้เปิด:'
'restore.confirm' = 'เปิดทั้งหมดกลับมาไหม?'
'con.title' = 'คอนโซลคำสั่ง ADB'
'con.warn' = 'คำเตือน: คำสั่งที่พิมพ์ที่นี่ส่งตรงไปยังอุปกรณ์โดยไม่มีระบบป้องกัน บางคำสั่ง (uninstall, clear, settings put, rm, wipe...) อาจย้อนกลับไม่ได้หรือทำให้อุปกรณ์ใช้งานไม่ได้ และจะไม่ถูกบันทึกเพื่อเลิกทำ ใช้เฉพาะคำสั่งที่คุณเข้าใจ'
'con.help' = 'พิมพ์คำสั่ง adb (เช่น "shell pm list packages", "reboot") หรือคำสั่งเชลล์ของอุปกรณ์โดยตรง (เช่น "pm list packages -d", "dumpsys battery") "adb" และอุปกรณ์จะถูกเติมให้อัตโนมัติ Esc หยุดคำสั่งที่กำลังทำงาน (เช่น logcat) พิมพ์ exit เพื่อออก'
'con.accept' = 'เข้าใจแล้ว - เปิดคอนโซลไหม?'
'con.nointeractive' = 'ไม่รองรับเชลล์แบบโต้ตอบที่นี่ - พิมพ์คำสั่งโดยตรง'
'con.nos' = 'อุปกรณ์ถูกเลือกอัตโนมัติ - ไม่ต้องใส่ "-s"'
'con.danger' = 'คำสั่งนี้อาจเปลี่ยนหรือลบข้อมูลบนอุปกรณ์และอาจย้อนกลับไม่ได้'
'con.runanyway' = 'ยังจะเรียกใช้ไหม?'
'con.stopped' = 'หยุดแล้ว'
'main.files' = 'ส่งไฟล์จาก PC นี้ไปยังโฟลเดอร์ดาวน์โหลดของทีวี'
'files.title' = 'ส่งไฟล์ไปยังทีวี'
'files.explain' = 'คัดลอกไฟล์หรือทั้งโฟลเดอร์จาก PC นี้ไปยังโฟลเดอร์ดาวน์โหลดของอุปกรณ์ (/sdcard/Download) วิดีโอ เพลง รูปภาพ APK เอกสาร - ไฟล์ทุกประเภท เปิดด้วยตัวจัดการไฟล์ (เช่น Material Files) หรือเครื่องเล่นอย่าง VLC หรือ Kodi'
'files.pickfiles' = 'เลือกไฟล์'
'files.pickfolder' = 'เลือกทั้งโฟลเดอร์'
'files.show' = 'แสดงเนื้อหาโฟลเดอร์ดาวน์โหลดของทีวี'
'files.dialog' = 'เลือกไฟล์ที่จะส่ง'
'files.folderdialog' = 'เลือกโฟลเดอร์ที่จะส่ง'
'files.space' = 'พื้นที่ว่างบนทีวี: {0} GB จะส่ง: {1} MB'
'files.nospace' = 'ทีวีอาจมีพื้นที่ว่างไม่พอ'
'files.esc' = 'ไฟล์ใหญ่อาจใช้เวลา Esc ยกเลิกไฟล์ปัจจุบัน'
'files.sending' = 'กำลังส่ง {0} ...'
'files.ok' = 'ส่งแล้ว: {0}'
'files.fail' = 'ส่งไม่ได้: {0}'
'files.done' = 'ตอนนี้มี {0} รายการอยู่ใน {1} บนทีวี'
'files.where' = 'บนทีวี: เปิดตัวจัดการไฟล์ (Material Files ใน "ติดตั้งแอปที่มีประโยชน์") หรือ VLC / Kodi แล้วไปที่ Download'
'files.listing' = 'เนื้อหาของ {0} บนทีวี:'
'cat.games' = 'เกมและการสตรีมเกม'
'inst.matvt.setup' = 'กำลังตั้งค่า MATVT: ขั้นแรกสิทธิ์แสดงทับแอปอื่น จากนั้นเปิดบริการ...'
'inst.matvt.ok' = 'MATVT พร้อมแล้ว ปุ่ม Info บนรีโมท (หรือปุ่มที่คุณตั้งไว้) แสดง / ซ่อนตัวชี้ ถ้ารีโมทไม่ตอบสนอง ใช้ ATools > เลิกทำ หรือเสียบเมาส์ USB แล้วปิด MATVT ใน การตั้งค่า > การช่วยเหลือพิเศษ'
'inst.matvt.fail' = 'ตั้งค่า MATVT อัตโนมัติไม่สำเร็จ บนทีวี: ขั้นแรก การตั้งค่า > แอป > สิทธิ์เข้าถึงพิเศษของแอป > แสดงทับแอปอื่น > MATVT: อนุญาต; จากนั้นจึง การตั้งค่า > การช่วยเหลือพิเศษ > MATVT: เปิด'
'dev.title' = 'คุณกำลังทำงานกับอุปกรณ์ประเภทใด?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, กล่อง TV...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind และ TV อื่นที่มี Alice)'
'dev.salute' = 'Salute TV - Sber  (TV StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, TV รุ่น Fire TV Edition)'
'dev.phone' = 'สมาร์ทโฟนหรือแท็บเล็ต Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'ระบบ TV อื่น (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - สิ่งที่ทำได้'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'โทรศัพท์ / แท็บเล็ต Android'
'dev.detected' = 'อุปกรณ์ที่เชื่อมต่อดูเหมือนจะเป็น: {0}'
'dev.switch' = 'เปลี่ยนเป็นอุปกรณ์ประเภทนี้ไหม (แนะนำ)?'
'main.devtype' = 'ประเภทอุปกรณ์: {0}'
'main.changedev' = 'เปลี่ยนประเภทอุปกรณ์'
'other.title' = 'ระบบ TV อื่น'
'other.why' = 'Samsung Tizen, LG webOS, Roku และ Hisense VIDAA ไม่อนุญาตให้จัดการแอปจากคอมพิวเตอร์ (ไม่มี ADB) เครื่องมือนักพัฒนาต้องใช้บัญชีผู้ผลิตและลบหรือปิดแอประบบไม่ได้ - ATools จึงทำความสะอาดไม่ได้ แต่คุณปิดการติดตามและโฆษณาในเมนูของมันได้ (ชื่อต่างกันตามรุ่นและปี):'
'other.tizen' = 'Samsung (Tizen): การตั้งค่า > การสนับสนุน (หรือ ทั่วไปและความเป็นส่วนตัว) > ข้อกำหนดและความเป็นส่วนตัว: ปิดบริการข้อมูลการรับชม, โฆษณาตามความสนใจ และบริการจดจำเสียง'
'other.webos' = 'LG (webOS): การตั้งค่า > การตั้งค่าทั้งหมด > ทั่วไป > ระบบ > การตั้งค่าเพิ่มเติม: ปิด Live Plus และโปรโมชันหน้าหลัก ในข้อตกลงผู้ใช้ ให้ถอนข้อมูลการรับชม ข้อมูลเสียง และโฆษณาตามความสนใจ'
'other.roku' = 'Roku: การตั้งค่า > ความเป็นส่วนตัว > ประสบการณ์ Smart TV: ปิด "ใช้ข้อมูลจากอินพุตทีวี" การตั้งค่า > ความเป็นส่วนตัว > โฆษณา: เปิด "จำกัดการติดตามโฆษณา"'
'other.vidaa' = 'Hisense (VIDAA): การตั้งค่า > ระบบ / การสนับสนุน > ความเป็นส่วนตัว: ปิดข้อมูลการรับชม (Smart Content / ACR) และการปรับโฆษณาตามบุคคล'
'other.router' = 'ตัวบล็อกโฆษณาที่ดีที่สุดสำหรับ TV เหล่านี้: ตั้ง DNS ของเราเตอร์เป็น DNS บล็อกโฆษณาอย่าง AdGuard DNS (94.140.14.14 และ 94.140.15.15) หรือใช้ Pi-hole / AdGuard Home ซึ่งจะบล็อกโฆษณาและการติดตามบนทุกอุปกรณ์ในบ้าน'
'other.android' = 'ถ้า TV ของคุณจริง ๆ แล้วใช้ Android TV / Google TV, YaOS, Salute TV หรือ Fire OS ให้เลือกประเภทนั้น - ทุกอย่างใน ATools จะใช้งานได้'
'help.phone.1' = 'การตั้งค่า > เกี่ยวกับโทรศัพท์: แตะ "หมายเลขบิลด์" 7 ครั้งจนแจ้งว่าคุณเป็นนักพัฒนา (Xiaomi: "เวอร์ชัน MIUI" / "เวอร์ชัน OS"; Samsung: เกี่ยวกับโทรศัพท์ > ข้อมูลซอฟต์แวร์ > หมายเลขรุ่นสร้าง)'
'help.phone.2' = 'การตั้งค่า > ระบบ > ตัวเลือกสำหรับนักพัฒนาซอฟต์แวร์ (Xiaomi: การตั้งค่าเพิ่มเติม > ตัวเลือกนักพัฒนา): เปิด "การแก้ไขข้อบกพร่อง USB" Xiaomi ต้องเปิด "การแก้ไขข้อบกพร่อง USB (การตั้งค่าความปลอดภัย)" และ "ติดตั้งผ่าน USB" เพื่อติดตั้งแอปด้วย (ต้องมีบัญชี Mi และซิมการ์ด)'
'help.phone.3' = 'เสียบโทรศัพท์ด้วยสาย USB (เลือก "การโอนไฟล์" ถ้าถูกถาม) แล้วใช้ตัวเลือก [4] USB หรือใช้ "การแก้ไขข้อบกพร่องผ่าน Wi-Fi" (Android 11+) กับตัวเลือก [3] - โทรศัพท์และ PC อยู่ใน Wi-Fi เดียวกัน'
'help.phone.4' = 'ยอมรับ "อนุญาตการแก้ไขข้อบกพร่อง USB หรือไม่" บนโทรศัพท์และทำเครื่องหมาย "อนุญาตจากคอมพิวเตอร์เครื่องนี้เสมอ"'
'help.phone.5' = 'ถ้า Windows มองไม่เห็นโทรศัพท์: ลองสาย / พอร์ต USB อื่น; Samsung อาจต้องใช้ไดรเวอร์ Samsung USB แบรนด์อื่นใช้ไดรเวอร์ Google USB'
'help.yaos.1' = 'การตั้งค่า > อุปกรณ์ > เกี่ยวกับ (ชื่ออาจต่างกัน): กด OK ที่หมายเลขบิลด์ 7 ครั้งเพื่อปลดล็อกตัวเลือกนักพัฒนา แล้วเปิด "การแก้ไขข้อบกพร่อง USB" / "ADB"'
'help.yaos.2' = 'ในเฟิร์มแวร์ 2025+ มักไม่มีสวิตช์นี้ TV YaOS หลายรุ่น (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) ใช้บอร์ด CVTE ที่มีเมนูช่าง: ใช้รีโมท IR ที่มีปุ่ม Menu กด Menu ค้างประมาณ 1 วินาที ปล่อย กด ซ้าย ขึ้น ซ้าย ขึ้น แล้วกด กลับ (รหัสอื่น: Menu 1 1 4 7 หรือ แหล่งสัญญาณ 2 5 8 0) จากนั้น DEBUG > ADB ENABLE > On'
'help.yaos.3' = 'อันตราย: อย่าแตะอย่างอื่นในเมนูช่าง - Panel Type, LVDS, Shipping / Board Init และ Aging mode อาจทำให้ภาพเสียถาวร'
'help.yaos.4' = 'หลังเปิด ADB ให้ถอดปลั๊ก TV ประมาณ 10 วินาที TV ที่ซื้อแบบสมาชิก / ผ่อนจะบล็อกการติดตั้งแอปจนกว่าจะชำระครบ'
'help.yaos.5' = 'หา IP ของ TV ในการตั้งค่าเครือข่ายหรือเราเตอร์ แล้วเชื่อมต่อด้วย [1] หรือ [2] หมายเหตุ: YaOS บันทึกแอปที่ปิดไว้ล่าช้า - ใช้รีสตาร์ทของ ATools (มีการรอ) แทนการถอดปลั๊ก'
'help.salute.1' = 'StarOS 1.71+: คัดลอกรหัสอุปกรณ์จาก การตั้งค่า > เกี่ยวกับ เข้าสู่ระบบ developers.sber.ru/studio ด้วย Sber ID เดียวกัน เพิ่มอุปกรณ์ใน "อุปกรณ์ของฉัน" เปิด ADB ที่นั่น แล้วรีสตาร์ท TV'
'help.salute.2' = 'SberBox / StarOS บน Android 13: แตะหมายเลขบิลด์ 7 ครั้ง แล้วเปิดการแก้ไขข้อบกพร่องผ่าน Wi-Fi พอร์ต 5555 ปิดทุกครั้งที่รีสตาร์ท - ต้องเปิดใหม่ทุกครั้ง'
'help.salute.3' = 'ห้ามปิดหน้าจอหลักของ Salute TV เด็ดขาด (วนลูปกู้คืนไม่สิ้นสุด) ATools แทนที่ด้วยบริการปุ่ม Home ของลอนเชอร์เท่านั้น'
'help.fire.1' = 'การตั้งค่า > My Fire TV > เกี่ยวกับ: กด OK ที่ชื่ออุปกรณ์ 7 ครั้งจนแจ้งว่าคุณเป็นนักพัฒนา'
'help.fire.2' = 'การตั้งค่า > My Fire TV > ตัวเลือกนักพัฒนา: เปิด "การแก้ไขข้อบกพร่อง ADB"'
'help.fire.3' = 'ที่อยู่ IP: การตั้งค่า > My Fire TV > เกี่ยวกับ > เครือข่าย Fire OS ไม่อนุญาตให้ปิดหน้าจอหลักของ Amazon; ATools ใช้บริการปุ่ม Home ของลอนเชอร์'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: การตั้งค่า > รหัสผ่านและความปลอดภัย > การอนุญาตและการเพิกถอน: เพิกถอน "msa" การตั้งค่า > รหัสผ่านและความปลอดภัย > ความเป็นส่วนตัว > บริการโฆษณา: ปิดโฆษณาที่ปรับตามบุคคล ใน ตัวจัดการไฟล์, ความปลอดภัย, เพลง, วิดีโอ, ธีม, ดาวน์โหลด และตัวล้าง ให้เปิดการตั้งค่าแล้วปิด "รับคำแนะนำ"'
'privp.samsung' = 'Samsung: การตั้งค่า > ความเป็นส่วนตัว > บริการปรับแต่ง: ปิด การตั้งค่า > ความเป็นส่วนตัว > การตั้งค่าความเป็นส่วนตัวอื่น > โฆษณา: ลบรหัสโฆษณา กดค้างที่หน้าจอหลัก > ปัดไปทางขวา: ปิด Samsung Free ปิดการแจ้งเตือนการตลาดใน Galaxy Store และแอป Samsung'
'privp.oppo' = 'OPPO / Realme / OnePlus: ปิด "รับคำแนะนำ" / "คำแนะนำเนื้อหา" ในการตั้งค่าของ ตัวจัดการไฟล์, เพลง, วิดีโอ, ร้านธีม, App Market และเบราว์เซอร์; การตั้งค่า > ความเป็นส่วนตัว > โฆษณา: ปิด'
'privp.vivo' = 'Vivo: ปิดคำแนะนำใน i Manager, V-Appstore และการตั้งค่าเบราว์เซอร์; การตั้งค่า > ความปลอดภัยและความเป็นส่วนตัว > โฆษณา: ปิด'
'privp.transsion' = 'Tecno / Infinix / itel: ปิดการแจ้งเตือนและคำแนะนำใน Phone Master, Palm Store และ Phoenix ข้อมูลระบบของ Transsion ถูกส่งไปที่ *.shalltry.com และ *.transsion-os.com - บล็อกโดเมนเหล่านี้ด้วย RethinkDNS (รายการบล็อกที่กำหนดเอง)'
'privp.general' = 'โทรศัพท์ทุกเครื่อง: การตั้งค่า > Google > โฆษณา: ลบรหัสโฆษณา เปิด DNS ส่วนตัวที่บล็อกโฆษณา (ปรับแต่ง > 1) - ลบโฆษณาส่วนใหญ่ในแอประบบที่ถอนไม่ได้ สำหรับแอปที่ต้องเก็บไว้แต่แสดงโฆษณา ให้ตัดอินเทอร์เน็ตด้วยไฟร์วอลล์ของ RethinkDNS (ติดตั้งแอปที่มีประโยชน์)'
'uad.loading' = 'กำลังอัปเดตรายการทำความสะอาดของชุมชน (Universal Android Debloater, ~3 MB)...'
'uad.failed' = 'ดึงรายการชุมชนไม่ได้ - ใช้รายการของ ATools ต่อ'
'uad.count' = 'รายการชุมชน: แพ็กเกจที่รู้จัก {0} รายการ'
'scan.uadcat' = 'รายการชุมชน'
'scan.uadsum' = 'รายการชุมชน: มีแอปที่ติดตั้งอีก {0} แอปถูกระบุว่า "แนะนำให้ลบ" และ {1} แอปว่า "ขั้นสูง"'
'scan.uadreview' = 'ตรวจทานแอป "แนะนำ" {0} แอปจากรายการชุมชนเลยไหม?'
'scan.uadadv' = 'ตรวจทานแอป "ขั้นสูง" {0} แอปด้วยไหม (มักปลอดภัย แต่อาจลบฟีเจอร์ที่คุณใช้)?'
'lbl.repl' = 'ตัวแทน (ใน ติดตั้งแอปที่มีประโยชน์):'
'list.factory' = 'เมนูบริการ / โรงงาน - ห้ามเปิด (อาจเปลี่ยนการตั้งค่าโรงงานหรือทำให้อินพุตเสีย)'
'home.notallowed' = 'ในระบบนี้ไม่ควรปิดหน้าจอหลักเดิม (เสี่ยงวนลูปกู้คืน / บูต) ลอนเชอร์ใหม่จะรับปุ่ม Home ผ่านบริการการช่วยเหลือพิเศษของมัน'
'home.wifiowner' = 'เครือข่าย Wi-Fi ที่บันทึกไว้เป็นของ {0} - การปิดจะลบเครือข่ายเหล่านั้น ยกเลิกแล้ว'
'reboot.sync' = 'รอ 15 วินาทีให้ Android บันทึกการเปลี่ยนแปลงก่อนรีสตาร์ท...'
'dns.tvnote' = 'ใน TV บางรุ่น (โดยเฉพาะ YaOS / Salute TV และแอปสตรีมมิงบางแอป) DNS ส่วนตัวทำให้บริการใช้งานไม่ได้ - ถ้ามีอะไรใช้ไม่ได้ ให้เลือก ปิด'
'cat.adblock' = 'บล็อกโฆษณา'
'cat.replace' = 'ตัวแทนแอประบบที่ไม่มีโฆษณา'
'restore.thisdev' = 'อุปกรณ์นี้'
'restore.showall' = 'แสดงข้อมูลสำรองของทุกอุปกรณ์'
'restore.nonefordev' = 'ยังไม่มีข้อมูลสำรองของอุปกรณ์นี้ - แสดงข้อมูลสำรองของทุกอุปกรณ์ (เปิดกลับเฉพาะแอปที่มีอยู่บนอุปกรณ์นี้)'
'main.mic' = 'ไมโครโฟน: แอปใดฟังได้บ้าง เปิด / ปิด'
'mic.title' = 'ไมโครโฟน'
'mic.explain' = 'แอปด้านล่างทุกแอปขอสิทธิ์ใช้ไมโครโฟนจาก Android ON = บันทึกเสียงได้เมื่อทำงาน; OFF แสดงเหตุผลที่บันทึกไม่ได้ การเปลี่ยนแปลงถูกบันทึกและเลิกทำได้ (เมนูหลัก 9)'
'mic.tvnote' = 'ทีวีส่วนใหญ่มีไมโครโฟนอยู่ในรีโมท: ปุ่มเสียงส่งเสียงไปยังแอปผู้ช่วยเสียง (ที่ทำเครื่องหมายด้านล่าง) การบล็อกแอปนั้นจะปิดการค้นหาด้วยเสียง'
'mic.reading' = 'กำลังตรวจสอบการเข้าถึงไมโครโฟน...'
'mic.sys.on' = 'สวิตช์ไมโครโฟนของระบบ: ON'
'mic.sys.off' = 'สวิตช์ไมโครโฟนของระบบ: OFF - ไม่มีแอปใดบันทึกเสียงได้'
'mic.sys.turnoff' = 'ปิดสวิตช์ไมโครโฟนของระบบ (บล็อกทุกแอปพร้อมกัน)'
'mic.sys.turnon' = 'เปิดสวิตช์ไมโครโฟนของระบบ'
'mic.summary' = 'ใช้ไมโครโฟนได้ {0} แอป ใช้ไม่ได้ {1} แอป'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (ปิดใช้งานแอป)'
'mic.off.revoked' = 'OFF (ถอนสิทธิ์แล้ว)'
'mic.off.blocked' = 'OFF (ถูกบล็อก)'
'mic.main' = 'ผู้ช่วยเสียง'
'mic.lastused' = 'ใช้ล่าสุดเมื่อ {0} ที่แล้ว'
'mic.inuse' = 'กำลังใช้ไมโครโฟนอยู่'
'mic.none' = 'ไม่มีแอปที่ติดตั้งขอใช้ไมโครโฟน'
'mic.prompt' = 'หมายเลขแอปเพื่อดูรายละเอียด หรือตัวอักษร'
'mic.allon' = 'อนุญาตไมโครโฟนอีกครั้งให้ทุกแอปที่ถูกบล็อก (เปิดผู้ช่วยเสียงที่ปิดไว้กลับมา)'
'mic.alloff' = 'บล็อกไมโครโฟนของทุกแอปยกเว้นแอปจำเป็น (การโทร, Bluetooth)'
'mic.allow' = 'อนุญาตไมโครโฟน'
'mic.block' = 'บล็อกไมโครโฟน (แอปยังทำงาน แค่บันทึกเสียงไม่ได้)'
'mic.allowed' = 'อนุญาตไมโครโฟนแล้ว: {0}'
'mic.blocked' = 'บล็อกไมโครโฟนแล้ว: {0}'
'mic.failed' = 'อุปกรณ์ไม่ยอมรับการเปลี่ยนแปลงสำหรับ {0}'
'mic.essential' = 'จำเป็นสำหรับการโทร / หูฟัง Bluetooth - ไม่เปลี่ยน'
'mic.perm' = 'สิทธิ์: {0}'
'mic.op' = 'สวิตช์บล็อก (app-ops): {0}'
'mic.granted' = 'ได้รับแล้ว'
'mic.notgranted' = 'ไม่ได้รับ'
'mic.sys.failed' = 'อุปกรณ์ไม่ยอมรับการเปลี่ยนแปลง (รุ่นนี้อาจไม่มีสวิตช์ไมโครโฟนของระบบ)'
'mic.done' = 'เสร็จแล้ว: เปลี่ยน {0} แอป'
'inst.tvbro.tip' = 'TV Bro: เปิดบล็อกโฆษณาไว้เป็นค่าเริ่มต้น (การตั้งค่า > การบล็อกโฆษณา: รายการตัวกรอง, เปิด / ปิด) อัปเดตตัวเองจากหน้า GitHub - ไม่ต้องใช้ Play Store'
'main.wake' = 'ทำไมทีวีเปิดเอง? (ตรวจสาเหตุการเปิด)'
'main.remote' = 'รีโมทและพิมพ์จากคีย์บอร์ด PC'
'main.net' = 'การใช้อินเทอร์เน็ต: แอปใดส่งและรับข้อมูล'
'main.bg' = 'กิจกรรมเบื้องหลัง: ไม่ให้แอปทำงานเมื่อไม่ได้ใช้'
'main.perms' = 'สิทธิ์: กล้อง ตำแหน่ง รายชื่อ ไฟล์ การแสดงทับ...'
'wake.title' = 'ตรวจสาเหตุการเปิด: ทำไมทีวีเปิดขึ้นมา?'
'wake.reading' = 'กำลังอ่านบันทึกพลังงาน HDMI-CEC และเหตุการณ์ของทีวี...'
'wake.uptime' = 'ทำงานมา {0} ตั้งแต่เริ่มระบบครั้งล่าสุด สาเหตุการเริ่มระบบ: {1}'
'wake.recentboot' = 'ทีวีรีสตาร์ทเมื่อ {0} ที่แล้ว - การรีสตาร์ท (เช่น อัปเดตตอนกลางคืน) อาจดูเหมือนเปิดเอง'
'wake.power' = 'บริการพลังงานของ Android:'
'wake.reason.hdmi' = 'การเปิดครั้งล่าสุดมาจาก HDMI-CEC: อุปกรณ์ที่เชื่อมต่อสั่งให้ทีวีเปิด'
'wake.reason.button' = 'การเปิดครั้งล่าสุดมาจากปุ่ม (รีโมทหรือตัวทีวี)'
'wake.reason.app' = 'การเปิดครั้งล่าสุดถูกขอโดยแอปหรือบริการระบบ (แคสต์, Google Home, ตัวตั้งเวลา...)'
'wake.cec' = 'คำสั่ง HDMI-CEC "เปิด" ที่ได้รับจากอุปกรณ์ที่เชื่อมต่อ:'
'wake.cec.none' = 'ไม่มีคำสั่ง HDMI-CEC "เปิด" ในบันทึกล่าสุดของทีวี'
'wake.cec.from' = 'คำสั่งเปิด {0} ครั้ง จาก: {1}'
'wake.dev.play' = 'เครื่องเล่น (PC, เครื่องเกม, กล่องสตรีมมิง)'
'wake.dev.rec' = 'เครื่องบันทึก'
'wake.dev.tuner' = 'กล่องรับสัญญาณ / จูนเนอร์'
'wake.dev.audio' = 'ซาวด์บาร์ / AV รีซีฟเวอร์'
'wake.dev.other' = 'อุปกรณ์ HDMI อื่น'
'wake.screen' = 'เหตุการณ์เปิด / ปิดหน้าจอล่าสุด:'
'wake.screen.none' = 'บันทึกเหตุการณ์ไม่มีรายการเปิด / ปิดหน้าจอ (เก็บไว้แค่ไม่กี่ชั่วโมงล่าสุด)'
'wake.alarms' = 'แอปที่ปลุกหน่วยประมวลผลของทีวีบ่อยที่สุด (ตั้งแต่เริ่มระบบ):'
'wake.tips' = 'สาเหตุทั่วไปอื่น: การแคสต์หรือ "ดูบนทีวี" จากโทรศัพท์ในบ้าน (Chromecast ในตัวปลุกทีวีได้), รูทีนของ Google Home, ตัวตั้งเวลาเปิดของทีวีเอง, สแตนด์บายเครือข่าย ("เปิดผ่าน Wi-Fi / LAN" ในการตั้งค่าพลังงาน) และอัปเดตที่ติดตั้งตอนกลางคืน'
'wake.opt.cec' = 'การตั้งค่า HDMI-CEC (ไม่ให้อุปกรณ์เปิดทีวี)'
'wake.opt.bg' = 'จำกัดกิจกรรมเบื้องหลังของแอป'
'remote.title' = 'รีโมท'
'remote.help' = 'ลูกศร = เลื่อน, Enter = ตกลง, Esc / Backspace = กลับ, Home หรือ H = หน้าหลัก, + / - = เสียง, M = ปิดเสียง, Space หรือ P = เล่น / หยุดชั่วคราว, I = ข้อมูล, S = การตั้งค่า, T = พิมพ์ข้อความ, Delete = ลบหนึ่งตัวอักษร, Q = ออก'
'remote.typeprompt' = 'ข้อความที่จะพิมพ์บนทีวี (Enter = ส่ง, ว่าง = ยกเลิก)'
'remote.ascii' = 'การพิมพ์ข้อความบนทีวีรับเฉพาะตัวอักษรละติน ตัวเลข และสัญลักษณ์ - ข้ามอักขระอื่นแล้ว'
'remote.sent' = 'พิมพ์แล้ว {0} ตัวอักษร'
'net.title' = 'การใช้อินเทอร์เน็ตแยกตามแอป'
'net.reading' = 'กำลังอ่านสถิติเครือข่าย...'
'net.none' = 'อุปกรณ์นี้ไม่ให้สถิติเครือข่ายแยกตามแอป'
'net.since' = 'ข้อมูลตั้งแต่ {0} ดาวน์โหลด (v) / อัปโหลด (^) แยกตามแอป ทุกเครือข่าย:'
'net.explain' = 'แอปสตรีมมิงดาวน์โหลดมากเป็นเรื่องปกติ การอัปโหลดจากแอปที่คุณไม่เคยใช้ หรือแอปที่ถูกตั้งธง (สีเหลือง) มักเป็นการส่งข้อมูลการใช้งานหรือโฆษณา'
'net.total' = 'รวม: รับ {0}, ส่ง {1}'
'net.prompt' = 'หมายเลขแอปเพื่อดำเนินการ หรือตัวอักษร'
'net.uid' = 'ผู้ใช้ระบบ {0}'
'bg.title' = 'กิจกรรมเบื้องหลัง'
'bg.explain' = 'แอปที่ถูกจำกัดจะรันบริการหรืองานเบื้องหลังหรือเริ่มเองไม่ได้ แต่ยังใช้งานได้ตามปกติเมื่อเปิด เหมาะกับแอปโรงงานที่ปิดไม่ได้ มีการบันทึก - เลิกทำได้ที่เมนูหลัก 9'
'bg.reading' = 'กำลังอ่านการตั้งค่าเบื้องหลัง...'
'bg.restricted' = 'ถูกจำกัด'
'bg.normal' = 'ปกติ'
'bg.none' = 'ไม่มีแอปที่แนะนำ - ใช้ S เพื่อค้นหาแอปใดก็ได้'
'bg.restrictall' = 'จำกัดแอปที่แนะนำทั้งหมด'
'bg.unrestrictall' = 'ยกเลิกการจำกัดเบื้องหลังทั้งหมด'
'bg.search' = 'ค้นหาแอปที่ติดตั้งใดก็ได้'
'bg.searchprompt' = 'ส่วนหนึ่งของชื่อแพ็กเกจ'
'bg.nomatch' = 'ไม่มีแอปที่ติดตั้งที่ตรงกัน'
'bg.done.on' = 'จำกัดเบื้องหลังแล้ว: {0}'
'bg.done.off' = 'อนุญาตเบื้องหลังแล้ว: {0}'
'bg.failed' = 'อุปกรณ์ไม่ยอมรับการเปลี่ยนแปลงสำหรับ {0}'
'bg.skip' = '{0}: ข้าม (หน้าจอหลัก, คีย์บอร์ด, ผู้ช่วยเสียง, ติดตั้งโดย ATools หรือจำเป็น)'
'bg.count' = 'เปลี่ยน {0} แอป'
'perm.title' = 'สิทธิ์'
'perm.explain' = 'แอปใดใช้ฟีเจอร์ที่อ่อนไหวได้บ้าง เลือกกลุ่มเพื่อดูแอป การบล็อกจะถอนสิทธิ์และบล็อกใน app-ops ด้วย แอปจึงเอาคืนไปง่าย ๆ ไม่ได้ มีการบันทึก - เลิกทำได้ที่เมนูหลัก 9'
'perm.reading' = 'กำลังอ่านสิทธิ์...'
'perm.g.camera' = 'กล้อง'
'perm.g.location' = 'ตำแหน่ง'
'perm.g.contacts' = 'รายชื่อติดต่อ'
'perm.g.files' = 'รูปภาพ วิดีโอ และไฟล์'
'perm.g.overlay' = 'แสดงทับแอปอื่น'
'perm.g.install' = 'ติดตั้งแอปอื่น'
'perm.g.sms' = 'ข้อความ SMS'
'perm.g.calls' = 'บันทึกการโทร'
'perm.g.phone' = 'ข้อมูลระบุตัวโทรศัพท์ (IMEI, หมายเลข)'
'perm.g.mic' = 'ไมโครโฟน (เปิดหน้าจอไมโครโฟน)'
'perm.count' = 'มีสิทธิ์ {0} แอป, ไม่มี {1} แอป'
'perm.access' = 'มีสิทธิ์'
'perm.blocked' = 'ไม่มีสิทธิ์'
'perm.none' = 'ไม่มีแอปที่ติดตั้งขอสิทธิ์นี้'
'perm.allow' = 'อนุญาต'
'perm.block' = 'บล็อก'
'perm.allowed' = 'อนุญาตแล้ว: {0}'
'perm.blockdone' = 'บล็อกแล้ว: {0}'
'perm.blockall' = 'บล็อกสำหรับทุกแอปในรายการยกเว้นแอปที่จำเป็น'
'mic.rec' = 'ตัวรู้จำเสียงพูด: แอปใดแปลงเสียงเป็นข้อความ'
'mic.rec.title' = 'ตัวรู้จำเสียงพูด'
'mic.rec.explain' = 'แอปอย่าง SmartTube ส่งเสียงของคุณไปยังแอปนี้เพื่อแปลงเป็นข้อความ ตัวรู้จำของ Google อาจต้องใช้ Google TV Home ส่วนตัวรู้จำแบบออฟไลน์อย่าง FUTO Voice Input ใช้ได้โดยไม่ต้องมี มีการบันทึก - เลิกทำได้ที่เมนูหลัก 9'
'mic.rec.current' = 'ตัวรู้จำเสียงพูดปัจจุบัน: {0}'
'mic.rec.none' = 'ไม่พบตัวรู้จำเสียงพูดในอุปกรณ์นี้'
'mic.rec.done' = 'ตั้งตัวรู้จำเสียงพูดเป็น {0} แล้ว'
'inst.futo.tip' = 'FUTO Voice Input: เปิดหนึ่งครั้งบนอุปกรณ์เพื่อตั้งค่าให้เสร็จและดาวน์โหลดโมเดลเสียง จากนั้นเลือกที่ ไมโครโฟน > V (ตัวรู้จำเสียงพูด) ถ้า Android ถามว่าจะใช้แอปใดสำหรับการป้อนด้วยเสียง ให้เลือก FUTO Voice Input ถ้าไม่ได้ยินอะไรเลย แสดงว่าทีวีไม่ส่งไมโครโฟนของรีโมทให้แอปนี้ - เปลี่ยนกลับเป็น Google ที่เดิม'
'main.open' = 'เปิดแอปบนทีวี'
'open.title' = 'เปิดแอป'
'open.prompt' = 'หมายเลขแอปที่จะเปิด หรือข้อความเพื่อกรองรายการ (Enter = กลับ)'
'open.filter' = 'ตัวกรอง: "{0}" ({1} แอป)'
'open.none' = 'ไม่มีแอปที่ตรงกัน'
'con.exit' = 'กลับเมนูหลัก: พิมพ์ exit หรือกด Esc ในบรรทัดว่าง หรือ Ctrl+C ลูกศรขึ้น / ลง = คำสั่งก่อนหน้า'
}


$Script:Strings['tr'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[E/h]'
'yn.no' = '[e/H]'
'yn.invalid' = 'e (evet) veya h (hayır) ile yanıtlayın.'
'key.invalid' = 'Şunlardan birini seçin:'
'pause' = 'Devam etmek için Enter''a basın'
'choice' = 'Seçiminiz'
'back' = 'Geri'
'cancelled' = 'İptal edildi.'
'invalid.number' = 'Geçersiz numara.'
'continue.anyway' = 'Yine de devam edilsin mi?'
'installed' = 'yüklü'
'downloading' = 'İndiriliyor...'
'download.failed' = 'İndirme başarısız:'
'report.saved' = 'Kaydedildi: {0}'
'log.fail' = 'Değişiklik günlüğü yazılamadı.'
'tv.refused' = 'TV reddetti:'
'bye' = 'Bağlantı kesildi. Güvenlik için TV''de "USB hata ayıklama"yı tekrar kapatabilirsiniz (Ayarlar > Sistem > Geliştirici seçenekleri).'
'start.reconnect' = 'Son TV''ye yeniden bağlanılıyor ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB, Google''ın Android cihazlarla iletişim için resmi aracıdır. Bu programın yanına açılan taşınabilir bir klasördür (yaklaşık 7 MB) - Windows''a hiçbir şey yüklenmez. İndirerek Google Platform-Tools lisansını kabul etmiş olursunuz.'
'adb.download' = 'Şimdi indirilsin mi?'
'adb.needed' = 'Bu işlem ADB gerektirir.'
'adb.notfound' = 'Açtıktan sonra adb.exe bulunamadı.'
'adb.ready' = 'ADB hazır.'
'adb.sigok' = 'adb.exe imzası geçerli ({0}).'
'adb.signo' = 'adb.exe imzası doğrulanamadı ({0}).'
'find.nolan' = 'Ev ağı bağdaştırıcısı bulunamadı (yalnızca VPN / sanal). Bunun yerine TV''nin IP adresini girin.'
'find.scanning' = '{0} içinde Android cihazlar aranıyor ...'
'find.none' = 'TV bulunamadı. "USB hata ayıklama"nın açık olduğunu ve TV''nin aynı ağda olduğunu kontrol edin ya da IP adresini girin.'
'find.found' = 'Bulunanlar:'
'find.pick' = 'Bağlanılacak numara (Enter = 1)'
'conn.title' = 'TV''ye bağlan'
'conn.last' = 'Son TV''ye bağlan ({0})'
'conn.search' = 'Ağımı otomatik tara'
'conn.typeip' = 'TV''nin IP adresini gir'
'conn.pair' = 'Kodla eşleştir ("Kablosuz hata ayıklama", yeni yazılımlar)'
'conn.usb' = 'USB kablosuyla bağlı cihaz'
'conn.help' = 'TV''de hata ayıklamayı nasıl açarım?'
'conn.ipprompt' = 'IP adresi (ör. 192.168.1.23 veya 192.168.1.23:5555)'
'conn.connecting' = '{0} adresine bağlanılıyor ...'
'conn.unreachable' = 'Bu adreste TV''ye ulaşılamadı.'
'conn.unreachable.hint' = 'IP''yi, TV''nin açık olduğunu ve hata ayıklamanın etkin olduğunu kontrol edin. "Kablosuz hata ayıklama" farklı bir port kullanır - aramayı veya eşleştirmeyi kullanın.'
'conn.lookattv' = 'TV''ye bakın: "USB hata ayıklamaya izin verilsin mi?" penceresi açılmalı.'
'conn.allow' = '"Bu bilgisayardan her zaman izin ver"i işaretleyip İzin ver''i seçin. En fazla 2 dakika bekleniyor...'
'conn.notauth' = 'TV bu bilgisayara izin vermedi.'
'conn.notauth.hint' = 'Pencere çıkmadıysa TV''de hata ayıklamayı kapatıp açın ve tekrar deneyin.'
'conn.ok' = '{0} cihazına bağlanıldı.'
'conn.lost' = 'TV bağlantısı koptu - yeniden bağlanılıyor...'
'usb.none' = 'USB cihazı bulunamadı.'
'pair.explain' = 'TV''de: Geliştirici seçenekleri > Kablosuz hata ayıklama > "Cihazı eşleme koduyla eşle". IP:port ve 6 haneli bir kod gösterir.'
'pair.hostport' = 'Eşleme penceresinde görünen IP:port'
'pair.code' = '6 haneli kod'
'pair.ok' = 'Eşleştirildi.'
'pair.next' = 'Şimdi Kablosuz hata ayıklama ana ekranındaki IP:port''u kullanın (farklı port).'
'pair.connectport' = 'Kablosuz hata ayıklama ana ekranındaki IP:port'
'pair.fail' = 'Eşleştirme başarısız. Kodların süresi çabuk dolar - eşleme penceresini yeniden açıp tekrar deneyin.'
'help.title' = 'Hata ayıklamayı açma (bir kez)'
'help.1' = '1. Ayarlar > Sistem > Hakkında (veya Cihaz tercihleri > Hakkında). Geliştirici olduğunuz söylenene kadar "Derleme" / "Android TV OS derlemesi" üzerinde 7 kez OK''a basın.'
'help.2' = '2. Ayarlar > Sistem > Geliştirici seçenekleri: "USB hata ayıklama"yı açın. Birçok TV''de bu, 5555 portundan ağ bağlantılarına da izin verir.'
'help.3' = '3. Bunun yerine "Kablosuz hata ayıklama" varsa açın ve eşleştirme seçeneğini kullanın.'
'help.4' = '4. TV''nin IP''si: Ayarlar > Ağ ve İnternet > ağınız. Ayarlar''ı açamıyorsanız modeminizin cihaz listesine bakın.'
'help.5' = '5. Bilgisayar ve TV aynı ev ağında olmalı. Bilgisayardaki VPN uygulamaları yerel bağlantıları engelleyebilir - LAN erişimine izin verin veya duraklatın.'
'help.6' = '6. İlk bağlantıda TV "USB hata ayıklamaya izin verilsin mi?" diye sorar: "Her zaman izin ver"i işaretleyip İzin ver''i seçin.'
'help.7' = 'İşiniz bitince hata ayıklamayı tekrar kapatabilirsiniz - en güvenlisi budur.'
'main.connected' = 'Bağlı: {0}  ({1})  Android {2}'
'main.notconnected' = 'Henüz bağlı TV yok - [1]''i veya herhangi bir işlemi seçin, size sorulacak.'
'main.connect' = 'TV''ye bağlan / TV değiştir'
'main.scan' = 'Reklam yazılımı, kötü amaçlı yazılım ve gereksiz uygulama taraması'
'main.list' = 'Yüklü uygulamalar - açıklamalı tam liste (uygulamaları yönet)'
'main.install' = 'Faydalı uygulamalar yükle (bu bilgisayar indirir, Play Store''suz)'
'main.apk' = 'Bu bilgisayardan APK / APKS / XAPK dosyası yükle'
'main.home' = 'Ana ekran: başlatıcıyı değiştir / varsayılanı kapat'
'main.tweaks' = 'İnce ayarlar: reklam engelleyen DNS, HDMI-CEC ile açılma, animasyonlar, önbellek'
'main.backup' = 'Uygulama durumları ve ayarların yedeği'
'main.undo' = 'Bu programın yaptığı değişiklikleri geri al'
'main.restore' = 'Uygulama durumlarını yedekten geri yükle'
'main.console' = 'ADB komut konsolu (ileri düzey)'
'main.emergency' = 'ACİL DURUM: ana ekran yok / Ayarlar açılmıyor'
'main.reboot' = 'TV''yi yeniden başlat'
'main.lang' = 'Dil'
'main.quit' = 'Çıkış'
'reboot.confirm' = 'TV şimdi yeniden başlatılsın mı?'
'reboot.done' = 'TV yeniden başlıyor. Sonraki işlemden önce yaklaşık bir dakika bekleyin.'
'state.enabled' = 'açık'
'state.disabled' = 'devre dışı'
'state.removed' = 'kullanıcı için kaldırıldı'
'state.absent' = 'yüklü değil'
'src.preinstalled' = 'önceden yüklü'
'lbl.package' = 'Paket'
'lbl.type' = 'Tür'
'lbl.risk' = 'Risk'
'lbl.state' = 'Durum'
'lbl.source' = 'Kaynak'
'lbl.version' = 'Sürüm'
'lbl.whatitis' = 'Nedir:'
'lbl.youlose' = 'Kaybedeceğiniz:'
'act.disable' = 'Devre dışı bırak'
'act.enable' = 'Etkinleştir'
'act.remove' = 'Kullanıcı için kaldır (geri alınabilir)'
'act.uninstall' = 'Tamamen kaldır'
'act.restore' = 'Yeniden yükle (fabrika kopyası)'
'act.skip' = 'Atla'
'act.stop' = 'Dur'
'act.open' = 'TV''de aç'
'act.forcestop' = 'Şimdi durmaya zorla'
'act.settings' = 'TV''de ayarlar sayfasını aç'
'act.cleardata' = 'Tüm verilerini sil (geri alınamaz)'
'app.disabled' = 'Devre dışı bırakıldı (geri almak için: ana menü 9).'
'app.enabled' = 'Etkinleştirildi.'
'app.removed' = 'Bu kullanıcı için kaldırıldı (geri almak için: ana menü 9).'
'app.restored' = 'Yeniden yüklendi.'
'app.uninstalled' = 'Kaldırıldı.'
'app.tryremove' = 'Bunun yerine "kullanıcı için kaldır" denensin mi (o da geri alınabilir)?'
'app.backupapk' = 'Önce APK''sının bir kopyası saklansın mı (geri alma yeniden yükleyebilsin diye)?'
'app.nolaunch' = 'Bu uygulamanın TV''de açılacak bir ekranı yok.'
'app.opened' = 'TV''de açıldı.'
'app.stopped' = 'Durduruldu.'
'app.settingsopen' = 'Ayarlar sayfası TV''de açık.'
'app.clearwarn' = 'Bu, uygulamanın verilerini, oturumlarını ve ayarlarını kalıcı olarak siler. Geri alınamaz.'
'app.cleared' = 'Veriler silindi.'
'home.iscurrent' = 'Bu uygulama GEÇERLİ ANA EKRAN. Başka bir ana ekran olmadan kapatılırsa TV''de ana ekran kalmaz (ACİL DURUM seçeneğiyle düzeltin).'
'backup.title' = 'Yedek'
'backup.explain' = 'Tam uygulama listesini (açık / kapalı) ve tüm Android ayarlarını bu bilgisayarda backups\<cihaz>\<tarih ve saat> klasörüne kaydeder. Ana menü 0, her uygulamayı burada kaydedilen duruma döndürebilir.'
'backup.saved' = 'kaydedildi {0}'
'backup.askapk' = 'Kendi yüklediğiniz uygulamaların APK dosyaları da kopyalansın mı? (zaman alabilir)'
'backup.apkok' = '{1} APK dosyasından {0} tanesi kaydedildi'
'backup.apkfail' = '{0} APK''sı kopyalanamadı.'
'backup.done' = 'Yedek kaydedildi: {0}'
'scan.title' = 'Reklam yazılımı, kötü amaçlı yazılım ve gereksiz uygulama taraması'
'scan.reading' = 'Uygulama listesi okunuyor...'
'scan.noread' = 'Uygulama listesi okunamadı.'
'scan.checksec' = 'Güvenlik kontrolleri yapılıyor...'
'scan.summary' = 'Uygulama: {0}.  Bilinen reklam / gereksiz yazılım: {1}.  Güvenlik bulgusu: {2}.  Şüpheli ad: {3}.'
'scan.sechead' = 'Güvenlik kontrolleri:'
'scan.secfinding' = 'Güvenlik bulgusu'
'scan.unrecognised' = 'Tanınmıyor'
'scan.unrec.info' = 'Bu programın listelerinde yok. Adı reklam, izleme veya öneri çağrıştırıyor - yalnızca eminseniz devre dışı bırakın.'
'scan.unrec.lose' = 'Bilinmiyor - belki hiçbir şey, belki üretici özelliği.'
'scan.nothing' = 'İşlenecek etkin öğe kalmadı.'
'scan.review' = '{0} etkin öğe şimdi tek tek incelensin mi?'
'scan.keys' = 'D = devre dışı bırak (önerilir; cihazda kalır ama hiç çalışmaz), R = kullanıcı için kaldır (geri alınabilir), U = tamamen kaldır (kendi yüklediğiniz uygulamalar), Enter = atla, Q = dur.'
'scan.notfactory' = 'Ayrıca yüklenmiş - fabrika yazılımının parçası değil.'
'scan.done' = 'İnceleme bitti.'
'scan.updatenote' = 'Büyük yazılım güncellemeleri bazen devre dışı uygulamaları yeniden açar - güncellemeden sonra yeniden tarayın.'
'sec.fakesys' = '{0}: Android / Google sistem bileşeni gibi adlandırılmış ama ayrıca yüklenmiş - tipik bir kötü amaçlı yazılım kılığı.'
'sec.access' = '{0} erişilebilirlik iznine sahip: ekrandaki her şeyi okuyabilir ve düğmelere basabilir. Kendi seçtiğiniz başlatıcılar / tuş eşleyiciler için normal.'
'sec.notif' = '{0} tüm bildirimleri okuyabilir.'
'sec.admin' = '{0} cihaz yöneticisi (cihazı kilitleyebilir ve kaldırılmaya direnebilir).'
'sec.overlay' = '{0} diğer uygulamaların üzerinde görünebilir (açılır reklamların yaygın yolu).'
'sec.installer' = '{0} başka uygulama yükleme iznine sahip.'
'sec.sideload' = '{0} bir uygulama mağazası dışından yüklendi.'
'sec.vo1d' = 'Sistem bölümünde TV kutusu kötü amaçlı yazılımı Android.Vo1d dosyaları bulundu. Uygulamaları kapatmak bunu silmez - üreticinin resmi yazılımını yükleyin.'
'sec.root' = 'Cihaz rootlu ("su" var). Yalnızca kendiniz yaptıysanız sorun yok.'
'list.title' = 'Yüklü uygulamalar'
'list.reading' = 'Tüm yüklü uygulamalar okunuyor (birkaç saniye)...'
'list.legend' = 'ON / OFF / DEL = durum.  SYS = fabrika uygulaması, SYS+ = güncellenmiş fabrika uygulaması, USER = sonradan yüklenen.  Sarı = reklam/gereksiz, kırmızı = şüpheli.'
'list.status' = '{1} uygulamadan {0} tanesi gösteriliyor ({2}). {3} tanesinin açıklaması biliniyor.'
'list.textfilter' = 'Metin filtresi: "{0}"'
'list.f.USER' = 'sizin yükledikleriniz + işaretliler'
'list.f.ALL' = 'tüm uygulamalar'
'list.f.SYS' = 'fabrika uygulamaları'
'list.f.OFF' = 'devre dışı / kaldırılmış'
'list.find' = 'Metin ara'
'list.export' = 'CSV olarak dışa aktar'
'list.refresh' = 'Yenile'
'list.prompt' = 'Ayrıntı/işlemler için uygulama numarası veya bir harf'
'list.findprompt' = 'Aranacak metin (Enter = temizle)'
'list.nodesc' = 'Bu paket için bilinen açıklama yok.'
'list.essential' = 'Bu temel bir sistem bileşeni. Değiştirmek cihazı bozabilir.'
'cat.launchers' = 'Ana ekranlar (başlatıcılar)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Tarayıcılar'
'cat.media' = 'Video ve medya'
'cat.tools' = 'Araçlar'
'inst.title' = 'Faydalı uygulamalar yükle'
'inst.explain' = 'Bu bilgisayar her uygulamayı resmi kaynağından (geliştiricinin GitHub''ı, F-Droid veya resmi site) indirir ve doğrudan cihaza yükler. Play Store veya Google hesabı gerekmez. Bu uygulamalar Play Store''dan güncellenmez - güncellemek için bu seçeneği yeniden çalıştırın.'
'inst.prompt' = 'Yüklenecek numara(lar) (ör. 2 veya 2,7,9), B = geri'
'inst.skiptok' = '"{0}" atlandı'
'inst.already' = 'Zaten yüklü ({0}).'
'inst.update' = 'En son sürüm indirilip yeniden yüklensin mi (güncelleme)?'
'inst.abi' = 'İşlemci türü: {0}'
'inst.fdroid' = 'F-Droid: sürüm {0}'
'inst.fdroidnone' = 'F-Droid''de bu işlemci için derleme yok.'
'inst.ghrelease' = 'GitHub sürümü {0}, dosya {1}'
'inst.noapkasset' = 'En son GitHub sürümünde ({0}) APK dosyası yok.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'İndirme bulunamadı:'
'inst.downloading' = '{0} indiriliyor'
'inst.toosmall' = 'İndirilen dosya çok küçük - bu bir uygulama değil.'
'inst.saved' = 'Kaydedildi {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Cihaza yükleniyor...'
'inst.failed' = 'Yükleme başarısız:'
'inst.ok' = 'Yüklendi: {0}'
'inst.okupdate' = 'Yüklendi (mevcut uygulama güncellendi).'
'inst.updatenote' = 'Daha sonra güncellemek için bu seçeneği yeniden çalıştırın (ayarlar korunur).'
'inst.opennow' = 'Şimdi cihazda açılsın mı?'
'inst.tryplay' = 'Bunun yerine cihazda Play Store sayfası açılsın mı?'
'inst.playopen' = 'Play Store sayfası cihazda açık.'
'inst.e.sig' = 'Başka bir kaynaktan (ör. Play Store) farklı imzalı bir kopya yüklü. Önce onu kaldırın.'
'inst.e.abi' = 'Bu dosya farklı bir işlemci türü içindir.'
'inst.e.sdk' = 'Uygulama, cihazdakinden daha yeni bir Android sürümü gerektiriyor.'
'inst.e.space' = 'Yeterli boş alan yok. İnce ayarlar > önbellekleri temizle''yi deneyin veya uygulama kaldırın.'
'inst.e.downgrade' = 'Daha yeni bir sürüm zaten yüklü.'
'inst.e.parse' = 'Dosya geçerli bir uygulama değil, bozuk veya .apks / .xapk olarak yüklenmesi gereken bir paket.'
'apk.title' = 'Bu bilgisayardan uygulama dosyası yükle'
'apk.warn' = 'Yalnızca resmi siteden veya geliştiricinin GitHub''ından dosya yükleyin. Rastgele indirme sitelerindeki APK''lar reklam yazılımının ana kaynağıdır. Desteklenenler: .apk (bir veya birden çok parça birlikte), .apks ve .xapk paketleri.'
'apk.dialog' = 'Yüklenecek uygulama dosyasını/dosyalarını seçin'
'apk.typepath' = 'Pencerede dosya seçilmedi - dosyayı bu pencereye yapıştırabilir veya sürükleyebilirsiniz.'
'apk.path' = 'Dosya yolu (birden çok: "yol1" "yol2")'
'apk.notfound' = 'Dosya bulunamadı: {0}'
'apk.apkm' = '.apkm dosyaları APKMirror tarafından şifrelenir ve doğrudan yüklenmez - .apk veya .apks sürümünü indirin.'
'apk.confirm' = 'Şimdi yüklensin mi?'
'apk.multi' = 'Birden çok .apk dosyası: tek bir bölünmüş uygulama olarak birlikte yükleniyor.'
'apk.bundleparts' = 'Paket açıldı: bu cihaza uygun {0} parça yükleniyor.'
'apk.emptybundle' = 'Pakette uygulama dosyası yok.'
'apk.bundlefail' = 'Paket açılamadı:'
'apk.obb' = 'Ek oyun verileri (OBB) kopyalandı.'
'home.title' = 'Ana ekran (başlatıcı)'
'home.explain' = 'Reklamsız bir ana ekran seçin. Program onu bu bilgisayara indirir, yükler, Ana Sayfa düğmesini ona yönlendirir ve - varsayılan ekran Ana Sayfa düğmesini bırakmazsa - varsayılanı devre dışı bırakabilir (bellek tasarrufu, otomatik güvenlik kontrolüyle).'
'home.current' = 'Geçerli ana ekran: {0}'
'home.currentmark' = 'geçerli ana ekran'
'home.nohome' = 'acil durum yedeği - gerçek bir ana ekran değil!'
'home.otherinstalled' = 'Bu TV''de yüklü başka bir ana ekran uygulaması.'
'home.stockdisabled' = 'Devre dışı varsayılan ana ekran(lar): {0}'
'home.menu.disablestock' = 'Varsayılan ana ekranı şimdi kapat (geçerli başlatıcı kalır)'
'home.menu.restore' = 'Varsayılan ana ekranı yeniden aç'
'home.needother' = 'Önce başka bir başlatıcı kurun (listeden seçin).'
'home.installing' = '{0} yükleniyor...'
'home.notinstalled' = 'Başlatıcı yüklenemedi.'
'home.openonce' = 'İlk kurulumu bitirmesi için bir kez açılıyor (TV''deki istekleri kabul edin)...'
'home.setting' = 'Varsayılan ana ekran olarak ayarlanıyor...'
'home.isdefault' = '{0} artık varsayılan ana ekran uygulaması.'
'home.rejected' = 'Sistem başka bir varsayılan ana ekran uygulamasını kabul etmedi (Google TV''de normal).'
'home.testing' = 'Test: TV''nin Ana Sayfa düğmesine basılıyor...'
'home.works' = 'Ana Sayfa düğmesi yeni ana ekranı açıyor.'
'home.stillopens' = 'Ana Sayfa düğmesi hâlâ şunu açıyor: {0}'
'home.offerstock' = 'Varsayılan ana ekran hâlâ yüklü ve arka planda çalışıyor. Kapatmak bellek açar ve reklam / önerilerinin yüklenmesini durdurur.'
'home.disablestock.q' = 'Varsayılan ana ekran da kapatılsın mı?'
'home.options' = 'Varsayılan ana ekran Ana Sayfa düğmesini tutuyor. Çözüm seçin:'
'home.opt.disable' = 'Varsayılan ana ekranı kapat (en güvenilir, bellek açar; otomatik kontrol)'
'home.opt.override' = 'Varsayılanı tut, yeni başlatıcı Ana Sayfa düğmesini yakalasın (erişilebilirlik hizmeti)'
'home.opt.leave' = 'Olduğu gibi bırak'
'home.override.on' = 'Ana Sayfa düğmesi hizmeti açıldı.'
'home.override.projectivy' = 'Projectivy''de: Ayarlar > Genel > "Override current launcher" AÇIK olmalı.'
'home.override.tvlauncher' = 'TV Launcher ayarlarında "Home key override"ı açın.'
'home.override.manual' = 'Başlatıcının ayarlarını açın, Ana Sayfa düğmesi yakalamayı etkinleştirin, sonra Ana Sayfa''ya basın.'
'home.override.none' = '{0} için Ana Sayfa düğmesi hizmeti yok - 1. seçeneği kullanın.'
'home.notahome' = '{0} bir ana ekran uygulaması değil.'
'home.nostock' = 'Etkin varsayılan ana ekran yok.'
'home.disablestock.title' = 'Varsayılan ana ekranı kapat'
'home.stocklist' = 'Devre dışı bırakılacak: {0}'
'home.disablestock.warn' = 'Varsayılan ekranın önerilerini, reklamlarını ve üretici kısayollarını kaybedersiniz (Google TV''de profil seçimi ve "Sizin için" sekmesi de). Uygulamalar, Play Store, girişler ve sesli arama çalışmaya devam eder. Ayarlar''ı bundan sonra yeni başlatıcıdan açmanız gerekir.'
'home.settingsvisible' = 'TV Ayarları uygulama listesinde, yeni başlatıcı onları açabilir.'
'home.settingshidden' = 'TV Ayarları uygulama listesinde DEĞİL. Kendi Ayarlar düğmesi olan bir başlatıcı kullanın (Projectivy''de var) veya ana menü E > Ayarları aç.'
'home.emergencynote' = 'Bir sorun olursa: ana menü [E] ACİL DURUM varsayılan ana ekranı yeniden açar.'
'home.disablestock.confirm' = 'Şimdi kapatılsın mı?'
'home.stockoff' = 'Varsayılan ana ekran kapatıldı ({0} uygulama). Yeni başlatıcı artık ana ekranınız.'
'home.safety' = 'Güvenlik kontrolü başarısız: yeni başlatıcı devralmadı. Varsayılan ana ekran yeniden açılıyor...'
'home.restoredstock' = 'Varsayılan ana ekran geri getirildi.'
'emerg.title' = 'ACİL DURUM - ana ekran yok / Ayarlar yok'
'emerg.explain' = 'TV siyah ekran veya "ana ekran uygulaması yok" gösteriyorsa ya da Ayarlar açılmıyorsa kullanın (örneğin varsayılan başlatıcıyı elle kapattıktan sonra).'
'emerg.noconn' = 'Bağlı değil. Modeminizin cihaz listesinde TV''nin IP''sini bulun ve "TV''nin IP adresini gir"i kullanın. "Kablosuz hata ayıklama" kullandıysanız ağ aramasını kullanın (rastgele portu bulur). Bağlantı olmadan: kumandanın Ayarlar / dişli düğmesine, Kaynak düğmesinin paneline basın ya da Asistan''a "ayarları aç" deyin, ardından Ayarlar > Uygulamalar > Tüm uygulamalar > Sistem uygulamalarını göster > ana ekran uygulamanız > Etkinleştir.'
'emerg.opt.home' = 'Varsayılan ana ekran(lar)ı yeniden aç ve Ana Sayfa düğmesini düzelt'
'emerg.opt.settings' = 'Ayarlar''ı şimdi ekranda aç'
'emerg.opt.undoall' = 'Bu programın yaptığı değişiklikleri geri al'
'emerg.enabled' = 'Yeniden açıldı: {0}'
'emerg.result' = '{0} varsayılan uygulama yeniden açıldı. Ekranda şimdi: {1}'
'emerg.settingsopen' = 'Ayarlar şimdi TV''de açık olmalı.'
'tw.title' = 'İnce ayarlar'
'tw.dns' = 'Özel DNS ile tüm cihazda reklamları engelle'
'tw.cec' = 'HDMI-CEC: diğer cihazların TV''yi açmasını engelle'
'tw.anim' = 'Animasyon hızı (daha hızlı menüler)'
'tw.cache' = 'Tüm uygulamaların önbelleğini temizle (alan açar, güvenli)'
'tw.privacy' = 'Gizlilik ayarları kontrol listesi'
'tw.anim.off' = 'kapalı'
'tw.anim.normal' = 'normal'
'tw.anim.done' = '3 animasyon ayarından {0} tanesi değiştirildi.'
'tw.cache.done' = 'Uygulama önbellekleri temizlendi.'
'dns.old' = 'Özel DNS için Android 9 veya üstü gerekir.'
'dns.current' = 'Şu an: mod={0}, sunucu={1}'
'dns.explain' = 'Özel DNS, tüm cihazın web adreslerini reklam ve izleme alan adlarını engelleyen bir filtre sunucusu üzerinden çözmesini sağlar - her uygulamada. Videoyla aynı sunuculardan gelen reklamları (YouTube) engellemez. Bir şey çalışmazsa "kapalı"yı seçin.'
'dns.adguard' = 'reklam ve izleyicileri engeller'
'dns.mullvad' = 'reklam ve izleyicileri engeller'
'dns.custom' = 'Özel DNS-over-TLS ana bilgisayar adı'
'dns.off' = 'Kapalı (normal DNS)'
'dns.hostprompt' = 'Ana bilgisayar adı (ör. dns.example.com)'
'dns.badhost' = 'Bu geçerli bir ana bilgisayar adı değil.'
'dns.ok' = 'Özel DNS {0} olarak ayarlandı.'
'dns.fail' = 'Cihaz ayarı kabul etmedi.'
'dns.offok' = 'Özel DNS kapatıldı.'
'cec.state' = 'CEC açık: {0}  HDMI komutuyla açılma: {1}  (genel ayarlar: {2} / {3})'
'cec.explain' = 'Konsollar, ses çubukları, alıcılar ve bazı bilgisayarlar TV''yi açan HDMI-CEC komutları gönderir. Üreticilerin bunun için kendi menüsü olabilir (T-Link, Bravia Sync, Anynet+...) - onu da kontrol edin.'
'cec.nowake' = 'CEC açık kalsın ama cihazlar TV''yi açamasın'
'cec.off' = 'HDMI-CEC''i tamamen kapat'
'cec.on' = 'HDMI-CEC''i tamamen yeniden aç'
'cec.done' = 'Tamam.'
'cec.fail' = 'Bu TV, bu değişikliğe bilgisayardan izin vermiyor - kendi menüsünü kullanın.'
'priv.1' = '1. Ayarlar > Gizlilik > Reklamlar: reklam kimliğini silin veya sıfırlayın ve kişiselleştirilmiş reklamları reddedin.'
'priv.2' = '2. Ayarlar > Gizlilik > Kullanım ve teşhis: kapatın.'
'priv.3' = '3. Ayarlar > Gizlilik > Konum: gerekmiyorsa kapatın.'
'priv.4' = '4. Üreticinin gizlilik menüleri (genelde Ayarlar > Gizlilik, Sistem veya "Kullanıcı sözleşmesi"): "izleme bilgisi", ACR / içerik tanıma ve "deneyim iyileştirme" programlarına verdiğiniz onayı geri çekin.'
'priv.5' = '5. Google TV: Ayarlar > Hesaplar > hesabınız > "Yalnızca uygulamalar modu" tüm öneri satırlarını kaldırır.'
'priv.6' = '6. Ayarlar > Uygulamalar > Güvenlik > Bilinmeyen kaynaklar: gerekmedikçe hiçbir uygulamanın başka uygulama yüklemesine izin vermeyin.'
'undo.title' = 'Değişiklikleri geri al'
'undo.none' = 'Bu cihaz için geri alınacak bir şey yok.'
'undo.all' = 'Tümünü geri al'
'undo.one' = 'Tek tek'
'undo.pick' = 'Numara seç'
'undo.pickprompt' = 'Geri alınacak numaralar (ör. 1,3)'
'undo.ask' = '{0} {1} geri alınsın mı?'
'undo.done' = 'Geri alındı: {0} {1}'
'undo.fail' = 'Geri alınamadı: {0} {1}'
'undo.noapk' = '{0} için APK yedeği yok - kaynağından yeniden yükleyin (Uygulama yükle menüsü veya Play Store).'
'undo.restartnote' = 'Bazı değişiklikler ancak yeniden başlatmadan sonra tam etkili olur.'
'restore.title' = 'Uygulama durumlarını yedekten geri yükle'
'restore.none' = 'Yedek bulunamadı.'
'restore.pick' = 'Yedek numarası (Enter = iptal)'
'restore.nothing' = 'Yedek alındığında açık olan tüm uygulamalar hâlâ açık.'
'restore.count' = 'Yedek alındığında açık olan {0} uygulama artık açık değil:'
'restore.confirm' = 'Hepsi yeniden açılsın mı?'
'con.title' = 'ADB komut konsolu'
'con.warn' = 'UYARI: buraya yazılan komutlar güvenlik ağı olmadan doğrudan cihaza gider. Bazıları (uninstall, clear, settings put, rm, wipe...) geri alınamaz olabilir veya cihazı kullanılamaz hale getirebilir ve geri alma için KAYDEDİLMEZ. Yalnızca anladığınız komutları çalıştırın.'
'con.help' = 'Bir adb komutu yazın (ör. "shell pm list packages", "reboot") veya doğrudan cihaz kabuk komutu (ör. "pm list packages -d", "dumpsys battery"). "adb" ve cihaz otomatik eklenir. Esc çalışan komutu durdurur (ör. logcat). Çıkmak için exit yazın.'
'con.accept' = 'Anladım - konsol açılsın mı?'
'con.nointeractive' = 'Etkileşimli kabuk burada desteklenmez - komutları doğrudan yazın.'
'con.nos' = 'Cihaz otomatik seçilir - "-s" yazmayın.'
'con.danger' = 'Bu komut cihazda bir şeyleri değiştirebilir veya silebilir ve geri alınamayabilir.'
'con.runanyway' = 'Yine de çalıştırılsın mı?'
'con.stopped' = 'Durduruldu.'
'main.files' = 'Bu bilgisayardan TV''nin İndirilenler klasörüne dosya gönder'
'files.title' = 'TV''ye dosya gönder'
'files.explain' = 'Bu bilgisayardaki dosyaları veya klasörleri cihazın İndirilenler klasörüne (/sdcard/Download) kopyalar. Video, müzik, fotoğraf, APK, belge - her tür dosya. Bir dosya yöneticisiyle (ör. Material Files) veya VLC ya da Kodi gibi bir oynatıcıyla açın.'
'files.pickfiles' = 'Dosya seç'
'files.pickfolder' = 'Tüm klasörü seç'
'files.show' = 'TV''nin İndirilenler klasörünün içeriğini göster'
'files.dialog' = 'Gönderilecek dosyaları seçin'
'files.folderdialog' = 'Gönderilecek klasörü seçin'
'files.space' = 'TV''deki boş alan: {0} GB. Gönderilecek: {1} MB.'
'files.nospace' = 'TV''de muhtemelen yeterli boş alan yok.'
'files.esc' = 'Büyük dosyalar zaman alabilir. Esc geçerli dosyayı iptal eder.'
'files.sending' = '{0} gönderiliyor ...'
'files.ok' = 'Gönderildi: {0}'
'files.fail' = 'Gönderilemedi: {0}'
'files.done' = '{0} öğe artık TV''de {1} içinde.'
'files.where' = 'TV''de: bir dosya yöneticisi ("Faydalı uygulamalar yükle"deki Material Files) veya VLC / Kodi açıp Download''a gidin.'
'files.listing' = 'TV''de {0} içeriği:'
'cat.games' = 'Oyunlar ve oyun yayını'
'inst.matvt.setup' = 'MATVT kuruluyor: önce diğer uygulamaların üzerinde gösterme izni, sonra hizmeti açılıyor...'
'inst.matvt.ok' = 'MATVT hazır. Kumandadaki Info düğmesi (veya ayarladığınız tuş) imleci gösterir / gizler. Kumanda yanıt vermezse ATools > Geri al''ı kullanın ya da USB fare takıp Ayarlar > Erişilebilirlik''te MATVT''yi kapatın.'
'inst.matvt.fail' = 'MATVT kurulumu otomatik tamamlanamadı. TV''de: önce Ayarlar > Uygulamalar > Özel uygulama erişimi > Diğer uygulamaların üzerinde göster > MATVT: izin ver; ancak sonra Ayarlar > Erişilebilirlik > MATVT: aç.'
'dev.title' = 'Hangi tür cihazla çalışıyorsunuz?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV kutuları...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind ve Alisa''lı diğer TV''ler)'
'dev.salute' = 'Salute TV - Sber  (StarOS TV''ler, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, Fire TV Edition TV''ler)'
'dev.phone' = 'Android akıllı telefon veya tablet  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Diğer TV sistemi (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - neler yapılabilir'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Android telefon / tablet'
'dev.detected' = 'Bağlı cihaz şuna benziyor: {0}.'
'dev.switch' = 'Bu cihaz türüne geçilsin mi (önerilir)?'
'main.devtype' = 'Cihaz türü: {0}'
'main.changedev' = 'Cihaz türünü değiştir'
'other.title' = 'Diğer TV sistemleri'
'other.why' = 'Samsung Tizen, LG webOS, Roku ve Hisense VIDAA uygulamalarının bilgisayardan yönetilmesine izin vermez (ADB yok). Geliştirici araçları üretici hesabı ister ve sistem uygulamalarını kaldıramaz veya kapatamaz - bu yüzden ATools onları temizleyemez. Ancak menülerinden izleme ve reklamları kapatabilirsiniz (adlar modele ve yıla göre değişir):'
'other.tizen' = 'Samsung (Tizen): Ayarlar > Destek (veya Genel ve Gizlilik) > Şartlar ve Gizlilik: İzleme Bilgisi Hizmetleri, İlgi Alanına Dayalı Reklamlar ve Ses Tanıma Hizmetlerini kapatın.'
'other.webos' = 'LG (webOS): Ayarlar > Tüm Ayarlar > Genel > Sistem > Ek Ayarlar: Live Plus ve Ana Ekran Tanıtımını kapatın. Kullanıcı Sözleşmeleri''nde İzleme Bilgisi, Ses Bilgisi ve İlgi Alanına Dayalı Reklamlar onayını geri çekin.'
'other.roku' = 'Roku: Ayarlar > Gizlilik > Smart TV deneyimi: "TV girişlerinden bilgi kullan"ı kapatın. Ayarlar > Gizlilik > Reklamcılık: "Reklam takibini sınırla"yı açın.'
'other.vidaa' = 'Hisense (VIDAA): Ayarlar > Sistem / Destek > Gizlilik: izleme bilgisini (Akıllı İçerik / ACR) ve reklam kişiselleştirmeyi kapatın.'
'other.router' = 'Bu TV''ler için en iyi reklam engelleyici: modeminizin DNS''ini AdGuard DNS (94.140.14.14 ve 94.140.15.15) gibi reklam engelleyen bir DNS yapın veya Pi-hole / AdGuard Home kullanın. Bu, evdeki tüm cihazlarda reklam ve izlemeyi engeller.'
'other.android' = 'TV''niz aslında Android TV / Google TV, YaOS, Salute TV veya Fire OS çalıştırıyorsa o türü seçin - ATools''taki her şey çalışır.'
'help.phone.1' = 'Ayarlar > Telefon hakkında: geliştirici olduğunuz söylenene kadar "Derleme numarası"na 7 kez dokunun (Xiaomi: "MIUI sürümü" / "OS sürümü"; Samsung: Telefon hakkında > Yazılım bilgileri > Yapım numarası).'
'help.phone.2' = 'Ayarlar > Sistem > Geliştirici seçenekleri (Xiaomi: Ek ayarlar > Geliştirici seçenekleri): "USB hata ayıklama"yı açın. Xiaomi uygulama yüklemek için ayrıca "USB hata ayıklama (Güvenlik ayarları)" ve "USB ile yükle" ister (Mi hesabı ve SIM kart gerekir).'
'help.phone.3' = 'Telefonu USB kablosuyla bağlayın (sorarsa "Dosya aktarımı"nı seçin) ve [4] USB seçeneğini kullanın. Ya da "Kablosuz hata ayıklama"yı (Android 11+) [3] seçeneğiyle kullanın - telefon ve bilgisayar aynı Wi-Fi''de.'
'help.phone.4' = 'Telefonda "USB hata ayıklamaya izin verilsin mi?"yi kabul edip "Bu bilgisayardan her zaman izin ver"i işaretleyin.'
'help.phone.5' = 'Windows telefonu görmüyorsa: başka kablo / USB portu deneyin; Samsung için Samsung USB sürücüsü, diğer markalar için Google USB sürücüsü gerekebilir.'
'help.yaos.1' = 'Ayarlar > Cihaz > Hakkında (adlar değişir): geliştirici seçeneklerini açmak için derleme numarasına 7 kez OK''a basın, sonra "USB hata ayıklama" / "ADB"yi açın.'
'help.yaos.2' = '2025+ yazılımlarda bu anahtar çoğu zaman yoktur. Birçok YaOS TV (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) mühendislik menüsü olan CVTE kartları kullanır: Menu düğmeli bir IR kumandayla Menu''yü ~1 sn basılı tutun, bırakın, Sol Yukarı Sol Yukarı, sonra Geri''ye basın (diğer kodlar: Menu 1 1 4 7 veya Kaynak 2 5 8 0). Sonra DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'TEHLİKE: mühendislik menüsünde başka hiçbir şeye dokunmayın - Panel Type, LVDS, Shipping / Board Init ve Aging mode görüntüyü kalıcı olarak bozabilir.'
'help.yaos.4' = 'ADB''yi açtıktan sonra TV''nin fişini ~10 saniye çekin. Abonelikle / taksitle alınan TV''ler ödeme bitene kadar uygulama yüklemeyi engeller.'
'help.yaos.5' = 'TV''nin IP''sini ağ ayarlarından veya modemden bulun, sonra [1] veya [2] ile bağlanın. Not: YaOS devre dışı uygulamaları gecikmeyle kaydeder - fişi çekmek yerine ATools''un Yeniden başlat''ını kullanın (bekler).'
'help.salute.1' = 'StarOS 1.71+: Ayarlar > Hakkında''dan cihaz kimliğini kopyalayın, aynı Sber ID ile developers.sber.ru/studio''ya girin, cihazı "Cihazlarım"a ekleyin, orada ADB''yi açıp TV''yi yeniden başlatın.'
'help.salute.2' = 'Android 13 üzerinde SberBox / StarOS: derleme numarasına 7 kez dokunun, sonra Wi-Fi hata ayıklamayı açın. 5555 portu her yeniden başlatmada kapanır - her seferinde yeniden açın.'
'help.salute.3' = 'Salute TV ana ekranı asla kapatılmamalıdır (sonsuz kurtarma döngüsü). ATools onu yalnızca bir başlatıcının Ana Sayfa düğmesi hizmetiyle değiştirir.'
'help.fire.1' = 'Ayarlar > Fire TV''m > Hakkında: geliştirici olduğunuz söylenene kadar cihaz adına 7 kez OK''a basın.'
'help.fire.2' = 'Ayarlar > Fire TV''m > Geliştirici seçenekleri: "ADB hata ayıklama"yı açın.'
'help.fire.3' = 'IP adresi: Ayarlar > Fire TV''m > Hakkında > Ağ. Fire OS, Amazon ana ekranının kapatılmasına izin vermez; ATools bir başlatıcının Ana Sayfa düğmesi hizmetini kullanır.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Ayarlar > Şifreler ve güvenlik > Yetkilendirme ve iptal: "msa"yı iptal edin. Ayarlar > Şifreler ve güvenlik > Gizlilik > Reklam hizmetleri: kişiselleştirilmiş reklamları kapatın. Dosya Yöneticisi, Güvenlik, Müzik, Video, Temalar, İndirilenler ve Temizleyici''nin ayarlarını açıp "Öneri al"ı kapatın.'
'privp.samsung' = 'Samsung: Ayarlar > Gizlilik > Özelleştirme Hizmeti: kapalı. Ayarlar > Gizlilik > Diğer gizlilik ayarları > Reklamlar: reklam kimliğini silin. Ana ekrana uzun basın > sağa kaydırın: Samsung Free''yi kapatın. Galaxy Store ve Samsung uygulamalarında pazarlama bildirimlerini kapatın.'
'privp.oppo' = 'OPPO / Realme / OnePlus: Dosya Yöneticisi, Müzik, Video, Tema Mağazası, App Market ve tarayıcı ayarlarında "Öneri al" / "İçerik önerileri"ni kapatın; Ayarlar > Gizlilik > Reklamlar: kapalı.'
'privp.vivo' = 'Vivo: i Manager, V-Appstore ve tarayıcı ayarlarında önerileri kapatın; Ayarlar > Güvenlik ve gizlilik > Reklamlar: kapalı.'
'privp.transsion' = 'Tecno / Infinix / itel: Phone Master, Palm Store ve Phoenix''te bildirim ve önerileri kapatın. Transsion sistem telemetrisi *.shalltry.com ve *.transsion-os.com''a gider - bu alan adlarını RethinkDNS ile engelleyin (özel engel listesi).'
'privp.general' = 'Tüm telefonlar: Ayarlar > Google > Reklamlar: reklam kimliğini silin. Reklam engelleyen Özel DNS''i açın (İnce ayarlar > 1) - kaldırılamayan sistem uygulamalarındaki reklamların çoğunu kaldırır. Kalması gereken ama reklam gösteren bir uygulamanın internetini RethinkDNS güvenlik duvarıyla kesin (Faydalı uygulamalar yükle).'
'uad.loading' = 'Topluluk temizlik listesi güncelleniyor (Universal Android Debloater, ~3 MB)...'
'uad.failed' = 'Topluluk listesi alınamadı - ATools''un kendi listeleriyle devam ediliyor.'
'uad.count' = 'Topluluk listesi: {0} bilinen paket.'
'scan.uadcat' = 'Topluluk listesi'
'scan.uadsum' = 'Topluluk listesi: {0} yüklü uygulama daha "kaldırılması önerilir", {1} tanesi "ileri düzey" olarak işaretli.'
'scan.uadreview' = 'Topluluk listesindeki {0} "önerilen" uygulama şimdi incelensin mi?'
'scan.uadadv' = '{0} "ileri düzey" uygulama da incelensin mi (genelde güvenli ama kullandığınız özellikleri kaldırabilir)?'
'lbl.repl' = 'Yerine (Faydalı uygulamalar yükle''de):'
'list.factory' = 'Servis / fabrika menüsü - asla açmayın (fabrika ayarlarını değiştirebilir veya girişleri bozabilir).'
'home.notallowed' = 'Bu sistemde varsayılan ana ekran kapatılmamalıdır (kurtarma / açılış döngüsü riski). Yeni başlatıcı Ana Sayfa düğmesini erişilebilirlik hizmetiyle devralır.'
'home.wifiowner' = 'Kayıtlı Wi-Fi ağları {0} uygulamasına ait - kapatmak onları siler. İptal edildi.'
'reboot.sync' = 'Android''in değişiklikleri kaydetmesi için yeniden başlatmadan önce 15 saniye bekleniyor...'
'dns.tvnote' = 'Bazı TV''lerde (özellikle YaOS / Salute TV ve bazı yayın uygulamalarında) Özel DNS hizmetleri bozar - bir şey çalışmazsa Kapalı''yı seçin.'
'cat.adblock' = 'Reklam engelleme'
'cat.replace' = 'Sistem uygulamalarının reklamsız alternatifleri'
'restore.thisdev' = 'bu cihaz'
'restore.showall' = 'Tüm cihazların yedeklerini göster'
'restore.nonefordev' = 'Bu cihazın henüz yedeği yok - tüm cihazların yedekleri gösteriliyor (yalnızca bu cihazda bulunan uygulamalar yeniden açılır).'
'main.mic' = 'Mikrofon: hangi uygulamalar dinleyebilir, aç / kapat'
'mic.title' = 'Mikrofon'
'mic.explain' = 'Aşağıdaki her uygulama Android''den mikrofon izni istedi. ON = çalıştığında kayıt yapabilir; OFF neden yapamadığını gösterir. Değişiklikler kaydedilir ve geri alınabilir (ana menü 9).'
'mic.tvnote' = 'Çoğu TV''de mikrofon kumandadadır: ses düğmesi sesi sesli asistan uygulamasına gönderir (aşağıda işaretli). O uygulamayı engellemek sesli aramayı kapatır.'
'mic.reading' = 'Mikrofon erişimi kontrol ediliyor...'
'mic.sys.on' = 'Sistem mikrofon anahtarı: ON'
'mic.sys.off' = 'Sistem mikrofon anahtarı: OFF - hiçbir uygulama kayıt yapamaz'
'mic.sys.turnoff' = 'Sistem mikrofon anahtarını kapat (tüm uygulamaları bir anda engeller)'
'mic.sys.turnon' = 'Sistem mikrofon anahtarını aç'
'mic.summary' = '{0} uygulama mikrofonu kullanabilir, {1} kullanamaz.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (uygulama devre dışı)'
'mic.off.revoked' = 'OFF (izin kaldırıldı)'
'mic.off.blocked' = 'OFF (engellendi)'
'mic.main' = 'sesli asistan'
'mic.lastused' = 'son kullanım {0} önce'
'mic.inuse' = 'ŞU AN MİKROFONU KULLANIYOR'
'mic.none' = 'Mikrofon isteyen yüklü uygulama yok.'
'mic.prompt' = 'Ayrıntı için uygulama numarası veya bir harf'
'mic.allon' = 'Engellenen tüm uygulamalara mikrofonu yeniden izin ver (devre dışı sesli asistanları açar)'
'mic.alloff' = 'Temel olanlar (aramalar, Bluetooth) dışındaki tüm uygulamalar için mikrofonu engelle'
'mic.allow' = 'Mikrofona izin ver'
'mic.block' = 'Mikrofonu engelle (uygulama çalışmaya devam eder, sadece kayıt yapamaz)'
'mic.allowed' = 'Mikrofona izin verildi: {0}'
'mic.blocked' = 'Mikrofon engellendi: {0}'
'mic.failed' = 'Cihaz {0} için değişikliği kabul etmedi.'
'mic.essential' = 'Aramalar / Bluetooth kulaklıklar için gerekli - değiştirilmedi.'
'mic.perm' = 'İzin: {0}'
'mic.op' = 'Engel anahtarı (app-ops): {0}'
'mic.granted' = 'verildi'
'mic.notgranted' = 'verilmedi'
'mic.sys.failed' = 'Cihaz değişikliği kabul etmedi (bu modelde sistem mikrofon anahtarı olmayabilir).'
'mic.done' = 'Tamam: {0} uygulama değiştirildi.'
'inst.tvbro.tip' = 'TV Bro: reklam engelleme varsayılan olarak açık (Ayarlar > Reklam engelleme: filtre listeleri, aç / kapat). Kendini GitHub sayfasından günceller - Play Store gerekmez.'
'main.wake' = 'TV neden kendi kendine açıldı? (açılma kontrolü)'
'main.remote' = 'Kumanda ve bilgisayar klavyesinden yazma'
'main.net' = 'İnternet kullanımı: hangi uygulamalar veri gönderip alıyor'
'main.bg' = 'Arka plan etkinliği: kullanılmayan uygulamaları çalıştırma'
'main.perms' = 'İzinler: kamera, konum, kişiler, dosyalar, yer paylaşımı...'
'wake.title' = 'Açılma kontrolü: TV neden açıldı?'
'wake.reading' = 'TV''nin güç, HDMI-CEC ve olay günlükleri okunuyor...'
'wake.uptime' = 'Son açılıştan beri {0} çalışıyor. Açılış nedeni: {1}'
'wake.recentboot' = 'TV {0} önce yeniden başladı - yeniden başlatma (örneğin gece güncellemesi) kendi kendine açılma gibi görünebilir.'
'wake.power' = 'Android güç hizmeti:'
'wake.reason.hdmi' = 'Son açılma HDMI-CEC''den geldi: bağlı bir cihaz TV''nin açılmasını istedi.'
'wake.reason.button' = 'Son açılma bir düğmeden geldi (kumanda veya TV).'
'wake.reason.app' = 'Son açılmayı bir uygulama veya sistem hizmeti istedi (yayınlama, Google Home, zamanlayıcı...).'
'wake.cec' = 'Bağlı cihazlardan gelen HDMI-CEC "aç" komutları:'
'wake.cec.none' = 'TV''nin son günlüğünde HDMI-CEC "aç" komutu yok.'
'wake.cec.from' = '{0} açma komutu, gönderen: {1}'
'wake.dev.play' = 'bir oynatıcı (bilgisayar, konsol, TV kutusu)'
'wake.dev.rec' = 'bir kaydedici'
'wake.dev.tuner' = 'bir uydu alıcısı / tuner'
'wake.dev.audio' = 'bir ses çubuğu / AV alıcısı'
'wake.dev.other' = 'başka bir HDMI cihazı'
'wake.screen' = 'Son ekran açma / kapama olayları:'
'wake.screen.none' = 'Olay günlüğünde ekran açma / kapama kaydı yok (yalnızca son birkaç saati tutar).'
'wake.alarms' = 'TV''nin işlemcisini en sık uyandıran uygulamalar (açılıştan beri):'
'wake.tips' = 'Diğer yaygın nedenler: evdeki bir telefondan yayınlama veya "TV''de izle" (dahili Chromecast TV''yi açabilir), Google Home rutinleri, TV''nin açılma zamanlayıcısı, ağ bekleme modu (güç ayarlarında "Wi-Fi / LAN ile aç") ve gece yüklenen güncellemeler.'
'wake.opt.cec' = 'HDMI-CEC ayarları (cihazların TV''yi açmasını engelle)'
'wake.opt.bg' = 'Uygulamaların arka plan etkinliğini kısıtla'
'remote.title' = 'Kumanda'
'remote.help' = 'Oklar = hareket, Enter = Tamam, Esc / Geri tuşu = Geri, Home veya H = Ana sayfa, + / - = ses, M = sessiz, Boşluk veya P = oynat / duraklat, I = bilgi, S = ayarlar, T = metin yaz, Delete = karakter sil, Q = çıkış.'
'remote.typeprompt' = 'TV''de yazılacak metin (Enter = gönder, boş = iptal)'
'remote.ascii' = 'TV''nin metin girişi yalnızca Latin harfleri, rakamlar ve sembolleri kabul eder - diğer karakterler atlandı.'
'remote.sent' = '{0} karakter yazıldı.'
'net.title' = 'Uygulama başına internet kullanımı'
'net.reading' = 'Ağ istatistikleri okunuyor...'
'net.none' = 'Bu cihaz uygulama başına ağ istatistiği vermiyor.'
'net.since' = '{0} tarihinden beri veriler. Uygulama başına indirme (v) / yükleme (^), tüm ağlar:'
'net.explain' = 'Yayın uygulamalarının çok indirmesi normaldir. Hiç kullanmadığınız veya işaretli (sarı) uygulamaların veri yüklemesi genellikle telemetri ya da reklam demektir.'
'net.total' = 'Toplam: {0} indirildi, {1} yüklendi.'
'net.prompt' = 'İşlemler için uygulama numarası veya bir harf'
'net.uid' = 'sistem kullanıcısı {0}'
'bg.title' = 'Arka plan etkinliği'
'bg.explain' = 'Kısıtlanan uygulamalar arka planda hizmet veya görev çalıştıramaz ve kendi kendine başlayamaz; açtığınızda normal çalışır. Devre dışı bırakılamayan fabrika uygulamaları için kullanışlıdır. Kaydedilir - ana menü 9 ile geri alınır.'
'bg.reading' = 'Arka plan ayarları okunuyor...'
'bg.restricted' = 'KISITLI'
'bg.normal' = 'normal'
'bg.none' = 'Önerilen uygulama yok - herhangi bir uygulamayı bulmak için S''yi kullanın.'
'bg.restrictall' = 'Önerilen tüm uygulamaları kısıtla'
'bg.unrestrictall' = 'Tüm arka plan kısıtlamalarını kaldır'
'bg.search' = 'Yüklü herhangi bir uygulamayı bul'
'bg.searchprompt' = 'Paket adının bir kısmı'
'bg.nomatch' = 'Eşleşen yüklü uygulama yok.'
'bg.done.on' = 'Arka plan kısıtlandı: {0}'
'bg.done.off' = 'Arka plana izin verildi: {0}'
'bg.failed' = 'Cihaz {0} için değişikliği kabul etmedi.'
'bg.skip' = '{0}: atlandı (ana ekran, klavye, sesli asistan, ATools ile yüklenmiş veya temel).'
'bg.count' = '{0} uygulama değiştirildi.'
'perm.title' = 'İzinler'
'perm.explain' = 'Hangi uygulamaların hassas özellikleri kullanabildiği. Uygulamalarını görmek için bir grup seçin. Engelleme izni geri alır ve app-ops''ta da engeller, böylece uygulama izni kolayca geri alamaz. Kaydedilir - ana menü 9 ile geri alınır.'
'perm.reading' = 'İzinler okunuyor...'
'perm.g.camera' = 'Kamera'
'perm.g.location' = 'Konum'
'perm.g.contacts' = 'Kişiler'
'perm.g.files' = 'Fotoğraflar, videolar ve dosyalar'
'perm.g.overlay' = 'Diğer uygulamaların üzerinde göster'
'perm.g.install' = 'Başka uygulama yükleme'
'perm.g.sms' = 'SMS mesajları'
'perm.g.calls' = 'Arama kayıtları'
'perm.g.phone' = 'Telefon kimliği (IMEI, numara)'
'perm.g.mic' = 'Mikrofon (Mikrofon ekranını açar)'
'perm.count' = '{0} erişimli, {1} erişimsiz'
'perm.access' = 'ERİŞİM'
'perm.blocked' = 'erişim yok'
'perm.none' = 'Bunu isteyen yüklü uygulama yok.'
'perm.allow' = 'İzin ver'
'perm.block' = 'Engelle'
'perm.allowed' = 'İzin verildi: {0}'
'perm.blockdone' = 'Engellendi: {0}'
'perm.blockall' = 'Listedeki temel olanlar dışındaki tüm uygulamalar için engelle'
'mic.rec' = 'Konuşma tanıma: sesi metne hangi uygulama çeviriyor'
'mic.rec.title' = 'Konuşma tanıma'
'mic.rec.explain' = 'SmartTube gibi uygulamalar sesinizi metne çevirmesi için bu uygulamaya gönderir. Google''ın tanıyıcısı Google TV Home gerektirebilir; FUTO Voice Input gibi çevrimdışı bir tanıyıcı onsuz çalışır. Kaydedilir - ana menü 9 ile geri alınır.'
'mic.rec.current' = 'Geçerli konuşma tanıyıcı: {0}'
'mic.rec.none' = 'Bu cihazda konuşma tanıyıcı bulunamadı.'
'mic.rec.done' = 'Konuşma tanıyıcı {0} olarak ayarlandı.'
'inst.futo.tip' = 'FUTO Voice Input: kurulumu bitirmek ve konuşma modelini indirmek için cihazda bir kez açın. Ardından Mikrofon > V (konuşma tanıma) bölümünden seçin. Android sesli giriş için hangi uygulamanın kullanılacağını sorarsa FUTO Voice Input''u seçin. Hiçbir şey duymazsa TV kumandanın mikrofonunu ona iletmiyordur - aynı yerden Google''a geri dönün.'
'main.open' = 'TV''de bir uygulama aç'
'open.title' = 'Uygulama aç'
'open.prompt' = 'Açmak için uygulama numarası veya listeyi süzmek için metin (Enter = geri)'
'open.filter' = 'Süzgeç: "{0}" ({1} uygulama)'
'open.none' = 'Eşleşen uygulama yok.'
'con.exit' = 'Ana menüye dönmek için: exit yazın, boş satırda Esc''ye ya da Ctrl+C''ye basın. Yukarı / aşağı oklar = önceki komutlar.'
}


$Script:Strings['uk'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[Т/н]'
'yn.no' = '[т/Н]'
'yn.invalid' = 'Відповідайте т (так) або н (ні).'
'key.invalid' = 'Виберіть одне з:'
'pause' = 'Натисніть Enter, щоб продовжити'
'choice' = 'Ваш вибір'
'back' = 'Назад'
'cancelled' = 'Скасовано.'
'invalid.number' = 'Неправильний номер.'
'continue.anyway' = 'Продовжити все одно?'
'installed' = 'встановлено'
'downloading' = 'Завантаження...'
'download.failed' = 'Не вдалося завантажити:'
'report.saved' = 'Збережено: {0}'
'log.fail' = 'Не вдалося записати журнал змін.'
'tv.refused' = 'Телевізор відмовив:'
'bye' = 'Від''єднано. Для безпеки можна знову вимкнути «Налагодження USB» на телевізорі (Налаштування > Система > Параметри розробника).'
'start.reconnect' = 'Повторне підключення до останнього телевізора ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB - офіційний інструмент Google для зв''язку з пристроями Android. Це портативна папка (близько 7 МБ), яка розпаковується поруч із програмою - у Windows нічого не встановлюється. Завантажуючи її, ви приймаєте ліцензію Google Platform-Tools.'
'adb.download' = 'Завантажити зараз?'
'adb.needed' = 'Для цієї дії потрібен ADB.'
'adb.notfound' = 'Після розпакування adb.exe не знайдено.'
'adb.ready' = 'ADB готовий.'
'adb.sigok' = 'Підпис adb.exe дійсний ({0}).'
'adb.signo' = 'Не вдалося перевірити підпис adb.exe ({0}).'
'find.nolan' = 'Не знайдено адаптера домашньої мережі (лише VPN / віртуальні). Введіть IP-адресу телевізора.'
'find.scanning' = 'Пошук пристроїв Android у {0} ...'
'find.none' = 'Телевізор не знайдено. Перевірте, що «Налагодження USB» увімкнено і телевізор у тій самій мережі, або введіть його IP-адресу.'
'find.found' = 'Знайдено:'
'find.pick' = 'Номер для підключення (Enter = 1)'
'conn.title' = 'Підключення до телевізора'
'conn.last' = 'Підключитися до останнього телевізора ({0})'
'conn.search' = 'Автоматичний пошук у моїй мережі'
'conn.typeip' = 'Ввести IP-адресу телевізора'
'conn.pair' = 'Створити пару за кодом («Бездротове налагодження», новіші прошивки)'
'conn.usb' = 'Пристрій підключено USB-кабелем'
'conn.help' = 'Як увімкнути налагодження на телевізорі?'
'conn.ipprompt' = 'IP-адреса (напр. 192.168.1.23 або 192.168.1.23:5555)'
'conn.connecting' = 'Підключення до {0} ...'
'conn.unreachable' = 'Телевізор за цією адресою недоступний.'
'conn.unreachable.hint' = 'Перевірте IP, чи увімкнено телевізор і налагодження. «Бездротове налагодження» використовує інший порт - скористайтеся пошуком або створенням пари.'
'conn.lookattv' = 'Подивіться на телевізор: має з''явитися вікно «Дозволити налагодження USB?».'
'conn.allow' = 'Поставте позначку «Завжди дозволяти з цього комп''ютера» і виберіть Дозволити. Очікування до 2 хвилин...'
'conn.notauth' = 'Телевізор не авторизував цей ПК.'
'conn.notauth.hint' = 'Якщо вікно не з''явилося, вимкніть і знову ввімкніть налагодження на телевізорі та спробуйте ще раз.'
'conn.ok' = 'Підключено до {0}.'
'conn.lost' = 'З''єднання з телевізором втрачено - повторне підключення...'
'usb.none' = 'USB-пристроїв не знайдено.'
'pair.explain' = 'На телевізорі: Параметри розробника > Бездротове налагодження > «Створити пару за допомогою коду». Буде показано IP:порт і 6-значний код.'
'pair.hostport' = 'IP:порт із вікна створення пари'
'pair.code' = '6-значний код'
'pair.ok' = 'Пару створено.'
'pair.next' = 'Тепер використайте IP:порт з головного екрана «Бездротового налагодження» (інший порт).'
'pair.connectport' = 'IP:порт з головного екрана «Бездротового налагодження»'
'pair.fail' = 'Не вдалося створити пару. Коди швидко спливають - відкрийте вікно знову і повторіть.'
'help.title' = 'Увімкнення налагодження (один раз)'
'help.1' = '1. Налаштування > Система > Про пристрій (або Параметри пристрою > Про пристрій). Натисніть OK 7 разів на «Збірка» / «Збірка ОС Android TV», доки не з''явиться повідомлення, що ви розробник.'
'help.2' = '2. Налаштування > Система > Параметри розробника: увімкніть «Налагодження USB». На багатьох телевізорах це також дозволяє мережеві підключення через порт 5555.'
'help.3' = '3. Якщо натомість є «Бездротове налагодження», увімкніть його і скористайтеся створенням пари.'
'help.4' = '4. IP телевізора: Налаштування > Мережа й Інтернет > ваша мережа. Якщо Налаштування не відкриваються, подивіться список пристроїв у роутері.'
'help.5' = '5. ПК і телевізор мають бути в одній домашній мережі. VPN-програми на ПК можуть блокувати локальні з''єднання - дозвольте доступ до LAN або призупиніть їх.'
'help.6' = '6. Під час першого підключення телевізор покаже «Дозволити налагодження USB?»: поставте «Завжди дозволяти» і виберіть Дозволити.'
'help.7' = 'Коли закінчите, налагодження можна знову вимкнути - так найбезпечніше.'
'main.connected' = 'Підключено: {0}  ({1})  Android {2}'
'main.notconnected' = 'Телевізор ще не підключено - виберіть [1] або будь-яку дію, і програма запитає.'
'main.connect' = 'Підключити телевізор / змінити телевізор'
'main.scan' = 'Пошук рекламного, шкідливого та непотрібного ПЗ'
'main.list' = 'Встановлені програми - повний список з описами (керування)'
'main.install' = 'Встановити корисні програми (завантажуються цим ПК, без Play Маркету)'
'main.apk' = 'Встановити файл APK / APKS / XAPK з цього ПК'
'main.home' = 'Головний екран: замінити лаунчер / вимкнути стандартний'
'main.tweaks' = 'Налаштування: DNS проти реклами, увімкнення через HDMI-CEC, анімації, кеш'
'main.backup' = 'Резервна копія стану програм і налаштувань'
'main.undo' = 'Скасувати зміни, зроблені цією програмою'
'main.restore' = 'Відновити стан програм із резервної копії'
'main.console' = 'Консоль команд ADB (для досвідчених)'
'main.emergency' = 'АВАРІЯ: немає головного екрана / не відкриваються Налаштування'
'main.reboot' = 'Перезавантажити телевізор'
'main.lang' = 'Мова'
'main.quit' = 'Вихід'
'reboot.confirm' = 'Перезавантажити телевізор зараз?'
'reboot.done' = 'Телевізор перезавантажується. Зачекайте приблизно хвилину перед наступною дією.'
'state.enabled' = 'увімкнено'
'state.disabled' = 'вимкнено'
'state.removed' = 'видалено для користувача'
'state.absent' = 'не встановлено'
'src.preinstalled' = 'попередньо встановлено'
'lbl.package' = 'Пакет'
'lbl.type' = 'Тип'
'lbl.risk' = 'Ризик'
'lbl.state' = 'Стан'
'lbl.source' = 'Джерело'
'lbl.version' = 'Версія'
'lbl.whatitis' = 'Що це:'
'lbl.youlose' = 'Ви втратите:'
'act.disable' = 'Вимкнути'
'act.enable' = 'Увімкнути'
'act.remove' = 'Видалити для користувача (зворотно)'
'act.uninstall' = 'Повністю видалити'
'act.restore' = 'Перевстановити (заводська копія)'
'act.skip' = 'Пропустити'
'act.stop' = 'Стоп'
'act.open' = 'Відкрити на телевізорі'
'act.forcestop' = 'Примусово зупинити'
'act.settings' = 'Відкрити її сторінку налаштувань на телевізорі'
'act.cleardata' = 'Стерти всі її дані (незворотно)'
'app.disabled' = 'Вимкнено (скасувати: головне меню 9).'
'app.enabled' = 'Увімкнено.'
'app.removed' = 'Видалено для цього користувача (скасувати: головне меню 9).'
'app.restored' = 'Перевстановлено.'
'app.uninstalled' = 'Видалено.'
'app.tryremove' = 'Спробувати натомість «видалити для користувача» (теж зворотно)?'
'app.backupapk' = 'Спершу зберегти копію її APK (тоді скасування зможе її перевстановити)?'
'app.nolaunch' = 'Ця програма не має екрана, який можна відкрити на телевізорі.'
'app.opened' = 'Відкрито на телевізорі.'
'app.stopped' = 'Зупинено.'
'app.settingsopen' = 'Її сторінку налаштувань відкрито на телевізорі.'
'app.clearwarn' = 'Це назавжди видалить дані, входи та налаштування програми. Скасувати неможливо.'
'app.cleared' = 'Дані стерто.'
'home.iscurrent' = 'Ця програма - ПОТОЧНИЙ ГОЛОВНИЙ ЕКРАН. Якщо вимкнути її без іншого головного екрана, телевізор залишиться без головного екрана (виправляється пунктом АВАРІЯ).'
'backup.title' = 'Резервна копія'
'backup.explain' = 'Зберігає повний список програм (увімкнені / вимкнені) і всі налаштування Android у backups\<пристрій>\<дата й час> на цьому ПК. Головне меню 0 може повернути кожну програму до збереженого тут стану.'
'backup.saved' = 'збережено {0}'
'backup.askapk' = 'Скопіювати також APK-файли встановлених вами програм? (може зайняти час)'
'backup.apkok' = 'Збережено {0} з {1} APK-файлів'
'backup.apkfail' = 'Не вдалося скопіювати APK програми {0}.'
'backup.done' = 'Резервну копію збережено: {0}'
'scan.title' = 'Пошук рекламного, шкідливого та непотрібного ПЗ'
'scan.reading' = 'Читання списку програм...'
'scan.noread' = 'Не вдалося прочитати список програм.'
'scan.checksec' = 'Перевірки безпеки...'
'scan.summary' = 'Програм: {0}.  Відомого рекламного / непотрібного ПЗ: {1}.  Зауважень безпеки: {2}.  Підозрілих назв: {3}.'
'scan.sechead' = 'Перевірки безпеки:'
'scan.secfinding' = 'Зауваження безпеки'
'scan.unrecognised' = 'Невідома'
'scan.unrec.info' = 'Немає у списках програми. Назва вказує на рекламу, стеження або рекомендації - вимикайте, лише якщо впевнені.'
'scan.unrec.lose' = 'Невідомо - можливо, нічого, можливо, функція виробника.'
'scan.nothing' = 'Активних пунктів для обробки не залишилося.'
'scan.review' = 'Переглянути зараз {0} активних пунктів по одному?'
'scan.keys' = 'D = вимкнути (рекомендовано; лишається на пристрої, але ніколи не запускається), R = видалити для користувача (зворотно), U = повністю видалити (встановлені вами програми), Enter = пропустити, Q = стоп.'
'scan.notfactory' = 'Встановлено окремо - не входить до заводського ПЗ.'
'scan.done' = 'Перегляд завершено.'
'scan.updatenote' = 'Великі оновлення прошивки іноді знову вмикають вимкнені програми - після оновлення проскануйте ще раз.'
'sec.fakesys' = '{0}: названа як системний компонент Android / Google, але встановлена окремо - типове маскування шкідливого ПЗ.'
'sec.access' = '{0} має доступ спеціальних можливостей: може читати весь екран і натискати кнопки. Нормально для вибраних вами лаунчерів / перепризначувачів кнопок.'
'sec.notif' = '{0} може читати всі сповіщення.'
'sec.admin' = '{0} - адміністратор пристрою (може блокувати його і заважати видаленню).'
'sec.overlay' = '{0} може показуватися поверх інших програм (частий спосіб показу спливаючої реклами).'
'sec.installer' = '{0} має дозвіл встановлювати інші програми.'
'sec.sideload' = '{0} встановлено не з магазину програм.'
'sec.vo1d' = 'У системному розділі знайдено файли шкідливого ПЗ для ТВ-приставок Android.Vo1d. Вимкнення програм його не видалить - прошийте офіційну прошивку виробника.'
'sec.root' = 'Пристрій має root (є «su»). Нормально, лише якщо ви зробили це самі.'
'list.title' = 'Встановлені програми'
'list.reading' = 'Читання всіх встановлених програм (кілька секунд)...'
'list.legend' = 'ON / OFF / DEL = стан.  SYS = заводська програма, SYS+ = оновлена заводська, USER = встановлена пізніше.  Жовтий = реклама/непотріб, червоний = підозріла.'
'list.status' = 'Показано {0} з {1} програм ({2}). Відомі описи: {3}.'
'list.textfilter' = 'Текстовий фільтр: «{0}»'
'list.f.USER' = 'встановлені вами + позначені'
'list.f.ALL' = 'усі програми'
'list.f.SYS' = 'заводські програми'
'list.f.OFF' = 'вимкнені / видалені'
'list.find' = 'Шукати текст'
'list.export' = 'Експорт у CSV'
'list.refresh' = 'Оновити'
'list.prompt' = 'Номер програми для подробиць/дій або літера'
'list.findprompt' = 'Текст для пошуку (Enter = очистити)'
'list.nodesc' = 'Опис цього пакета невідомий.'
'list.essential' = 'Це важливий системний компонент. Його зміна може зламати пристрій.'
'cat.launchers' = 'Головні екрани (лаунчери)'
'cat.vpn' = 'VPN / проксі'
'cat.browsers' = 'Браузери'
'cat.media' = 'Відео та медіа'
'cat.tools' = 'Інструменти'
'inst.title' = 'Встановлення корисних програм'
'inst.explain' = 'Цей ПК завантажує кожну програму з офіційного джерела (GitHub розробника, F-Droid або офіційний сайт) і встановлює її прямо на пристрій. Play Маркет і акаунт Google не потрібні. Такі програми не оновлюються через Play Маркет - для оновлення запустіть цей пункт ще раз.'
'inst.prompt' = 'Номер(и) для встановлення (напр. 2 або 2,7,9), B = назад'
'inst.skiptok' = '«{0}» пропущено'
'inst.already' = 'Вже встановлено ({0}).'
'inst.update' = 'Завантажити й перевстановити останню версію (оновлення)?'
'inst.abi' = 'Тип процесора: {0}'
'inst.fdroid' = 'F-Droid: версія {0}'
'inst.fdroidnone' = 'У F-Droid немає збірки для цього процесора.'
'inst.ghrelease' = 'Реліз GitHub {0}, файл {1}'
'inst.noapkasset' = 'В останньому релізі GitHub ({0}) немає APK-файлу.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Файл для завантаження не знайдено:'
'inst.downloading' = 'Завантаження {0}'
'inst.toosmall' = 'Завантажений файл замалий - це не програма.'
'inst.saved' = 'Збережено {0} ({1} МБ)  SHA-256: {2}'
'inst.installing' = 'Встановлення на пристрій...'
'inst.failed' = 'Не вдалося встановити:'
'inst.ok' = 'Встановлено: {0}'
'inst.okupdate' = 'Встановлено (оновлено наявну програму).'
'inst.updatenote' = 'Щоб оновити пізніше, запустіть цей пункт ще раз (налаштування збережуться).'
'inst.opennow' = 'Відкрити її зараз на пристрої?'
'inst.tryplay' = 'Відкрити натомість сторінку в Play Маркеті на пристрої?'
'inst.playopen' = 'Сторінку Play Маркету відкрито на пристрої.'
'inst.e.sig' = 'Встановлено копію з іншого джерела (напр. Play Маркет) з іншим підписом. Спершу видаліть її.'
'inst.e.abi' = 'Цей файл зібрано для іншого типу процесора.'
'inst.e.sdk' = 'Програмі потрібна новіша версія Android, ніж на пристрої.'
'inst.e.space' = 'Недостатньо вільного місця. Спробуйте Налаштування > очистити кеш або видаліть програми.'
'inst.e.downgrade' = 'Вже встановлено новішу версію.'
'inst.e.parse' = 'Файл не є дійсною програмою, пошкоджений або є пакетом, який треба встановлювати як .apks / .xapk.'
'apk.title' = 'Встановити файл програми з цього ПК'
'apk.warn' = 'Встановлюйте лише файли з офіційного сайту або GitHub розробника. APK з випадкових сайтів - головне джерело рекламного ПЗ. Підтримуються: .apk (одна або кілька частин разом), пакети .apks і .xapk.'
'apk.dialog' = 'Виберіть файл(и) програми для встановлення'
'apk.typepath' = 'У вікні файл не вибрано - можна також вставити або перетягнути файл у це вікно.'
'apk.path' = 'Шлях до файлу (кілька: "шлях1" "шлях2")'
'apk.notfound' = 'Файл не знайдено: {0}'
'apk.apkm' = 'Файли .apkm зашифровані APKMirror і не встановлюються напряму - завантажте версію .apk або .apks.'
'apk.confirm' = 'Встановити зараз?'
'apk.multi' = 'Кілька файлів .apk: встановлюються разом як одна розділена програма.'
'apk.bundleparts' = 'Пакет відкрито: встановлюю {0} частин(и), що підходять цьому пристрою.'
'apk.emptybundle' = 'У пакеті немає файлів програми.'
'apk.bundlefail' = 'Не вдалося відкрити пакет:'
'apk.obb' = 'Додаткові дані гри (OBB) скопійовано.'
'home.title' = 'Головний екран (лаунчер)'
'home.explain' = 'Виберіть головний екран без реклами. Програма завантажує його на цей ПК, встановлює, призначає йому кнопку Home і - якщо стандартний екран не віддає кнопку Home - може вимкнути стандартний (економить пам''ять, з автоматичною перевіркою безпеки).'
'home.current' = 'Поточний головний екран: {0}'
'home.currentmark' = 'поточний головний'
'home.nohome' = 'аварійна заміна - не справжній головний екран!'
'home.otherinstalled' = 'Інша програма головного екрана на цьому телевізорі.'
'home.stockdisabled' = 'Вимкнені стандартні головні екрани: {0}'
'home.menu.disablestock' = 'Вимкнути стандартний головний екран зараз (поточний лаунчер лишається)'
'home.menu.restore' = 'Знову ввімкнути стандартний головний екран'
'home.needother' = 'Спершу налаштуйте інший лаунчер (виберіть зі списку).'
'home.installing' = 'Встановлення {0}...'
'home.notinstalled' = 'Не вдалося встановити лаунчер.'
'home.openonce' = 'Відкриваю його один раз для завершення налаштування (прийміть запити на телевізорі)...'
'home.setting' = 'Призначення головним екраном за замовчуванням...'
'home.isdefault' = '{0} тепер програма головного екрана за замовчуванням.'
'home.rejected' = 'Система не прийняла іншу програму головного екрана (нормально для Google TV).'
'home.testing' = 'Перевірка: натискаю кнопку Home телевізора...'
'home.works' = 'Кнопка Home відкриває новий головний екран.'
'home.stillopens' = 'Кнопка Home досі відкриває: {0}'
'home.offerstock' = 'Стандартний головний екран усе ще встановлений і працює у фоні. Вимкнення звільнить пам''ять і зупинить завантаження його реклами / рекомендацій.'
'home.disablestock.q' = 'Вимкнути також стандартний головний екран?'
'home.options' = 'Стандартний головний екран утримує кнопку Home. Виберіть спосіб:'
'home.opt.disable' = 'Вимкнути стандартний головний екран (найнадійніше, звільняє пам''ять; автоматична перевірка)'
'home.opt.override' = 'Залишити стандартний, а новий лаунчер перехоплюватиме кнопку Home (служба спеціальних можливостей)'
'home.opt.leave' = 'Залишити як є'
'home.override.on' = 'Службу кнопки Home увімкнено.'
'home.override.projectivy' = 'У Projectivy: Налаштування > Загальні > «Override current launcher» має бути УВІМКНЕНО.'
'home.override.tvlauncher' = 'У налаштуваннях TV Launcher увімкніть «Home key override».'
'home.override.manual' = 'Відкрийте налаштування лаунчера, увімкніть перехоплення кнопки Home, потім натисніть Home.'
'home.override.none' = '{0} не має служби кнопки Home - використайте варіант 1.'
'home.notahome' = '{0} - не програма головного екрана.'
'home.nostock' = 'Активного стандартного головного екрана немає.'
'home.disablestock.title' = 'Вимкнення стандартного головного екрана'
'home.stocklist' = 'Буде вимкнено: {0}'
'home.disablestock.warn' = 'Ви втратите рекомендації, рекламу та ярлики виробника стандартного екрана (у Google TV ще й вибір профілю та вкладку «Для вас»). Програми, Play Маркет, входи та голосовий пошук працюватимуть. Налаштування доведеться відкривати з нового лаунчера.'
'home.settingsvisible' = 'Налаштування телевізора є у списку програм, новий лаунчер зможе їх відкрити.'
'home.settingshidden' = 'Налаштувань телевізора НЕМАЄ у списку програм. Використайте лаунчер із власною кнопкою Налаштувань (у Projectivy вона є) або головне меню E > відкрити Налаштування.'
'home.emergencynote' = 'Якщо щось піде не так: головне меню [E] АВАРІЯ знову ввімкне стандартний головний екран.'
'home.disablestock.confirm' = 'Вимкнути зараз?'
'home.stockoff' = 'Стандартний головний екран вимкнено ({0} програм). Новий лаунчер - ваш головний екран.'
'home.safety' = 'Перевірку не пройдено: новий лаунчер не перейняв керування. Вмикаю стандартний головний екран назад...'
'home.restoredstock' = 'Стандартний головний екран відновлено.'
'emerg.title' = 'АВАРІЯ - немає головного екрана / немає Налаштувань'
'emerg.explain' = 'Використовуйте, якщо телевізор показує чорний екран або «немає програми головного екрана», чи не відкриваються Налаштування (наприклад, після ручного вимкнення стандартного лаунчера).'
'emerg.noconn' = 'Не підключено. Знайдіть IP телевізора у списку пристроїв роутера і скористайтеся «Ввести IP-адресу». Якщо використовувалося «Бездротове налагодження», скористайтеся пошуком у мережі (він знайде випадковий порт). Без підключення: натисніть кнопку Налаштування / шестерню на пульті, панель кнопки Джерело або скажіть Асистенту «відкрий налаштування», потім Налаштування > Програми > Усі програми > Показати системні > ваша програма головного екрана > Увімкнути.'
'emerg.opt.home' = 'Знову ввімкнути стандартні головні екрани й виправити кнопку Home'
'emerg.opt.settings' = 'Відкрити Налаштування на екрані зараз'
'emerg.opt.undoall' = 'Скасувати зміни, зроблені цією програмою'
'emerg.enabled' = 'Знову ввімкнено: {0}'
'emerg.result' = 'Знову ввімкнено {0} стандартних програм. На екрані зараз: {1}'
'emerg.settingsopen' = 'Налаштування мають бути відкриті на телевізорі.'
'tw.title' = 'Налаштування'
'tw.dns' = 'Блокувати рекламу на всьому пристрої через Приватний DNS'
'tw.cec' = 'HDMI-CEC: не дозволяти іншим пристроям вмикати телевізор'
'tw.anim' = 'Швидкість анімацій (швидші меню)'
'tw.cache' = 'Очистити кеш усіх програм (звільняє місце, безпечно)'
'tw.privacy' = 'Контрольний список приватності'
'tw.anim.off' = 'вимкнено'
'tw.anim.normal' = 'звичайна'
'tw.anim.done' = 'Змінено {0} з 3 налаштувань анімації.'
'tw.cache.done' = 'Кеш програм очищено.'
'dns.old' = 'Приватний DNS потребує Android 9 або новішого.'
'dns.current' = 'Зараз: режим={0}, сервер={1}'
'dns.explain' = 'Приватний DNS змушує весь пристрій визначати адреси через фільтрувальний сервер, що блокує домени реклами та стеження - у кожній програмі. Не блокує рекламу, яку віддають ті самі сервери, що й відео (YouTube). Якщо щось перестане працювати, виберіть «вимкнено».'
'dns.adguard' = 'блокує рекламу і трекери'
'dns.mullvad' = 'блокує рекламу і трекери'
'dns.custom' = 'Власне ім''я хоста DNS-over-TLS'
'dns.off' = 'Вимкнено (звичайний DNS)'
'dns.hostprompt' = 'Ім''я хоста (напр. dns.example.com)'
'dns.badhost' = 'Це недійсне ім''я хоста.'
'dns.ok' = 'Приватний DNS встановлено: {0}.'
'dns.fail' = 'Пристрій не прийняв налаштування.'
'dns.offok' = 'Приватний DNS вимкнено.'
'cec.state' = 'CEC увімкнено: {0}  увімкнення командою HDMI: {1}  (глобальні налаштування: {2} / {3})'
'cec.explain' = 'Консолі, саундбари, ресивери та деякі ПК надсилають команди HDMI-CEC, які вмикають телевізор. У виробників може бути власне меню для цього (T-Link, Bravia Sync, Anynet+...) - перевірте й його.'
'cec.nowake' = 'Залишити CEC, але не дозволяти пристроям вмикати телевізор'
'cec.off' = 'Повністю вимкнути HDMI-CEC'
'cec.on' = 'Повністю ввімкнути HDMI-CEC знову'
'cec.done' = 'Готово.'
'cec.fail' = 'Цей телевізор не дозволяє цю зміну з ПК - скористайтеся його меню.'
'priv.1' = '1. Налаштування > Конфіденційність > Реклама: видаліть або скиньте рекламний ідентифікатор і відмовтеся від персоналізованої реклами.'
'priv.2' = '2. Налаштування > Конфіденційність > Використання й діагностика: вимкніть.'
'priv.3' = '3. Налаштування > Конфіденційність > Геодані: вимкніть, якщо не потрібно.'
'priv.4' = '4. Меню конфіденційності виробника (часто в Налаштування > Конфіденційність, Система або «Угода користувача»): відкличте згоду на «інформацію про перегляд», ACR / розпізнавання вмісту та програми «покращення досвіду».'
'priv.5' = '5. Google TV: Налаштування > Облікові записи > ваш акаунт > «Режим лише програм» прибирає всі ряди рекомендацій.'
'priv.6' = '6. Налаштування > Програми > Безпека > Невідомі джерела: не дозволяйте жодній програмі встановлювати інші без потреби.'
'undo.title' = 'Скасування змін'
'undo.none' = 'Для цього пристрою нічого скасовувати.'
'undo.all' = 'Скасувати все'
'undo.one' = 'По одному'
'undo.pick' = 'Вибрати номери'
'undo.pickprompt' = 'Номери для скасування (напр. 1,3)'
'undo.ask' = 'Скасувати {0} {1}?'
'undo.done' = 'Скасовано: {0} {1}'
'undo.fail' = 'Не вдалося скасувати: {0} {1}'
'undo.noapk' = 'Немає копії APK програми {0} - перевстановіть її з джерела (меню Встановлення програм або Play Маркет).'
'undo.restartnote' = 'Деякі зміни повністю набудуть чинності лише після перезавантаження.'
'restore.title' = 'Відновлення стану програм із резервної копії'
'restore.none' = 'Резервних копій не знайдено.'
'restore.pick' = 'Номер копії (Enter = скасувати)'
'restore.nothing' = 'Усі програми, увімкнені на момент копії, досі увімкнені.'
'restore.count' = '{0} програм були увімкнені на момент копії, але зараз ні:'
'restore.confirm' = 'Увімкнути їх усі знову?'
'con.title' = 'Консоль команд ADB'
'con.warn' = 'УВАГА: введені тут команди йдуть прямо на пристрій без страховки. Деякі (uninstall, clear, settings put, rm, wipe...) можуть бути незворотними або зробити пристрій непрацездатним, і вони НЕ записуються для скасування. Виконуйте лише команди, які розумієте.'
'con.help' = 'Введіть команду adb (напр. «shell pm list packages», «reboot») або одразу команду оболонки пристрою (напр. «pm list packages -d», «dumpsys battery»). «adb» і пристрій додаються автоматично. Esc зупиняє запущену команду (напр. logcat). Введіть exit для виходу.'
'con.accept' = 'Зрозуміло - відкрити консоль?'
'con.nointeractive' = 'Інтерактивна оболонка тут не підтримується - вводьте команди напряму.'
'con.nos' = 'Пристрій вибирається автоматично - не вказуйте «-s».'
'con.danger' = 'Ця команда може змінити або видалити дані на пристрої й бути незворотною.'
'con.runanyway' = 'Виконати все одно?'
'con.stopped' = 'Зупинено.'
'main.files' = 'Надіслати файли з цього ПК у папку Завантаження телевізора'
'files.title' = 'Надсилання файлів на телевізор'
'files.explain' = 'Копіює файли або цілі папки з цього ПК у папку Завантаження пристрою (/sdcard/Download). Відео, музика, фото, APK, документи - будь-які файли. Відкривайте їх файловим менеджером (напр. Material Files) або плеєром на зразок VLC чи Kodi.'
'files.pickfiles' = 'Вибрати файли'
'files.pickfolder' = 'Вибрати цілу папку'
'files.show' = 'Показати вміст папки Завантаження телевізора'
'files.dialog' = 'Виберіть файл(и) для надсилання'
'files.folderdialog' = 'Виберіть папку для надсилання'
'files.space' = 'Вільно на телевізорі: {0} ГБ. Надіслати: {1} МБ.'
'files.nospace' = 'Схоже, на телевізорі недостатньо вільного місця.'
'files.esc' = 'Великі файли можуть надсилатися довго. Esc скасовує поточний файл.'
'files.sending' = 'Надсилання {0} ...'
'files.ok' = 'Надіслано: {0}'
'files.fail' = 'Не вдалося надіслати: {0}'
'files.done' = '{0} елемент(ів) тепер у {1} на телевізорі.'
'files.where' = 'На телевізорі: відкрийте файловий менеджер (Material Files у «Встановити корисні програми») або VLC / Kodi і перейдіть у Download.'
'files.listing' = 'Вміст {0} на телевізорі:'
'cat.games' = 'Ігри та ігровий стримінг'
'inst.matvt.setup' = 'Налаштування MATVT: спершу дозвіл на показ поверх інших програм, потім увімкнення служби...'
'inst.matvt.ok' = 'MATVT готовий. Кнопка Info на пульті (або налаштована клавіша) показує і ховає курсор. Якщо пульт перестане реагувати, скористайтеся ATools > Скасувати або підключіть USB-мишу і вимкніть MATVT у Налаштування > Спеціальні можливості.'
'inst.matvt.fail' = 'Не вдалося автоматично налаштувати MATVT. На телевізорі: спершу Налаштування > Програми > Спеціальний доступ > Поверх інших програм > MATVT: дозволити; лише потім Налаштування > Спеціальні можливості > MATVT: увімкнути.'
'dev.title' = 'З яким типом пристрою ви працюєте?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, ТВ-приставки...)'
'dev.yaos' = 'YaOS - Яндекс ТВ  (Яндекс ТВ Станція, Hartens, DEXP, Hyundai, Leff, Novex, Starwind та інші ТВ з Алісою)'
'dev.salute' = 'Salute TV - Сбер  (телевізори StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, телевізори Fire TV Edition)'
'dev.phone' = 'Смартфон або планшет Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Інша ТВ-система (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - що можна зробити'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Яндекс ТВ)'
'dev.salute.short' = 'Salute TV (Сбер)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Телефон / планшет Android'
'dev.detected' = 'Підключений пристрій схожий на: {0}.'
'dev.switch' = 'Перемкнутися на цей тип пристрою (рекомендовано)?'
'main.devtype' = 'Тип пристрою: {0}'
'main.changedev' = 'Змінити тип пристрою'
'other.title' = 'Інші ТВ-системи'
'other.why' = 'Samsung Tizen, LG webOS, Roku і Hisense VIDAA не дозволяють керувати програмами з комп''ютера (немає ADB). Їхні інструменти розробника потребують акаунта виробника і не можуть видаляти чи вимикати системні програми - тому ATools не може їх очистити. Але стеження і рекламу можна вимкнути в їхніх меню (назви залежать від моделі й року):'
'other.tizen' = 'Samsung (Tizen): Налаштування > Підтримка (або Загальні та конфіденційність) > Умови та конфіденційність: вимкніть Служби інформації про перегляд, Рекламу на основі інтересів і Служби розпізнавання голосу.'
'other.webos' = 'LG (webOS): Налаштування > Усі налаштування > Загальні > Система > Додаткові налаштування: вимкніть Live Plus і Рекламу на головному екрані. В Угодах користувача відкличте Інформацію про перегляд, Голосову інформацію та Рекламу на основі інтересів.'
'other.roku' = 'Roku: Налаштування > Конфіденційність > Smart TV: вимкніть «Використовувати інформацію з ТВ-входів». Налаштування > Конфіденційність > Реклама: увімкніть «Обмежити відстеження реклами».'
'other.vidaa' = 'Hisense (VIDAA): Налаштування > Система / Підтримка > Конфіденційність: вимкніть інформацію про перегляд (Smart Content / ACR) і персоналізацію реклами.'
'other.router' = 'Найкраще блокування реклами для таких ТВ: вкажіть у роутері DNS, що блокує рекламу, наприклад AdGuard DNS (94.140.14.14 і 94.140.15.15), або використовуйте Pi-hole / AdGuard Home. Це блокує рекламу і стеження на всіх пристроях удома.'
'other.android' = 'Якщо ваш телевізор насправді працює на Android TV / Google TV, YaOS, Salute TV або Fire OS, виберіть цей тип - тоді в ATools працює все.'
'help.phone.1' = 'Налаштування > Про телефон: торкніться 7 разів «Номер збірки», доки не з''явиться повідомлення, що ви розробник (Xiaomi: «Версія MIUI» / «Версія ОС»; Samsung: Відомості про телефон > Відомості про ПЗ > Номер збірки).'
'help.phone.2' = 'Налаштування > Система > Параметри розробника (Xiaomi: Розширені налаштування > Для розробників): увімкніть «Налагодження USB». Xiaomi для встановлення програм потребує ще «Налагодження USB (налаштування безпеки)» та «Встановлення через USB» (потрібні Mi-акаунт і SIM-карта).'
'help.phone.3' = 'Підключіть телефон USB-кабелем (виберіть «Передавання файлів», якщо запитає) і скористайтеся пунктом [4] USB. Або «Бездротове налагодження» (Android 11+) з пунктом [3] - телефон і ПК в одній Wi-Fi мережі.'
'help.phone.4' = 'Прийміть «Дозволити налагодження USB?» на телефоні й поставте «Завжди дозволяти з цього комп''ютера».'
'help.phone.5' = 'Якщо Windows не бачить телефон: спробуйте інший кабель / USB-порт; для Samsung може знадобитися драйвер Samsung USB, для інших марок - драйвер Google USB.'
'help.yaos.1' = 'Налаштування > Пристрій > Про пристрій (назви різняться): натисніть OK 7 разів на номері збірки, щоб відкрити параметри розробника, потім увімкніть «Налагодження USB» / «ADB».'
'help.yaos.2' = 'На прошивках 2025+ перемикача часто немає. Багато ТВ на YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) мають плати CVTE з інженерним меню: ІЧ-пультом із кнопкою Menu утримуйте Menu ~1 с, відпустіть, натисніть Ліворуч Вгору Ліворуч Вгору, потім Назад (інші коди: Menu 1 1 4 7 або Джерело 2 5 8 0). Далі DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'НЕБЕЗПЕКА: більше нічого не змінюйте в інженерному меню - Panel Type, LVDS, Shipping / Board Init і Aging mode можуть назавжди зіпсувати зображення.'
'help.yaos.4' = 'Після ввімкнення ADB вимкніть ТВ з розетки на ~10 секунд. ТВ, куплені за підпискою / в розстрочку, блокують встановлення програм до повної оплати.'
'help.yaos.5' = 'Знайдіть IP ТВ у налаштуваннях мережі або в роутері й підключіться через [1] або [2]. Примітка: YaOS зберігає вимкнені програми із затримкою - користуйтеся Перезавантаженням в ATools (воно чекає), а не висмикуйте вилку.'
'help.salute.1' = 'StarOS 1.71+: скопіюйте ID пристрою з Налаштування > Про пристрій, увійдіть на developers.sber.ru/studio з тим самим Сбер ID, додайте пристрій у «Мої пристрої», увімкніть там ADB і перезавантажте ТВ.'
'help.salute.2' = 'SberBox / StarOS на Android 13: торкніться 7 разів номера збірки, потім увімкніть налагодження через Wi-Fi. Порт 5555 закривається після кожного перезавантаження - вмикайте щоразу.'
'help.salute.3' = 'Головний екран Salute TV ніколи не можна вимикати (нескінченний цикл відновлення). ATools замінює його лише через службу кнопки Home лаунчера.'
'help.fire.1' = 'Налаштування > Мій Fire TV > Про пристрій: натисніть OK 7 разів на назві пристрою, доки не з''явиться повідомлення, що ви розробник.'
'help.fire.2' = 'Налаштування > Мій Fire TV > Параметри розробника: увімкніть «Налагодження ADB».'
'help.fire.3' = 'IP-адреса: Налаштування > Мій Fire TV > Про пристрій > Мережа. Fire OS не дозволяє вимкнути головний екран Amazon; ATools використовує службу кнопки Home лаунчера.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Налаштування > Паролі й безпека > Авторизація та відкликання: відкличте «msa». Налаштування > Паролі й безпека > Конфіденційність > Рекламні сервіси: вимкніть персоналізовану рекламу. У Провіднику, Безпеці, Музиці, Відео, Темах, Завантаженнях і Очищенні відкрийте налаштування і вимкніть «Отримувати рекомендації».'
'privp.samsung' = 'Samsung: Налаштування > Конфіденційність > Служба налаштування: вимк. Налаштування > Конфіденційність > Інші параметри конфіденційності > Реклама: видаліть рекламний ID. Утримуйте головний екран > гортайте праворуч: вимкніть Samsung Free. Вимкніть маркетингові сповіщення в Galaxy Store і програмах Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: вимкніть «Отримувати рекомендації» / «Рекомендації вмісту» в налаштуваннях Файлового менеджера, Музики, Відео, Магазину тем, App Market і браузера; Налаштування > Конфіденційність > Реклама: вимк.'
'privp.vivo' = 'Vivo: вимкніть рекомендації в i Manager, V-Appstore і налаштуваннях браузера; Налаштування > Безпека та конфіденційність > Реклама: вимк.'
'privp.transsion' = 'Tecno / Infinix / itel: вимкніть сповіщення і рекомендації в Phone Master, Palm Store і Phoenix. Системна телеметрія Transsion іде на *.shalltry.com і *.transsion-os.com - заблокуйте ці домени в RethinkDNS (власний список блокування).'
'privp.general' = 'Усі телефони: Налаштування > Google > Реклама: видаліть рекламний ID. Увімкніть Приватний DNS проти реклами (Налаштування > 1) - він прибирає більшість реклами в системних програмах, які не можна видалити. Якщо програма потрібна, але показує рекламу, заблокуйте їй інтернет брандмауером RethinkDNS (Встановити корисні програми).'
'uad.loading' = 'Оновлення спільнотного списку очищення (Universal Android Debloater, ~3 МБ)...'
'uad.failed' = 'Не вдалося отримати спільнотний список - продовжую зі списками ATools.'
'uad.count' = 'Спільнотний список: {0} відомих пакетів.'
'scan.uadcat' = 'Спільнотний список'
'scan.uadsum' = 'Спільнотний список: ще {0} встановлених програм позначено «рекомендовано видалити», {1} - «для досвідчених».'
'scan.uadreview' = 'Переглянути зараз {0} «рекомендованих» програм зі спільнотного списку?'
'scan.uadadv' = 'Переглянути також {0} «для досвідчених» (зазвичай безпечно, але можуть прибрати функції, якими ви користуєтеся)?'
'lbl.repl' = 'Заміна (у Встановити корисні програми):'
'list.factory' = 'Сервісне / заводське меню - ніколи не відкривайте (може змінити заводські налаштування або зламати входи).'
'home.notallowed' = 'У цій системі стандартний головний екран не можна вимикати (ризик циклу відновлення / завантаження). Новий лаунчер перейме кнопку Home через свою службу спеціальних можливостей.'
'home.wifiowner' = 'Збережені мережі Wi-Fi належать {0} - вимкнення видалило б їх. Скасовано.'
'reboot.sync' = 'Чекаю 15 секунд, щоб Android зберіг зміни перед перезавантаженням...'
'dns.tvnote' = 'На деяких ТВ (особливо YaOS / Salute TV і в деяких стримінгових програмах) Приватний DNS ламає сервіси - якщо щось перестане працювати, виберіть Вимкнено.'
'cat.adblock' = 'Блокування реклами'
'cat.replace' = 'Заміни системних програм без реклами'
'restore.thisdev' = 'цей пристрій'
'restore.showall' = 'Показати копії всіх пристроїв'
'restore.nonefordev' = 'Копій цього пристрою ще немає - показую копії всіх пристроїв (вмикаються лише програми, наявні на цьому пристрої).'
'main.mic' = 'Мікрофон: які програми можуть слухати, увімкнути / вимкнути'
'mic.title' = 'Мікрофон'
'mic.explain' = 'Кожна програма нижче просила в Android доступ до мікрофона. ON — може записувати, коли працює; OFF — показано, чому не може. Зміни записуються, їх можна скасувати (головне меню 9).'
'mic.tvnote' = 'У більшості телевізорів мікрофон у пульті: голосова кнопка передає звук програмі голосового помічника (позначено нижче). Якщо її заблокувати, голосовий пошук вимкнеться.'
'mic.reading' = 'Перевірка доступу до мікрофона...'
'mic.sys.on' = 'Системний перемикач мікрофона: ON'
'mic.sys.off' = 'Системний перемикач мікрофона: OFF — жодна програма не може записувати'
'mic.sys.turnoff' = 'Вимкнути системний перемикач мікрофона (блокує всі програми одразу)'
'mic.sys.turnon' = 'Увімкнути системний перемикач мікрофона'
'mic.summary' = 'Мікрофон доступний програмам: {0}, недоступний: {1}.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (програму вимкнено)'
'mic.off.revoked' = 'OFF (дозвіл відкликано)'
'mic.off.blocked' = 'OFF (заблоковано)'
'mic.main' = 'голосовий помічник'
'mic.lastused' = 'востаннє {0} тому'
'mic.inuse' = 'ЗАРАЗ ВИКОРИСТОВУЄ МІКРОФОН'
'mic.none' = 'Жодна встановлена програма не просить мікрофон.'
'mic.prompt' = 'Номер програми для подробиць або літера'
'mic.allon' = 'Знову дозволити мікрофон усім заблокованим програмам (вмикає вимкнених голосових помічників)'
'mic.alloff' = 'Заблокувати мікрофон усім програмам, крім важливих (дзвінки, Bluetooth)'
'mic.allow' = 'Дозволити мікрофон'
'mic.block' = 'Заблокувати мікрофон (програма працює, але не може записувати)'
'mic.allowed' = 'Мікрофон дозволено: {0}'
'mic.blocked' = 'Мікрофон заблоковано: {0}'
'mic.failed' = 'Пристрій не прийняв зміну для {0}.'
'mic.essential' = 'Потрібна для дзвінків / Bluetooth-гарнітур — залишено без змін.'
'mic.perm' = 'Дозвіл: {0}'
'mic.op' = 'Блокування (app-ops): {0}'
'mic.granted' = 'надано'
'mic.notgranted' = 'не надано'
'mic.sys.failed' = 'Пристрій не прийняв зміну (можливо, ця модель не має системного перемикача мікрофона).'
'mic.done' = 'Готово: змінено програм: {0}.'
'inst.tvbro.tip' = 'TV Bro: блокування реклами ввімкнене за замовчуванням (Налаштування > Блокування реклами: списки фільтрів, увімк. / вимк.). Оновлюється сам зі своєї сторінки GitHub — Play Маркет не потрібен.'
'main.wake' = 'Чому телевізор увімкнувся сам? (перевірка увімкнень)'
'main.remote' = 'Пульт і введення тексту з клавіатури ПК'
'main.net' = 'Інтернет: які програми надсилають і отримують дані'
'main.bg' = 'Фонова активність: не давати програмам працювати без потреби'
'main.perms' = 'Дозволи: камера, геодані, контакти, файли, накладання...'
'wake.title' = 'Перевірка увімкнень: чому телевізор увімкнувся?'
'wake.reading' = 'Читання журналів живлення, HDMI-CEC і подій телевізора...'
'wake.uptime' = 'Працює {0} від останнього запуску. Причина запуску: {1}'
'wake.recentboot' = 'Телевізор перезапускався {0} тому — перезапуск (наприклад, нічне оновлення) схожий на самостійне увімкнення.'
'wake.power' = 'Служба живлення Android:'
'wake.reason.hdmi' = 'Останнє увімкнення прийшло через HDMI-CEC: підключений пристрій попросив телевізор увімкнутися.'
'wake.reason.button' = 'Останнє увімкнення — кнопкою (пульт або телевізор).'
'wake.reason.app' = 'Останнє увімкнення запросила програма або системна служба (трансляція, Google Home, таймер...).'
'wake.cec' = 'Команди «увімкнути» HDMI-CEC від підключених пристроїв:'
'wake.cec.none' = 'У недавньому журналі телевізора немає команд «увімкнути» HDMI-CEC.'
'wake.cec.from' = 'Команд увімкнення: {0}, від: {1}'
'wake.dev.play' = 'програвач (ПК, консоль, ТВ-приставка)'
'wake.dev.rec' = 'записувач'
'wake.dev.tuner' = 'приставка / тюнер'
'wake.dev.audio' = 'саундбар / AV-ресивер'
'wake.dev.other' = 'інший HDMI-пристрій'
'wake.screen' = 'Останні увімкнення / вимкнення екрана:'
'wake.screen.none' = 'У журналі подій немає записів про увімкнення / вимкнення екрана (він зберігає лише останні години).'
'wake.alarms' = 'Програми, що найчастіше будять процесор телевізора (від запуску):'
'wake.tips' = 'Інші часті причини: трансляція або «Дивитися на телевізорі» з телефону вдома (вбудований Chromecast може увімкнути телевізор), сценарії Google Home, власний таймер увімкнення телевізора, мережевий режим очікування («увімкнення через Wi-Fi / LAN» у налаштуваннях живлення) та нічні оновлення.'
'wake.opt.cec' = 'Налаштування HDMI-CEC (заборонити пристроям вмикати телевізор)'
'wake.opt.bg' = 'Обмежити фонову активність програм'
'remote.title' = 'Пульт'
'remote.help' = 'Стрілки = переміщення, Enter = OK, Esc / Backspace = Назад, Home або H = Додому, + / - = гучність, M = без звуку, Пробіл або P = пуск / пауза, I = інфо, S = налаштування, T = ввести текст, Delete = видалити символ, Q = вихід.'
'remote.typeprompt' = 'Текст для введення на телевізорі (Enter = надіслати, порожньо = скасувати)'
'remote.ascii' = 'Введення тексту на телевізорі приймає лише латиницю, цифри та символи — інші символи пропущено.'
'remote.sent' = 'Введено символів: {0}.'
'net.title' = 'Використання інтернету програмами'
'net.reading' = 'Читання мережевої статистики...'
'net.none' = 'Цей пристрій не надає мережеву статистику за програмами.'
'net.since' = 'Дані з {0}. Завантаження (v) / відвантаження (^) за програмами, усі мережі:'
'net.explain' = 'Відеосервіси завантажують багато — це нормально. Відвантаження даних програмами, якими ви не користуєтеся, або позначеними (жовтими) зазвичай означає телеметрію чи рекламу.'
'net.total' = 'Разом: отримано {0}, надіслано {1}.'
'net.prompt' = 'Номер програми для дій або літера'
'net.uid' = 'системний користувач {0}'
'bg.title' = 'Фонова активність'
'bg.explain' = 'Обмежені програми не можуть запускати служби й завдання у фоні або стартувати самі; при відкритті працюють як зазвичай. Корисно для заводських програм, які не можна вимкнути. Записується — скасування через головне меню 9.'
'bg.reading' = 'Читання фонових налаштувань...'
'bg.restricted' = 'ОБМЕЖЕНО'
'bg.normal' = 'звичайно'
'bg.none' = 'Немає рекомендованих програм — натисніть S, щоб знайти будь-яку.'
'bg.restrictall' = 'Обмежити всі рекомендовані програми'
'bg.unrestrictall' = 'Зняти всі фонові обмеження'
'bg.search' = 'Знайти будь-яку встановлену програму'
'bg.searchprompt' = 'Частина імені пакета'
'bg.nomatch' = 'Немає відповідних встановлених програм.'
'bg.done.on' = 'Фон обмежено: {0}'
'bg.done.off' = 'Фон дозволено: {0}'
'bg.failed' = 'Пристрій не прийняв зміну для {0}.'
'bg.skip' = '{0}: пропущено (головний екран, клавіатура, голосовий помічник, встановлено ATools або важливе).'
'bg.count' = 'Змінено програм: {0}.'
'perm.title' = 'Дозволи'
'perm.explain' = 'Які програми можуть використовувати чутливі функції. Виберіть групу, щоб побачити програми. Блокування відкликає дозвіл і додатково забороняє його в app-ops, щоб програма не могла просто отримати його знову. Записується — скасування через головне меню 9.'
'perm.reading' = 'Читання дозволів...'
'perm.g.camera' = 'Камера'
'perm.g.location' = 'Геодані'
'perm.g.contacts' = 'Контакти'
'perm.g.files' = 'Фото, відео та файли'
'perm.g.overlay' = 'Поверх інших програм'
'perm.g.install' = 'Встановлення інших програм'
'perm.g.sms' = 'SMS-повідомлення'
'perm.g.calls' = 'Журнал дзвінків'
'perm.g.phone' = 'Дані телефона (IMEI, номер)'
'perm.g.mic' = 'Мікрофон (відкриває екран Мікрофон)'
'perm.count' = 'з доступом: {0}, без доступу: {1}'
'perm.access' = 'ДОСТУП'
'perm.blocked' = 'немає доступу'
'perm.none' = 'Жодна встановлена програма цього не просить.'
'perm.allow' = 'Дозволити'
'perm.block' = 'Заборонити'
'perm.allowed' = 'Дозволено: {0}'
'perm.blockdone' = 'Заборонено: {0}'
'perm.blockall' = 'Заборонити всім програмам у списку, крім важливих'
'mic.rec' = 'Розпізнавання мовлення: яка програма перетворює голос на текст'
'mic.rec.title' = 'Розпізнавання мовлення'
'mic.rec.explain' = 'Програми на зразок SmartTube передають ваш голос цій програмі, щоб отримати текст. Розпізнавач Google може потребувати Google TV Home; офлайн-розпізнавач, як FUTO Voice Input, працює без нього. Записується — скасування через головне меню 9.'
'mic.rec.current' = 'Поточний розпізнавач мовлення: {0}'
'mic.rec.none' = 'На цьому пристрої не знайдено розпізнавачів мовлення.'
'mic.rec.done' = 'Розпізнавач мовлення: {0}.'
'inst.futo.tip' = 'FUTO Voice Input: відкрийте його один раз на пристрої, щоб завершити налаштування й завантажити модель мовлення. Потім виберіть його в Мікрофон > V (розпізнавання мовлення). Якщо Android запитає, яку програму використати для голосового введення, виберіть FUTO Voice Input. Якщо він нічого не чує — телевізор не передає йому мікрофон пульта; поверніть там же Google.'
'main.open' = 'Відкрити програму на телевізорі'
'open.title' = 'Відкрити програму'
'open.prompt' = 'Номер програми, щоб відкрити, або текст для фільтра (Enter = назад)'
'open.filter' = 'Фільтр: «{0}» (програм: {1})'
'open.none' = 'Відповідних програм немає.'
'con.exit' = 'Повернутися до головного меню: введіть exit, або натисніть Esc на порожньому рядку, або Ctrl+C. Стрілки вгору / вниз — попередні команди.'
}


$Script:Strings['vi'] = @{
'app.title' = 'ATools - Android TV / Google TV'
'yn.yes' = '[C/k]'
'yn.no' = '[c/K]'
'yn.invalid' = 'Trả lời c (có) hoặc k (không).'
'key.invalid' = 'Chọn một trong:'
'pause' = 'Nhấn Enter để tiếp tục'
'choice' = 'Lựa chọn của bạn'
'back' = 'Quay lại'
'cancelled' = 'Đã hủy.'
'invalid.number' = 'Số không hợp lệ.'
'continue.anyway' = 'Vẫn tiếp tục?'
'installed' = 'đã cài'
'downloading' = 'Đang tải xuống...'
'download.failed' = 'Tải xuống thất bại:'
'report.saved' = 'Đã lưu vào: {0}'
'log.fail' = 'Không ghi được nhật ký thay đổi.'
'tv.refused' = 'TV đã từ chối:'
'bye' = 'Đã ngắt kết nối. Để an toàn, bạn có thể tắt lại "Gỡ lỗi USB" trên TV (Cài đặt > Hệ thống > Tùy chọn nhà phát triển).'
'start.reconnect' = 'Đang kết nối lại với TV gần nhất ({0})...'
'adb.title' = 'ADB (Android Debug Bridge)'
'adb.explain' = 'ADB là công cụ chính thức của Google để giao tiếp với thiết bị Android. Đây là thư mục di động (khoảng 7 MB) được giải nén cạnh chương trình này - không cài gì vào Windows. Khi tải về, bạn chấp nhận giấy phép Platform-Tools của Google.'
'adb.download' = 'Tải về ngay?'
'adb.needed' = 'Thao tác này cần ADB.'
'adb.notfound' = 'Không tìm thấy adb.exe sau khi giải nén.'
'adb.ready' = 'ADB đã sẵn sàng.'
'adb.sigok' = 'Chữ ký của adb.exe hợp lệ ({0}).'
'adb.signo' = 'Không xác minh được chữ ký của adb.exe ({0}).'
'find.nolan' = 'Không tìm thấy card mạng gia đình (chỉ có VPN / ảo). Hãy nhập địa chỉ IP của TV.'
'find.scanning' = 'Đang tìm thiết bị Android trong {0} ...'
'find.none' = 'Không tìm thấy TV. Kiểm tra "Gỡ lỗi USB" đã bật và TV cùng mạng, hoặc nhập địa chỉ IP của TV.'
'find.found' = 'Đã tìm thấy:'
'find.pick' = 'Số để kết nối (Enter = 1)'
'conn.title' = 'Kết nối với TV'
'conn.last' = 'Kết nối với TV gần nhất ({0})'
'conn.search' = 'Tự động tìm trong mạng của tôi'
'conn.typeip' = 'Nhập địa chỉ IP của TV'
'conn.pair' = 'Ghép nối bằng mã ("Gỡ lỗi không dây", firmware mới)'
'conn.usb' = 'Thiết bị cắm cáp USB'
'conn.help' = 'Làm sao bật gỡ lỗi trên TV?'
'conn.ipprompt' = 'Địa chỉ IP (vd. 192.168.1.23 hoặc 192.168.1.23:5555)'
'conn.connecting' = 'Đang kết nối {0} ...'
'conn.unreachable' = 'Không thể kết nối TV tại địa chỉ đó.'
'conn.unreachable.hint' = 'Kiểm tra IP, TV đang bật và gỡ lỗi đã bật. "Gỡ lỗi không dây" dùng cổng khác - hãy dùng tìm kiếm hoặc ghép nối.'
'conn.lookattv' = 'Hãy nhìn TV: cửa sổ "Cho phép gỡ lỗi USB?" sẽ hiện ra.'
'conn.allow' = 'Đánh dấu "Luôn cho phép từ máy tính này" và chọn Cho phép. Đang chờ tối đa 2 phút...'
'conn.notauth' = 'TV chưa cho phép máy tính này.'
'conn.notauth.hint' = 'Nếu không có cửa sổ nào, hãy tắt rồi bật lại gỡ lỗi trên TV và thử lại.'
'conn.ok' = 'Đã kết nối {0}.'
'conn.lost' = 'Mất kết nối với TV - đang kết nối lại...'
'usb.none' = 'Không tìm thấy thiết bị USB.'
'pair.explain' = 'Trên TV: Tùy chọn nhà phát triển > Gỡ lỗi không dây > "Ghép nối thiết bị bằng mã ghép nối". Màn hình sẽ hiện IP:cổng và mã 6 chữ số.'
'pair.hostport' = 'IP:cổng hiện trong cửa sổ ghép nối'
'pair.code' = 'Mã 6 chữ số'
'pair.ok' = 'Đã ghép nối.'
'pair.next' = 'Giờ dùng IP:cổng hiện ở màn hình chính của Gỡ lỗi không dây (cổng khác).'
'pair.connectport' = 'IP:cổng ở màn hình chính của Gỡ lỗi không dây'
'pair.fail' = 'Ghép nối thất bại. Mã hết hạn nhanh - mở lại cửa sổ ghép nối và thử lại.'
'help.title' = 'Bật gỡ lỗi (một lần)'
'help.1' = '1. Cài đặt > Hệ thống > Giới thiệu (hoặc Tùy chọn thiết bị > Giới thiệu). Nhấn OK 7 lần vào "Bản dựng" / "Bản dựng Android TV OS" cho đến khi báo bạn là nhà phát triển.'
'help.2' = '2. Cài đặt > Hệ thống > Tùy chọn nhà phát triển: bật "Gỡ lỗi USB". Trên nhiều TV việc này cũng cho phép kết nối mạng qua cổng 5555.'
'help.3' = '3. Nếu có "Gỡ lỗi không dây", hãy bật nó và dùng tùy chọn ghép nối.'
'help.4' = '4. IP của TV: Cài đặt > Mạng và Internet > mạng của bạn. Nếu không mở được Cài đặt, xem danh sách thiết bị trong router.'
'help.5' = '5. Máy tính và TV phải cùng mạng gia đình. Ứng dụng VPN trên máy tính có thể chặn kết nối nội bộ - cho phép truy cập LAN hoặc tạm dừng chúng.'
'help.6' = '6. Lần kết nối đầu, TV hiện "Cho phép gỡ lỗi USB?": đánh dấu "Luôn cho phép" và chọn Cho phép.'
'help.7' = 'Khi xong, bạn có thể tắt gỡ lỗi lại - an toàn nhất.'
'main.connected' = 'Đã kết nối: {0}  ({1})  Android {2}'
'main.notconnected' = 'Chưa kết nối TV - chọn [1], hoặc bất kỳ thao tác nào và chương trình sẽ hỏi.'
'main.connect' = 'Kết nối với TV / đổi TV'
'main.scan' = 'Quét phần mềm quảng cáo, mã độc và ứng dụng rác'
'main.list' = 'Ứng dụng đã cài - danh sách đầy đủ kèm mô tả (quản lý ứng dụng)'
'main.install' = 'Cài ứng dụng hữu ích (máy tính này tải về, không cần Play Store)'
'main.apk' = 'Cài tệp APK / APKS / XAPK từ máy tính này'
'main.home' = 'Màn hình chính: thay launcher / tắt launcher gốc'
'main.tweaks' = 'Tinh chỉnh: DNS chặn quảng cáo, bật bằng HDMI-CEC, hiệu ứng, bộ nhớ đệm'
'main.backup' = 'Sao lưu trạng thái ứng dụng và cài đặt'
'main.undo' = 'Hoàn tác các thay đổi do chương trình này thực hiện'
'main.restore' = 'Khôi phục trạng thái ứng dụng từ bản sao lưu'
'main.console' = 'Bảng lệnh ADB (nâng cao)'
'main.emergency' = 'KHẨN CẤP: không có màn hình chính / không mở được Cài đặt'
'main.reboot' = 'Khởi động lại TV'
'main.lang' = 'Ngôn ngữ'
'main.quit' = 'Thoát'
'reboot.confirm' = 'Khởi động lại TV ngay?'
'reboot.done' = 'TV đang khởi động lại. Chờ khoảng một phút trước thao tác tiếp theo.'
'state.enabled' = 'bật'
'state.disabled' = 'đã tắt'
'state.removed' = 'đã gỡ cho người dùng'
'state.absent' = 'chưa cài'
'src.preinstalled' = 'cài sẵn'
'lbl.package' = 'Gói'
'lbl.type' = 'Loại'
'lbl.risk' = 'Rủi ro'
'lbl.state' = 'Trạng thái'
'lbl.source' = 'Nguồn'
'lbl.version' = 'Phiên bản'
'lbl.whatitis' = 'Đây là gì:'
'lbl.youlose' = 'Bạn mất:'
'act.disable' = 'Tắt'
'act.enable' = 'Bật'
'act.remove' = 'Gỡ cho người dùng (có thể hoàn tác)'
'act.uninstall' = 'Gỡ cài đặt hoàn toàn'
'act.restore' = 'Cài lại (bản gốc)'
'act.skip' = 'Bỏ qua'
'act.stop' = 'Dừng'
'act.open' = 'Mở trên TV'
'act.forcestop' = 'Buộc dừng ngay'
'act.settings' = 'Mở trang cài đặt của nó trên TV'
'act.cleardata' = 'Xóa toàn bộ dữ liệu (không thể hoàn tác)'
'app.disabled' = 'Đã tắt (hoàn tác: menu chính 9).'
'app.enabled' = 'Đã bật.'
'app.removed' = 'Đã gỡ cho người dùng này (hoàn tác: menu chính 9).'
'app.restored' = 'Đã cài lại.'
'app.uninstalled' = 'Đã gỡ cài đặt.'
'app.tryremove' = 'Thử "gỡ cho người dùng" thay thế (cũng có thể hoàn tác)?'
'app.backupapk' = 'Giữ bản sao APK trước (để hoàn tác có thể cài lại)?'
'app.nolaunch' = 'Ứng dụng này không có màn hình để mở trên TV.'
'app.opened' = 'Đã mở trên TV.'
'app.stopped' = 'Đã dừng.'
'app.settingsopen' = 'Trang cài đặt của nó đang mở trên TV.'
'app.clearwarn' = 'Thao tác này xóa vĩnh viễn dữ liệu, đăng nhập và cài đặt của ứng dụng. Không thể hoàn tác.'
'app.cleared' = 'Đã xóa dữ liệu.'
'home.iscurrent' = 'Ứng dụng này là MÀN HÌNH CHÍNH HIỆN TẠI. Tắt nó khi không có màn hình chính khác sẽ khiến TV không còn màn hình chính (sửa bằng tùy chọn KHẨN CẤP).'
'backup.title' = 'Sao lưu'
'backup.explain' = 'Lưu danh sách đầy đủ ứng dụng (bật / tắt) và mọi cài đặt Android vào backups\<thiết bị>\<ngày giờ> trên máy tính này. Menu chính 0 có thể đưa từng ứng dụng về trạng thái đã lưu ở đây.'
'backup.saved' = 'đã lưu {0}'
'backup.askapk' = 'Sao chép cả tệp APK của các ứng dụng bạn tự cài? (có thể mất thời gian)'
'backup.apkok' = 'Đã lưu {0} trên {1} tệp APK'
'backup.apkfail' = 'Không sao chép được APK của {0}.'
'backup.done' = 'Đã lưu bản sao lưu vào: {0}'
'scan.title' = 'Quét phần mềm quảng cáo, mã độc và ứng dụng rác'
'scan.reading' = 'Đang đọc danh sách ứng dụng...'
'scan.noread' = 'Không đọc được danh sách ứng dụng.'
'scan.checksec' = 'Đang kiểm tra bảo mật...'
'scan.summary' = 'Ứng dụng: {0}.  Quảng cáo / rác đã biết: {1}.  Cảnh báo bảo mật: {2}.  Tên đáng ngờ: {3}.'
'scan.sechead' = 'Kiểm tra bảo mật:'
'scan.secfinding' = 'Cảnh báo bảo mật'
'scan.unrecognised' = 'Không xác định'
'scan.unrec.info' = 'Không có trong danh sách của chương trình. Tên gợi ý quảng cáo, theo dõi hoặc đề xuất - chỉ tắt nếu bạn chắc chắn.'
'scan.unrec.lose' = 'Không rõ - có thể không gì, có thể là tính năng của nhà sản xuất.'
'scan.nothing' = 'Không còn mục nào đang bật cần xử lý.'
'scan.review' = 'Xem lần lượt {0} mục đang bật ngay?'
'scan.keys' = 'D = tắt (khuyên dùng; vẫn ở trên thiết bị nhưng không bao giờ chạy), R = gỡ cho người dùng (có thể hoàn tác), U = gỡ hoàn toàn (ứng dụng bạn tự cài), Enter = bỏ qua, Q = dừng.'
'scan.notfactory' = 'Cài riêng - không thuộc phần mềm gốc.'
'scan.done' = 'Đã xem xong.'
'scan.updatenote' = 'Bản cập nhật firmware lớn đôi khi bật lại ứng dụng đã tắt - hãy quét lại sau đó.'
'sec.fakesys' = '{0}: đặt tên như thành phần hệ thống Android / Google nhưng được cài riêng - kiểu ngụy trang điển hình của mã độc.'
'sec.access' = '{0} có quyền trợ năng: có thể đọc mọi thứ trên màn hình và nhấn nút. Bình thường với launcher / ứng dụng gán nút bạn chọn.'
'sec.notif' = '{0} có thể đọc mọi thông báo.'
'sec.admin' = '{0} là quản trị viên thiết bị (có thể khóa thiết bị và chống gỡ cài đặt).'
'sec.overlay' = '{0} có thể hiển thị trên ứng dụng khác (cách phổ biến để hiện quảng cáo bật lên).'
'sec.installer' = '{0} được phép cài ứng dụng khác.'
'sec.sideload' = '{0} được cài từ ngoài cửa hàng ứng dụng.'
'sec.vo1d' = 'Phát hiện tệp của mã độc TV box Android.Vo1d trong phân vùng hệ thống. Tắt ứng dụng không loại bỏ được - hãy cài firmware chính thức của nhà sản xuất.'
'sec.root' = 'Thiết bị đã root (có "su"). Chỉ ổn nếu bạn tự làm.'
'list.title' = 'Ứng dụng đã cài'
'list.reading' = 'Đang đọc tất cả ứng dụng đã cài (vài giây)...'
'list.legend' = 'ON / OFF / DEL = trạng thái.  SYS = ứng dụng gốc, SYS+ = ứng dụng gốc đã cập nhật, USER = cài sau.  Vàng = quảng cáo/rác, đỏ = đáng ngờ.'
'list.status' = 'Hiển thị {0} / {1} ứng dụng ({2}). Có mô tả cho {3}.'
'list.textfilter' = 'Bộ lọc văn bản: "{0}"'
'list.f.USER' = 'bạn tự cài + bị gắn cờ'
'list.f.ALL' = 'tất cả ứng dụng'
'list.f.SYS' = 'ứng dụng gốc'
'list.f.OFF' = 'đã tắt / đã gỡ'
'list.find' = 'Tìm văn bản'
'list.export' = 'Xuất ra CSV'
'list.refresh' = 'Làm mới'
'list.prompt' = 'Số ứng dụng để xem chi tiết/thao tác, hoặc một chữ cái'
'list.findprompt' = 'Văn bản cần tìm (Enter = xóa)'
'list.nodesc' = 'Không có mô tả cho gói này.'
'list.essential' = 'Đây là thành phần hệ thống thiết yếu. Thay đổi có thể làm hỏng thiết bị.'
'cat.launchers' = 'Màn hình chính (launcher)'
'cat.vpn' = 'VPN / proxy'
'cat.browsers' = 'Trình duyệt'
'cat.media' = 'Video và đa phương tiện'
'cat.tools' = 'Công cụ'
'inst.title' = 'Cài ứng dụng hữu ích'
'inst.explain' = 'Máy tính này tải từng ứng dụng từ nguồn chính thức (GitHub của nhà phát triển, F-Droid hoặc trang chính thức) và cài thẳng vào thiết bị. Không cần Play Store hay tài khoản Google. Các ứng dụng này không cập nhật qua Play Store - chạy lại tùy chọn này để cập nhật.'
'inst.prompt' = 'Số để cài (vd. 2 hoặc 2,7,9), B = quay lại'
'inst.skiptok' = 'Đã bỏ qua "{0}"'
'inst.already' = 'Đã cài ({0}).'
'inst.update' = 'Tải và cài lại bản mới nhất (cập nhật)?'
'inst.abi' = 'Loại bộ xử lý: {0}'
'inst.fdroid' = 'F-Droid: phiên bản {0}'
'inst.fdroidnone' = 'F-Droid không có bản cho bộ xử lý này.'
'inst.ghrelease' = 'Bản phát hành GitHub {0}, tệp {1}'
'inst.noapkasset' = 'Bản phát hành GitHub mới nhất ({0}) không có tệp APK.'
'inst.kodi' = 'Kodi {0} ({1})'
'inst.lookupfail' = 'Không tìm thấy bản tải:'
'inst.downloading' = 'Đang tải {0}'
'inst.toosmall' = 'Tệp tải về quá nhỏ - không phải ứng dụng.'
'inst.saved' = 'Đã lưu {0} ({1} MB)  SHA-256: {2}'
'inst.installing' = 'Đang cài vào thiết bị...'
'inst.failed' = 'Cài đặt thất bại:'
'inst.ok' = 'Đã cài: {0}'
'inst.okupdate' = 'Đã cài (cập nhật ứng dụng có sẵn).'
'inst.updatenote' = 'Để cập nhật sau, chạy lại tùy chọn này (cài đặt được giữ nguyên).'
'inst.opennow' = 'Mở ngay trên thiết bị?'
'inst.tryplay' = 'Mở trang Play Store trên thiết bị thay thế?'
'inst.playopen' = 'Trang Play Store đang mở trên thiết bị.'
'inst.e.sig' = 'Đã có bản từ nguồn khác (vd. Play Store) với chữ ký khác. Hãy gỡ nó trước.'
'inst.e.abi' = 'Tệp này dành cho loại bộ xử lý khác.'
'inst.e.sdk' = 'Ứng dụng cần phiên bản Android mới hơn thiết bị.'
'inst.e.space' = 'Không đủ dung lượng trống. Thử Tinh chỉnh > xóa bộ nhớ đệm, hoặc gỡ bớt ứng dụng.'
'inst.e.downgrade' = 'Đã cài phiên bản mới hơn.'
'inst.e.parse' = 'Tệp không phải ứng dụng hợp lệ, bị hỏng, hoặc là gói phải cài dạng .apks / .xapk.'
'apk.title' = 'Cài tệp ứng dụng từ máy tính này'
'apk.warn' = 'Chỉ cài tệp từ trang chính thức hoặc GitHub của nhà phát triển. APK từ các trang tải bất kỳ là nguồn chính của phần mềm quảng cáo. Hỗ trợ: .apk (một hoặc nhiều phần cùng lúc), gói .apks và .xapk.'
'apk.dialog' = 'Chọn tệp ứng dụng để cài'
'apk.typepath' = 'Chưa chọn tệp trong cửa sổ - bạn cũng có thể dán hoặc kéo tệp vào cửa sổ này.'
'apk.path' = 'Đường dẫn tệp (nhiều tệp: "đường1" "đường2")'
'apk.notfound' = 'Không tìm thấy tệp: {0}'
'apk.apkm' = 'Tệp .apkm bị APKMirror mã hóa và không cài trực tiếp được - hãy tải bản .apk hoặc .apks.'
'apk.confirm' = 'Cài ngay?'
'apk.multi' = 'Nhiều tệp .apk: cài cùng nhau như một ứng dụng chia nhỏ.'
'apk.bundleparts' = 'Đã mở gói: đang cài {0} phần phù hợp với thiết bị này.'
'apk.emptybundle' = 'Không có tệp ứng dụng trong gói.'
'apk.bundlefail' = 'Không mở được gói:'
'apk.obb' = 'Đã sao chép dữ liệu game bổ sung (OBB).'
'home.title' = 'Màn hình chính (launcher)'
'home.explain' = 'Chọn màn hình chính không quảng cáo. Chương trình tải về máy tính này, cài đặt, gán nút Home cho nó và - nếu màn hình gốc không nhả nút Home - có thể tắt màn hình gốc (tiết kiệm bộ nhớ, có kiểm tra an toàn tự động).'
'home.current' = 'Màn hình chính hiện tại: {0}'
'home.currentmark' = 'màn hình chính hiện tại'
'home.nohome' = 'dự phòng khẩn cấp - không phải màn hình chính thật!'
'home.otherinstalled' = 'Ứng dụng màn hình chính khác đã cài trên TV này.'
'home.stockdisabled' = 'Màn hình chính gốc đã tắt: {0}'
'home.menu.disablestock' = 'Tắt màn hình chính gốc ngay (giữ launcher hiện tại)'
'home.menu.restore' = 'Bật lại màn hình chính gốc'
'home.needother' = 'Hãy thiết lập launcher khác trước (chọn từ danh sách).'
'home.installing' = 'Đang cài {0}...'
'home.notinstalled' = 'Không cài được launcher.'
'home.openonce' = 'Mở một lần để hoàn tất thiết lập ban đầu (chấp nhận yêu cầu trên TV)...'
'home.setting' = 'Đang đặt làm màn hình chính mặc định...'
'home.isdefault' = '{0} giờ là ứng dụng màn hình chính mặc định.'
'home.rejected' = 'Hệ thống không chấp nhận ứng dụng màn hình chính mặc định khác (bình thường trên Google TV).'
'home.testing' = 'Kiểm tra: đang nhấn nút Home của TV...'
'home.works' = 'Nút Home mở màn hình chính mới.'
'home.stillopens' = 'Nút Home vẫn mở: {0}'
'home.offerstock' = 'Màn hình chính gốc vẫn được cài và chạy nền. Tắt nó giải phóng bộ nhớ và ngăn quảng cáo / đề xuất của nó tải.'
'home.disablestock.q' = 'Tắt luôn màn hình chính gốc?'
'home.options' = 'Màn hình chính gốc giữ nút Home. Chọn cách khắc phục:'
'home.opt.disable' = 'Tắt màn hình chính gốc (đáng tin nhất, giải phóng bộ nhớ; kiểm tra tự động)'
'home.opt.override' = 'Giữ bản gốc và để launcher mới bắt nút Home (dịch vụ trợ năng)'
'home.opt.leave' = 'Để nguyên'
'home.override.on' = 'Đã bật dịch vụ nút Home.'
'home.override.projectivy' = 'Trong Projectivy: Cài đặt > Chung > "Override current launcher" phải BẬT.'
'home.override.tvlauncher' = 'Trong cài đặt TV Launcher, bật "Home key override".'
'home.override.manual' = 'Mở cài đặt launcher, bật bắt nút Home, rồi nhấn Home.'
'home.override.none' = '{0} không có dịch vụ nút Home - dùng tùy chọn 1.'
'home.notahome' = '{0} không phải ứng dụng màn hình chính.'
'home.nostock' = 'Không có màn hình chính gốc nào đang bật.'
'home.disablestock.title' = 'Tắt màn hình chính gốc'
'home.stocklist' = 'Sẽ tắt: {0}'
'home.disablestock.warn' = 'Bạn mất đề xuất, quảng cáo và lối tắt của nhà sản xuất trên màn hình gốc (trên Google TV còn mất chọn hồ sơ và thẻ "Dành cho bạn"). Ứng dụng, Play Store, nguồn vào và tìm kiếm giọng nói vẫn hoạt động. Sau đó phải mở Cài đặt từ launcher mới.'
'home.settingsvisible' = 'Cài đặt TV có trong danh sách ứng dụng, launcher mới có thể mở được.'
'home.settingshidden' = 'Cài đặt TV KHÔNG có trong danh sách ứng dụng. Dùng launcher có nút Cài đặt riêng (Projectivy có), hoặc menu chính E > mở Cài đặt.'
'home.emergencynote' = 'Nếu có sự cố: menu chính [E] KHẨN CẤP sẽ bật lại màn hình chính gốc.'
'home.disablestock.confirm' = 'Tắt ngay?'
'home.stockoff' = 'Đã tắt màn hình chính gốc ({0} ứng dụng). Launcher mới là màn hình chính của bạn.'
'home.safety' = 'Kiểm tra an toàn thất bại: launcher mới không tiếp quản. Đang bật lại màn hình chính gốc...'
'home.restoredstock' = 'Đã khôi phục màn hình chính gốc.'
'emerg.title' = 'KHẨN CẤP - không có màn hình chính / không có Cài đặt'
'emerg.explain' = 'Dùng khi TV hiện màn hình đen hoặc "không có ứng dụng màn hình chính", hoặc không mở được Cài đặt (vd. sau khi tự tắt launcher gốc).'
'emerg.noconn' = 'Chưa kết nối. Tìm IP của TV trong danh sách thiết bị của router và dùng "Nhập địa chỉ IP của TV". Nếu bạn dùng "Gỡ lỗi không dây", hãy dùng tìm kiếm mạng (tìm được cổng ngẫu nhiên). Không có kết nối: nhấn nút Cài đặt / bánh răng trên điều khiển, bảng của nút Nguồn vào, hoặc nói "mở cài đặt" với Trợ lý, rồi Cài đặt > Ứng dụng > Xem tất cả ứng dụng > Hiện ứng dụng hệ thống > ứng dụng màn hình chính > Bật.'
'emerg.opt.home' = 'Bật lại màn hình chính gốc và sửa nút Home'
'emerg.opt.settings' = 'Mở Cài đặt trên màn hình ngay'
'emerg.opt.undoall' = 'Hoàn tác các thay đổi do chương trình này thực hiện'
'emerg.enabled' = 'Đã bật lại: {0}'
'emerg.result' = 'Đã bật lại {0} ứng dụng gốc. Màn hình đang hiện: {1}'
'emerg.settingsopen' = 'Cài đặt giờ sẽ được mở trên TV.'
'tw.title' = 'Tinh chỉnh'
'tw.dns' = 'Chặn quảng cáo toàn thiết bị bằng DNS riêng tư'
'tw.cec' = 'HDMI-CEC: không cho thiết bị khác bật TV'
'tw.anim' = 'Tốc độ hiệu ứng (menu nhanh hơn)'
'tw.cache' = 'Xóa bộ nhớ đệm của mọi ứng dụng (giải phóng dung lượng, an toàn)'
'tw.privacy' = 'Danh sách kiểm tra quyền riêng tư'
'tw.anim.off' = 'tắt'
'tw.anim.normal' = 'bình thường'
'tw.anim.done' = 'Đã đổi {0} / 3 cài đặt hiệu ứng.'
'tw.cache.done' = 'Đã xóa bộ nhớ đệm ứng dụng.'
'dns.old' = 'DNS riêng tư cần Android 9 trở lên.'
'dns.current' = 'Hiện tại: chế độ={0}, máy chủ={1}'
'dns.explain' = 'DNS riêng tư khiến toàn bộ thiết bị phân giải địa chỉ web qua máy chủ lọc chặn tên miền quảng cáo và theo dõi - trong mọi ứng dụng. Không chặn quảng cáo đến từ cùng máy chủ với video (YouTube). Nếu có gì ngừng hoạt động, chọn "tắt".'
'dns.adguard' = 'chặn quảng cáo và trình theo dõi'
'dns.mullvad' = 'chặn quảng cáo và trình theo dõi'
'dns.custom' = 'Tên máy chủ DNS-over-TLS tùy chỉnh'
'dns.off' = 'Tắt (DNS thường)'
'dns.hostprompt' = 'Tên máy chủ (vd. dns.example.com)'
'dns.badhost' = 'Đây không phải tên máy chủ hợp lệ.'
'dns.ok' = 'Đã đặt DNS riêng tư thành {0}.'
'dns.fail' = 'Thiết bị không chấp nhận cài đặt.'
'dns.offok' = 'Đã tắt DNS riêng tư.'
'cec.state' = 'CEC bật: {0}  bật bằng lệnh HDMI: {1}  (cài đặt chung: {2} / {3})'
'cec.explain' = 'Máy chơi game, loa thanh, đầu thu và một số máy tính gửi lệnh HDMI-CEC làm TV bật lên. Nhà sản xuất có thể có menu riêng cho việc này (T-Link, Bravia Sync, Anynet+...) - hãy kiểm tra cả menu đó.'
'cec.nowake' = 'Giữ CEC nhưng không cho thiết bị bật TV'
'cec.off' = 'Tắt hẳn HDMI-CEC'
'cec.on' = 'Bật lại hẳn HDMI-CEC'
'cec.done' = 'Xong.'
'cec.fail' = 'TV này không cho thay đổi từ máy tính - hãy dùng menu của TV.'
'priv.1' = '1. Cài đặt > Quyền riêng tư > Quảng cáo: xóa hoặc đặt lại ID quảng cáo và từ chối quảng cáo cá nhân hóa.'
'priv.2' = '2. Cài đặt > Quyền riêng tư > Sử dụng và chẩn đoán: tắt.'
'priv.3' = '3. Cài đặt > Quyền riêng tư > Vị trí: tắt nếu không cần.'
'priv.4' = '4. Menu quyền riêng tư của nhà sản xuất (thường ở Cài đặt > Quyền riêng tư, Hệ thống hoặc "Thỏa thuận người dùng"): rút đồng ý với "thông tin xem", ACR / nhận dạng nội dung và chương trình "cải thiện trải nghiệm".'
'priv.5' = '5. Google TV: Cài đặt > Tài khoản > tài khoản của bạn > "Chế độ chỉ ứng dụng" loại bỏ mọi hàng đề xuất.'
'priv.6' = '6. Cài đặt > Ứng dụng > Bảo mật > Nguồn không xác định: không cho ứng dụng nào cài ứng dụng khác trừ khi cần.'
'undo.title' = 'Hoàn tác thay đổi'
'undo.none' = 'Không có gì để hoàn tác cho thiết bị này.'
'undo.all' = 'Hoàn tác tất cả'
'undo.one' = 'Lần lượt từng mục'
'undo.pick' = 'Chọn số'
'undo.pickprompt' = 'Số cần hoàn tác (vd. 1,3)'
'undo.ask' = 'Hoàn tác {0} {1}?'
'undo.done' = 'Đã hoàn tác: {0} {1}'
'undo.fail' = 'Không hoàn tác được: {0} {1}'
'undo.noapk' = 'Không có bản sao APK của {0} - cài lại từ nguồn (menu Cài ứng dụng hoặc Play Store).'
'undo.restartnote' = 'Một số thay đổi chỉ có hiệu lực đầy đủ sau khi khởi động lại.'
'restore.title' = 'Khôi phục trạng thái ứng dụng từ bản sao lưu'
'restore.none' = 'Không tìm thấy bản sao lưu.'
'restore.pick' = 'Số bản sao lưu (Enter = hủy)'
'restore.nothing' = 'Mọi ứng dụng đang bật lúc sao lưu vẫn đang bật.'
'restore.count' = '{0} ứng dụng đang bật lúc sao lưu nhưng nay không còn:'
'restore.confirm' = 'Bật lại tất cả?'
'con.title' = 'Bảng lệnh ADB'
'con.warn' = 'CẢNH BÁO: lệnh gõ ở đây gửi thẳng tới thiết bị, không có lưới an toàn. Một số lệnh (uninstall, clear, settings put, rm, wipe...) có thể không hoàn tác được hoặc làm thiết bị không dùng được, và KHÔNG được ghi lại để hoàn tác. Chỉ chạy lệnh bạn hiểu.'
'con.help' = 'Gõ lệnh adb (vd. "shell pm list packages", "reboot") hoặc thẳng lệnh shell của thiết bị (vd. "pm list packages -d", "dumpsys battery"). "adb" và thiết bị được thêm tự động. Esc dừng lệnh đang chạy (vd. logcat). Gõ exit để thoát.'
'con.accept' = 'Tôi hiểu - mở bảng lệnh?'
'con.nointeractive' = 'Không hỗ trợ shell tương tác ở đây - hãy gõ lệnh trực tiếp.'
'con.nos' = 'Thiết bị được chọn tự động - bỏ "-s".'
'con.danger' = 'Lệnh này có thể thay đổi hoặc xóa dữ liệu trên thiết bị và có thể không hoàn tác được.'
'con.runanyway' = 'Vẫn chạy?'
'con.stopped' = 'Đã dừng.'
'main.files' = 'Gửi tệp từ máy tính này vào thư mục Download của TV'
'files.title' = 'Gửi tệp tới TV'
'files.explain' = 'Sao chép tệp hoặc cả thư mục từ máy tính này vào thư mục Download của thiết bị (/sdcard/Download). Video, nhạc, ảnh, APK, tài liệu - mọi loại tệp. Mở bằng trình quản lý tệp (vd. Material Files) hoặc trình phát như VLC hay Kodi.'
'files.pickfiles' = 'Chọn tệp'
'files.pickfolder' = 'Chọn cả thư mục'
'files.show' = 'Hiện nội dung thư mục Download của TV'
'files.dialog' = 'Chọn tệp cần gửi'
'files.folderdialog' = 'Chọn thư mục cần gửi'
'files.space' = 'Dung lượng trống trên TV: {0} GB. Cần gửi: {1} MB.'
'files.nospace' = 'Có lẽ TV không đủ dung lượng trống.'
'files.esc' = 'Tệp lớn có thể mất thời gian. Esc hủy tệp hiện tại.'
'files.sending' = 'Đang gửi {0} ...'
'files.ok' = 'Đã gửi: {0}'
'files.fail' = 'Không gửi được: {0}'
'files.done' = '{0} mục giờ nằm trong {1} trên TV.'
'files.where' = 'Trên TV: mở trình quản lý tệp (Material Files trong "Cài ứng dụng hữu ích") hoặc VLC / Kodi rồi vào Download.'
'files.listing' = 'Nội dung {0} trên TV:'
'cat.games' = 'Trò chơi và stream game'
'inst.matvt.setup' = 'Đang thiết lập MATVT: trước tiên quyền hiển thị trên ứng dụng khác, sau đó bật dịch vụ...'
'inst.matvt.ok' = 'MATVT đã sẵn sàng. Nút Info trên điều khiển (hoặc phím bạn đặt) hiện / ẩn con trỏ. Nếu điều khiển ngừng phản hồi, dùng ATools > Hoàn tác, hoặc cắm chuột USB và tắt MATVT trong Cài đặt > Trợ năng.'
'inst.matvt.fail' = 'Không tự hoàn tất được thiết lập MATVT. Trên TV: trước tiên Cài đặt > Ứng dụng > Quyền truy cập đặc biệt > Hiển thị trên ứng dụng khác > MATVT: cho phép; sau đó mới Cài đặt > Trợ năng > MATVT: bật.'
'dev.title' = 'Bạn đang làm việc với loại thiết bị nào?'
'dev.tv' = 'Android TV / Google TV  (TCL, Sony, Philips, Xiaomi, Haier, Hisense Android, NVIDIA SHIELD, Chromecast, TV box...)'
'dev.yaos' = 'YaOS - Yandex TV  (Yandex TV Station, Hartens, DEXP, Hyundai, Leff, Novex, Starwind và các TV khác có Alice)'
'dev.salute' = 'Salute TV - Sber  (TV StarOS, SberBox)'
'dev.fire' = 'Amazon Fire TV  (Fire TV Stick, Fire TV Cube, TV Fire TV Edition)'
'dev.phone' = 'Điện thoại hoặc máy tính bảng Android  (Samsung, Xiaomi / Redmi / POCO, Realme / OPPO / OnePlus, Vivo, Tecno / Infinix / itel, Motorola...)'
'dev.other' = 'Hệ điều hành TV khác (Samsung Tizen, LG webOS, Roku, Hisense VIDAA) - có thể làm gì'
'dev.tv.short' = 'Android TV / Google TV'
'dev.yaos.short' = 'YaOS (Yandex TV)'
'dev.salute.short' = 'Salute TV (Sber)'
'dev.fire.short' = 'Amazon Fire TV'
'dev.phone.short' = 'Điện thoại / máy tính bảng Android'
'dev.detected' = 'Thiết bị đã kết nối có vẻ là: {0}.'
'dev.switch' = 'Chuyển sang loại thiết bị này (khuyên dùng)?'
'main.devtype' = 'Loại thiết bị: {0}'
'main.changedev' = 'Đổi loại thiết bị'
'other.title' = 'Hệ điều hành TV khác'
'other.why' = 'Samsung Tizen, LG webOS, Roku và Hisense VIDAA không cho quản lý ứng dụng từ máy tính (không có ADB). Công cụ nhà phát triển của chúng cần tài khoản hãng và không thể gỡ hay tắt ứng dụng hệ thống - nên ATools không dọn được chúng. Tuy vậy bạn vẫn có thể tắt theo dõi và quảng cáo trong menu (tên khác nhau theo đời máy):'
'other.tizen' = 'Samsung (Tizen): Cài đặt > Hỗ trợ (hoặc Chung & Quyền riêng tư) > Điều khoản & Quyền riêng tư: tắt Dịch vụ thông tin xem, Quảng cáo theo sở thích và Dịch vụ nhận dạng giọng nói.'
'other.webos' = 'LG (webOS): Cài đặt > Tất cả cài đặt > Chung > Hệ thống > Cài đặt bổ sung: tắt Live Plus và Quảng cáo màn hình chính. Trong Thỏa thuận người dùng, rút Thông tin xem, Thông tin giọng nói và Quảng cáo theo sở thích.'
'other.roku' = 'Roku: Cài đặt > Quyền riêng tư > Trải nghiệm Smart TV: tắt "Dùng thông tin từ nguồn vào TV". Cài đặt > Quyền riêng tư > Quảng cáo: bật "Giới hạn theo dõi quảng cáo".'
'other.vidaa' = 'Hisense (VIDAA): Cài đặt > Hệ thống / Hỗ trợ > Quyền riêng tư: tắt thông tin xem (Nội dung thông minh / ACR) và cá nhân hóa quảng cáo.'
'other.router' = 'Chặn quảng cáo tốt nhất cho các TV này: đặt DNS của router thành DNS chặn quảng cáo như AdGuard DNS (94.140.14.14 và 94.140.15.15), hoặc dùng Pi-hole / AdGuard Home. Cách này chặn quảng cáo và theo dõi trên mọi thiết bị trong nhà.'
'other.android' = 'Nếu TV của bạn thực ra chạy Android TV / Google TV, YaOS, Salute TV hoặc Fire OS, hãy chọn loại đó - mọi thứ trong ATools đều hoạt động.'
'help.phone.1' = 'Cài đặt > Giới thiệu về điện thoại: chạm 7 lần vào "Số bản dựng" cho đến khi báo bạn là nhà phát triển (Xiaomi: "Phiên bản MIUI" / "Phiên bản HĐH"; Samsung: Thông tin điện thoại > Thông tin phần mềm > Số hiệu bản tạo).'
'help.phone.2' = 'Cài đặt > Hệ thống > Tùy chọn nhà phát triển (Xiaomi: Cài đặt bổ sung > Tùy chọn nhà phát triển): bật "Gỡ lỗi USB". Xiaomi còn cần "Gỡ lỗi USB (Cài đặt bảo mật)" và "Cài đặt qua USB" để cài ứng dụng (cần tài khoản Mi và thẻ SIM).'
'help.phone.3' = 'Cắm điện thoại bằng cáp USB (chọn "Truyền tệp" nếu được hỏi) và dùng tùy chọn [4] USB. Hoặc dùng "Gỡ lỗi không dây" (Android 11+) với tùy chọn [3] - điện thoại và máy tính cùng Wi-Fi.'
'help.phone.4' = 'Chấp nhận "Cho phép gỡ lỗi USB?" trên điện thoại và đánh dấu "Luôn cho phép từ máy tính này".'
'help.phone.5' = 'Nếu Windows không thấy điện thoại: thử cáp / cổng USB khác; Samsung có thể cần driver Samsung USB, hãng khác cần driver Google USB.'
'help.yaos.1' = 'Cài đặt > Thiết bị > Giới thiệu (tên có thể khác): nhấn OK 7 lần vào số bản dựng để mở tùy chọn nhà phát triển, rồi bật "Gỡ lỗi USB" / "ADB".'
'help.yaos.2' = 'Trên firmware 2025+ thường không có công tắc này. Nhiều TV YaOS (Hartens, DEXP, Hyundai, Leff, Novex, Starwind...) dùng bo mạch CVTE có menu kỹ thuật: với điều khiển IR có nút Menu, giữ Menu ~1 giây, thả ra, nhấn Trái Lên Trái Lên, rồi Quay lại (mã khác: Menu 1 1 4 7, hoặc Nguồn vào 2 5 8 0). Sau đó DEBUG > ADB ENABLE > On.'
'help.yaos.3' = 'NGUY HIỂM: không động vào thứ gì khác trong menu kỹ thuật - Panel Type, LVDS, Shipping / Board Init và Aging mode có thể làm hỏng hình ảnh vĩnh viễn.'
'help.yaos.4' = 'Sau khi bật ADB, rút điện TV ~10 giây. TV mua theo thuê bao / trả góp sẽ chặn cài ứng dụng đến khi trả hết.'
'help.yaos.5' = 'Tìm IP của TV trong cài đặt mạng hoặc router, rồi kết nối bằng [1] hoặc [2]. Lưu ý: YaOS lưu ứng dụng đã tắt có độ trễ - dùng Khởi động lại của ATools (có chờ) thay vì rút điện.'
'help.salute.1' = 'StarOS 1.71+: sao chép ID thiết bị từ Cài đặt > Giới thiệu, đăng nhập developers.sber.ru/studio bằng cùng Sber ID, thêm thiết bị vào "Thiết bị của tôi", bật ADB ở đó và khởi động lại TV.'
'help.salute.2' = 'SberBox / StarOS trên Android 13: chạm 7 lần vào số bản dựng, rồi bật gỡ lỗi Wi-Fi. Cổng 5555 đóng sau mỗi lần khởi động lại - bật lại mỗi lần.'
'help.salute.3' = 'Không bao giờ được tắt màn hình chính của Salute TV (vòng lặp khôi phục vô tận). ATools chỉ thay nó bằng dịch vụ nút Home của launcher.'
'help.fire.1' = 'Cài đặt > Fire TV của tôi > Giới thiệu: nhấn OK 7 lần vào tên thiết bị cho đến khi báo bạn là nhà phát triển.'
'help.fire.2' = 'Cài đặt > Fire TV của tôi > Tùy chọn nhà phát triển: bật "Gỡ lỗi ADB".'
'help.fire.3' = 'Địa chỉ IP: Cài đặt > Fire TV của tôi > Giới thiệu > Mạng. Fire OS không cho tắt màn hình chính của Amazon; ATools dùng dịch vụ nút Home của launcher.'
'privp.xiaomi' = 'Xiaomi / Redmi / POCO: Cài đặt > Mật khẩu & bảo mật > Ủy quyền & thu hồi: thu hồi "msa". Cài đặt > Mật khẩu & bảo mật > Quyền riêng tư > Dịch vụ quảng cáo: tắt quảng cáo cá nhân hóa. Trong Quản lý tệp, Bảo mật, Nhạc, Video, Chủ đề, Tải xuống và Dọn dẹp, mở cài đặt và tắt "Nhận đề xuất".'
'privp.samsung' = 'Samsung: Cài đặt > Quyền riêng tư > Dịch vụ tùy chỉnh: tắt. Cài đặt > Quyền riêng tư > Cài đặt quyền riêng tư khác > Quảng cáo: xóa ID quảng cáo. Nhấn giữ màn hình chính > vuốt sang phải: tắt Samsung Free. Tắt thông báo tiếp thị trong Galaxy Store và các ứng dụng Samsung.'
'privp.oppo' = 'OPPO / Realme / OnePlus: tắt "Nhận đề xuất" / "Đề xuất nội dung" trong cài đặt Quản lý tệp, Nhạc, Video, Cửa hàng chủ đề, App Market và trình duyệt; Cài đặt > Quyền riêng tư > Quảng cáo: tắt.'
'privp.vivo' = 'Vivo: tắt đề xuất trong i Manager, V-Appstore và cài đặt trình duyệt; Cài đặt > Bảo mật & quyền riêng tư > Quảng cáo: tắt.'
'privp.transsion' = 'Tecno / Infinix / itel: tắt thông báo và đề xuất trong Phone Master, Palm Store và Phoenix. Dữ liệu đo lường hệ thống của Transsion gửi tới *.shalltry.com và *.transsion-os.com - chặn các tên miền này bằng RethinkDNS (danh sách chặn tùy chỉnh).'
'privp.general' = 'Mọi điện thoại: Cài đặt > Google > Quảng cáo: xóa ID quảng cáo. Bật DNS riêng tư chặn quảng cáo (Tinh chỉnh > 1) - loại bỏ phần lớn quảng cáo trong ứng dụng hệ thống không gỡ được. Với ứng dụng cần giữ nhưng hiện quảng cáo, chặn internet của nó bằng tường lửa RethinkDNS (Cài ứng dụng hữu ích).'
'uad.loading' = 'Đang cập nhật danh sách dọn dẹp cộng đồng (Universal Android Debloater, ~3 MB)...'
'uad.failed' = 'Không tải được danh sách cộng đồng - tiếp tục với danh sách của ATools.'
'uad.count' = 'Danh sách cộng đồng: {0} gói đã biết.'
'scan.uadcat' = 'Danh sách cộng đồng'
'scan.uadsum' = 'Danh sách cộng đồng: thêm {0} ứng dụng đã cài được đánh dấu "nên gỡ", {1} là "nâng cao".'
'scan.uadreview' = 'Xem ngay {0} ứng dụng "nên gỡ" từ danh sách cộng đồng?'
'scan.uadadv' = 'Xem luôn {0} ứng dụng "nâng cao" (thường an toàn, nhưng có thể bỏ tính năng bạn dùng)?'
'lbl.repl' = 'Thay thế (trong Cài ứng dụng hữu ích):'
'list.factory' = 'Menu dịch vụ / nhà máy - không bao giờ mở (có thể đổi cài đặt gốc hoặc làm hỏng nguồn vào).'
'home.notallowed' = 'Trên hệ thống này không được tắt màn hình chính gốc (nguy cơ vòng lặp khôi phục / khởi động). Launcher mới nhận nút Home qua dịch vụ trợ năng của nó.'
'home.wifiowner' = 'Các mạng Wi-Fi đã lưu thuộc về {0} - tắt nó sẽ xóa chúng. Đã hủy.'
'reboot.sync' = 'Chờ 15 giây để Android lưu thay đổi trước khi khởi động lại...'
'dns.tvnote' = 'Trên một số TV (nhất là YaOS / Salute TV và một số ứng dụng xem phim) DNS riêng tư làm hỏng dịch vụ - nếu có gì ngừng hoạt động, chọn Tắt.'
'cat.adblock' = 'Chặn quảng cáo'
'cat.replace' = 'Thay thế không quảng cáo cho ứng dụng hệ thống'
'restore.thisdev' = 'thiết bị này'
'restore.showall' = 'Hiện bản sao lưu của mọi thiết bị'
'restore.nonefordev' = 'Chưa có bản sao lưu cho thiết bị này - hiển thị bản sao lưu của mọi thiết bị (chỉ bật lại ứng dụng có trên thiết bị này).'
'main.mic' = 'Micrô: ứng dụng nào có thể nghe, bật / tắt'
'mic.title' = 'Micrô'
'mic.explain' = 'Mỗi ứng dụng dưới đây đã xin Android quyền dùng micrô. ON = có thể ghi âm khi chạy; OFF cho biết lý do không thể. Thay đổi được ghi lại và có thể hoàn tác (menu chính 9).'
'mic.tvnote' = 'Trên hầu hết TV, micrô nằm trong điều khiển: nút giọng nói gửi âm thanh tới ứng dụng trợ lý giọng nói (được đánh dấu bên dưới). Chặn ứng dụng đó sẽ tắt tìm kiếm bằng giọng nói.'
'mic.reading' = 'Đang kiểm tra quyền truy cập micrô...'
'mic.sys.on' = 'Công tắc micrô hệ thống: ON'
'mic.sys.off' = 'Công tắc micrô hệ thống: OFF - không ứng dụng nào ghi âm được'
'mic.sys.turnoff' = 'Tắt công tắc micrô hệ thống (chặn mọi ứng dụng cùng lúc)'
'mic.sys.turnon' = 'Bật công tắc micrô hệ thống'
'mic.summary' = '{0} ứng dụng dùng được micrô, {1} không.'
'mic.on' = 'ON'
'mic.off.disabled' = 'OFF (ứng dụng đã tắt)'
'mic.off.revoked' = 'OFF (đã thu hồi quyền)'
'mic.off.blocked' = 'OFF (bị chặn)'
'mic.main' = 'trợ lý giọng nói'
'mic.lastused' = 'dùng lần cuối {0} trước'
'mic.inuse' = 'ĐANG DÙNG MICRÔ'
'mic.none' = 'Không có ứng dụng đã cài nào xin micrô.'
'mic.prompt' = 'Số ứng dụng để xem chi tiết, hoặc một chữ cái'
'mic.allon' = 'Cho phép lại micrô cho mọi ứng dụng bị chặn (bật lại trợ lý giọng nói đã tắt)'
'mic.alloff' = 'Chặn micrô cho mọi ứng dụng trừ ứng dụng thiết yếu (cuộc gọi, Bluetooth)'
'mic.allow' = 'Cho phép micrô'
'mic.block' = 'Chặn micrô (ứng dụng vẫn chạy, chỉ không ghi âm được)'
'mic.allowed' = 'Đã cho phép micrô: {0}'
'mic.blocked' = 'Đã chặn micrô: {0}'
'mic.failed' = 'Thiết bị không chấp nhận thay đổi cho {0}.'
'mic.essential' = 'Cần cho cuộc gọi / tai nghe Bluetooth - giữ nguyên.'
'mic.perm' = 'Quyền: {0}'
'mic.op' = 'Công tắc chặn (app-ops): {0}'
'mic.granted' = 'đã cấp'
'mic.notgranted' = 'chưa cấp'
'mic.sys.failed' = 'Thiết bị không chấp nhận thay đổi (mẫu này có thể không có công tắc micrô hệ thống).'
'mic.done' = 'Xong: đã đổi {0} ứng dụng.'
'inst.tvbro.tip' = 'TV Bro: chặn quảng cáo được bật sẵn (Cài đặt > Chặn quảng cáo: danh sách bộ lọc, bật / tắt). Tự cập nhật từ trang GitHub của nó - không cần Play Store.'
'main.wake' = 'Tại sao TV tự bật? (kiểm tra lý do bật)'
'main.remote' = 'Điều khiển và gõ chữ từ bàn phím máy tính'
'main.net' = 'Dùng Internet: ứng dụng nào gửi và nhận dữ liệu'
'main.bg' = 'Hoạt động nền: không cho ứng dụng chạy khi không dùng'
'main.perms' = 'Quyền: camera, vị trí, danh bạ, tệp, hiển thị trên ứng dụng khác...'
'wake.title' = 'Kiểm tra lý do bật: tại sao TV bật lên?'
'wake.reading' = 'Đang đọc nhật ký nguồn, HDMI-CEC và sự kiện của TV...'
'wake.uptime' = 'Đã chạy {0} kể từ lần khởi động gần nhất. Lý do khởi động: {1}'
'wake.recentboot' = 'TV đã khởi động lại {0} trước - việc khởi động lại (ví dụ cập nhật ban đêm) trông giống như tự bật.'
'wake.power' = 'Dịch vụ nguồn của Android:'
'wake.reason.hdmi' = 'Lần bật gần nhất đến từ HDMI-CEC: một thiết bị đã kết nối yêu cầu TV bật lên.'
'wake.reason.button' = 'Lần bật gần nhất đến từ một nút (điều khiển hoặc TV).'
'wake.reason.app' = 'Lần bật gần nhất do một ứng dụng hoặc dịch vụ hệ thống yêu cầu (truyền, Google Home, hẹn giờ...).'
'wake.cec' = 'Lệnh HDMI-CEC "bật" nhận từ thiết bị đã kết nối:'
'wake.cec.none' = 'Không có lệnh HDMI-CEC "bật" trong nhật ký gần đây của TV.'
'wake.cec.from' = '{0} lệnh bật từ: {1}'
'wake.dev.play' = 'một đầu phát (máy tính, máy chơi game, TV box)'
'wake.dev.rec' = 'một đầu ghi'
'wake.dev.tuner' = 'một đầu thu / bộ dò kênh'
'wake.dev.audio' = 'một loa thanh / bộ thu AV'
'wake.dev.other' = 'một thiết bị HDMI khác'
'wake.screen' = 'Các sự kiện bật / tắt màn hình gần đây:'
'wake.screen.none' = 'Nhật ký sự kiện không có bản ghi bật / tắt màn hình (chỉ giữ vài giờ gần nhất).'
'wake.alarms' = 'Ứng dụng đánh thức bộ xử lý của TV nhiều nhất (kể từ khi khởi động):'
'wake.tips' = 'Các nguyên nhân thường gặp khác: truyền hoặc "Xem trên TV" từ điện thoại trong nhà (Chromecast tích hợp có thể đánh thức TV), quy trình Google Home, hẹn giờ bật của TV, chờ mạng ("bật qua Wi-Fi / LAN" trong cài đặt nguồn) và bản cập nhật cài ban đêm.'
'wake.opt.cec' = 'Cài đặt HDMI-CEC (không cho thiết bị bật TV)'
'wake.opt.bg' = 'Hạn chế hoạt động nền của ứng dụng'
'remote.title' = 'Điều khiển'
'remote.help' = 'Mũi tên = di chuyển, Enter = OK, Esc / Backspace = Quay lại, Home hoặc H = Màn hình chính, + / - = âm lượng, M = tắt tiếng, Space hoặc P = phát / tạm dừng, I = thông tin, S = cài đặt, T = gõ chữ, Delete = xóa một ký tự, Q = thoát.'
'remote.typeprompt' = 'Văn bản gõ trên TV (Enter = gửi, để trống = hủy)'
'remote.ascii' = 'Ô nhập chữ của TV chỉ nhận chữ Latinh không dấu, số và ký hiệu - các ký tự khác đã bị bỏ qua.'
'remote.sent' = 'Đã gõ {0} ký tự.'
'net.title' = 'Dùng Internet theo ứng dụng'
'net.reading' = 'Đang đọc thống kê mạng...'
'net.none' = 'Thiết bị này không cung cấp thống kê mạng theo ứng dụng.'
'net.since' = 'Dữ liệu từ {0}. Tải xuống (v) / tải lên (^) theo ứng dụng, mọi mạng:'
'net.explain' = 'Ứng dụng xem phim tải xuống nhiều là bình thường. Ứng dụng bạn không bao giờ dùng, hoặc ứng dụng được đánh dấu (vàng), mà tải lên dữ liệu thường là đo lường từ xa hoặc quảng cáo.'
'net.total' = 'Tổng: tải xuống {0}, tải lên {1}.'
'net.prompt' = 'Số ứng dụng để thao tác, hoặc một chữ cái'
'net.uid' = 'người dùng hệ thống {0}'
'bg.title' = 'Hoạt động nền'
'bg.explain' = 'Ứng dụng bị hạn chế không thể chạy dịch vụ hay tác vụ nền hoặc tự khởi động; khi bạn mở vẫn hoạt động bình thường. Hữu ích cho ứng dụng gốc không tắt được. Có ghi lại - hoàn tác bằng menu chính 9.'
'bg.reading' = 'Đang đọc cài đặt nền...'
'bg.restricted' = 'BỊ HẠN CHẾ'
'bg.normal' = 'bình thường'
'bg.none' = 'Không có ứng dụng được đề xuất - dùng S để tìm bất kỳ ứng dụng nào.'
'bg.restrictall' = 'Hạn chế mọi ứng dụng được đề xuất'
'bg.unrestrictall' = 'Gỡ mọi hạn chế nền'
'bg.search' = 'Tìm bất kỳ ứng dụng đã cài'
'bg.searchprompt' = 'Một phần tên gói'
'bg.nomatch' = 'Không có ứng dụng đã cài nào khớp.'
'bg.done.on' = 'Đã hạn chế nền: {0}'
'bg.done.off' = 'Đã cho phép nền: {0}'
'bg.failed' = 'Thiết bị không chấp nhận thay đổi cho {0}.'
'bg.skip' = '{0}: bỏ qua (màn hình chính, bàn phím, trợ lý giọng nói, do ATools cài hoặc thiết yếu).'
'bg.count' = 'Đã đổi {0} ứng dụng.'
'perm.title' = 'Quyền'
'perm.explain' = 'Ứng dụng nào dùng được tính năng nhạy cảm. Chọn một nhóm để xem các ứng dụng. Chặn sẽ thu hồi quyền và chặn luôn trong app-ops, để ứng dụng không thể dễ dàng lấy lại. Có ghi lại - hoàn tác bằng menu chính 9.'
'perm.reading' = 'Đang đọc quyền...'
'perm.g.camera' = 'Camera'
'perm.g.location' = 'Vị trí'
'perm.g.contacts' = 'Danh bạ'
'perm.g.files' = 'Ảnh, video và tệp'
'perm.g.overlay' = 'Hiển thị trên ứng dụng khác'
'perm.g.install' = 'Cài ứng dụng khác'
'perm.g.sms' = 'Tin nhắn SMS'
'perm.g.calls' = 'Nhật ký cuộc gọi'
'perm.g.phone' = 'Danh tính điện thoại (IMEI, số)'
'perm.g.mic' = 'Micrô (mở màn hình Micrô)'
'perm.count' = '{0} có quyền, {1} không'
'perm.access' = 'CÓ QUYỀN'
'perm.blocked' = 'không có quyền'
'perm.none' = 'Không có ứng dụng đã cài nào xin quyền này.'
'perm.allow' = 'Cho phép'
'perm.block' = 'Chặn'
'perm.allowed' = 'Đã cho phép: {0}'
'perm.blockdone' = 'Đã chặn: {0}'
'perm.blockall' = 'Chặn cho mọi ứng dụng trong danh sách trừ ứng dụng thiết yếu'
'mic.rec' = 'Nhận dạng giọng nói: ứng dụng nào chuyển giọng nói thành chữ'
'mic.rec.title' = 'Nhận dạng giọng nói'
'mic.rec.explain' = 'Các ứng dụng như SmartTube gửi giọng nói của bạn tới ứng dụng này để chuyển thành chữ. Trình nhận dạng của Google có thể cần Google TV Home; trình nhận dạng ngoại tuyến như FUTO Voice Input chạy không cần nó. Có ghi lại - hoàn tác bằng menu chính 9.'
'mic.rec.current' = 'Trình nhận dạng giọng nói hiện tại: {0}'
'mic.rec.none' = 'Không tìm thấy trình nhận dạng giọng nói nào trên thiết bị này.'
'mic.rec.done' = 'Đã đặt trình nhận dạng giọng nói: {0}.'
'inst.futo.tip' = 'FUTO Voice Input: mở một lần trên thiết bị để hoàn tất thiết lập và tải mô hình giọng nói. Sau đó chọn nó trong Micrô > V (nhận dạng giọng nói). Nếu Android hỏi dùng ứng dụng nào để nhập bằng giọng nói, hãy chọn FUTO Voice Input. Nếu nó không nghe thấy gì, TV không chuyển micrô của điều khiển cho nó - đổi lại Google ở cùng chỗ đó.'
'main.open' = 'Mở một ứng dụng trên TV'
'open.title' = 'Mở ứng dụng'
'open.prompt' = 'Số ứng dụng để mở, hoặc chữ để lọc danh sách (Enter = quay lại)'
'open.filter' = 'Bộ lọc: "{0}" ({1} ứng dụng)'
'open.none' = 'Không có ứng dụng nào khớp.'
'con.exit' = 'Để về menu chính: gõ exit, hoặc nhấn Esc khi dòng trống, hoặc Ctrl+C. Mũi tên lên / xuống = các lệnh trước.'
}


Set-StrictMode -Off
$ErrorActionPreference = 'Continue'
try {
    $Script:Utf8 = New-Object System.Text.UTF8Encoding $false
    [Console]::OutputEncoding = $Script:Utf8
    $OutputEncoding = $Script:Utf8
} catch { }
try { $Host.UI.RawUI.WindowTitle = 'ATools' } catch { }

$Script:ScriptPath = $MyInvocation.MyCommand.Path
$Script:Root = Split-Path -Parent $Script:ScriptPath
if (-not $Script:Root) { $Script:Root = (Get-Location).Path }
$Script:IconFile = Join-Path $Script:Root 'ATools.ico'
$Script:ToolsDir    = Join-Path $Script:Root 'platform-tools'
$Script:BackupRoot  = Join-Path $Script:Root 'backups'
$Script:ReportRoot  = Join-Path $Script:Root 'reports'
$Script:DownloadDir = Join-Path $Script:Root 'downloads'
$Script:LogFile     = Join-Path $Script:Root 'changes-log.csv'
$Script:ConfigFile  = Join-Path $Script:Root 'atools-settings.json'
$Script:HistoryFile = Join-Path $Script:Root 'console-history.txt'
$Script:Adb = $null
$Script:Serial = $null
$Script:DeviceId = $null
$Script:Model = ''
$Script:Brand = ''
$Script:Sdk = 0
$Script:Lang = 'en'
$Script:DevType = 'tv'
$Script:ChangedThisSession = $false
$Script:CurrentBackup = $null
$Script:GoogleHome = 'com.google.android.apps.tv.launcherx'

# ---------------------------------------------------------------------------
#  Text / translation
# ---------------------------------------------------------------------------
function T([string]$k, [object[]]$a = $null) {
    $s = $null
    if ($Script:Strings.ContainsKey($Script:Lang)) { $s = $Script:Strings[$Script:Lang][$k] }
    if (-not $s) { $s = $Script:Strings['en'][$k] }
    if (-not $s) { return $k }
    $s = Convert-DevWords $s
    if ($a -ne $null -and $a.Count -gt 0) { try { return ($s -f $a) } catch { return $s } }
    return $s
}

# In phone mode the texts talk about "the phone" instead of "the TV"
function Convert-DevWords([string]$s) {
    if ($Script:DevType -ne 'phone' -or -not $s) { return $s }
    $lb = 'Android |Google |Smart |Smart|Fire |Salute |Yandex '
    $la = ' Bro| Launcher| Station| Plus|-box| box| OS| Stick| Cube| Edition| kutu| 박스| бокс'
    switch ($Script:Lang) {
        'en' {
            $s = $s -creplace '(?<!Android |Google |Smart|Fire |Salute |Yandex )\bTVs\b', 'phones'
            $s = $s -creplace '(?<!Android |Google |Smart|Fire |Salute |Yandex )\bTV\b(?! Bro| Launcher| Station| Plus|-box| box)', 'phone'
        }
        'es' {
            $s = $s -creplace '\bde la TV\b', 'del teléfono' -creplace '\ba la TV\b', 'al teléfono' -creplace '\ben la TV\b', 'en el teléfono'
            $s = $s -creplace '\bLa TV\b', 'El teléfono' -creplace '\bla TV\b', 'el teléfono' -creplace '\blas TV\b', 'los teléfonos'
            $s = $s -creplace '(?<!Android |Google |Smart|Fire |Salute |Yandex )\bTV\b(?! Bro| Launcher| Station| Plus|-box| box)', 'teléfono'
        }
        'ru' { $s = $s -creplace 'телевизор', 'телефон' -creplace 'Телевизор', 'Телефон' }
        'zh' { $s = $s -replace '电视(?!盒子)', '手机' }
        'fr' { $s = $s -creplace 'téléviseurs', 'téléphones' -creplace 'téléviseur', 'téléphone' -creplace 'Téléviseur', 'Téléphone' }
        'de' {
            $s = $s -creplace '\bDer Fernseher\b', 'Das Smartphone' -creplace '\bde[rn] Fernseher\b', 'das Smartphone'
            $s = $s -creplace 'Fernsehers\b', 'Smartphones' -creplace 'Fernseher', 'Smartphone'
        }
        'pt' { $s = $s -creplace 'televisores', 'telefones' -creplace 'televisor', 'telefone' -creplace 'Televisor', 'Telefone' }
        'it' { $s = $s -creplace 'televisori', 'telefoni' -creplace 'televisore', 'telefono' -creplace 'Televisore', 'Telefono' }
        'pl' {
            $s = $s -creplace 'telewizorach', 'telefonach' -creplace 'telewizorze', 'telefonie' -creplace 'telewizorem', 'telefonem'
            $s = $s -creplace 'telewizorów', 'telefonów' -creplace 'telewizory', 'telefony' -creplace 'telewizora', 'telefonu'
            $s = $s -creplace 'telewizor', 'telefon' -creplace 'Telewizor', 'Telefon'
        }
        'uk' {
            $s = $s -creplace 'телевізорів', 'телефонів' -creplace 'телевізором', 'телефоном' -creplace 'телевізорі', 'телефоні'
            $s = $s -creplace 'телевізори', 'телефони' -creplace 'телевізора', 'телефону' -creplace 'телевізору', 'телефону'
            $s = $s -creplace 'телевізор', 'телефон' -creplace 'Телевізор', 'Телефон'
        }
        'tr' {
            $s = $s -creplace "(?<!$lb)\bTV'den\b", 'telefondan' -creplace "(?<!$lb)\bTV'de\b", 'telefonda'
            $s = $s -creplace "(?<!$lb)\bTV'ye\b", 'telefona' -creplace "(?<!$lb)\bTV'yi\b", 'telefonu'
            $s = $s -creplace "(?<!$lb)\bTV'nin\b", 'telefonun' -creplace "(?<!$lb)\bTV'ler", 'telefonlar'
            $s = $s -creplace "(?<!$lb)\bTV\b(?!$la)", 'telefon'
        }
        'id' { $s = $s -creplace "(?<!$lb)\bTV\b(?!$la)", 'ponsel' }
        'vi' { $s = $s -creplace "(?<!$lb)\bTV\b(?!$la)", 'điện thoại' }
        'ko' {
            $s = $s -creplace "(?<!$lb)TV를", '휴대폰을' -creplace "(?<!$lb)TV가", '휴대폰이' -creplace "(?<!$lb)TV는", '휴대폰은'
            $s = $s -creplace "(?<!$lb)TV와", '휴대폰과' -creplace "(?<!$lb)TV로", '휴대폰으로'
            $s = $s -creplace "(?<!$lb)(?<![A-Za-z])TV(?![A-Za-z])(?!$la)", '휴대폰'
        }
        'ja' { $s = $s -creplace 'テレビ', 'スマホ' }
        'hi' { $s = $s -creplace 'टीवी', 'फ़ोन' }
        'bn' { $s = $s -creplace 'টিভি', 'ফোন' }
        'th' { $s = $s -creplace 'ทีวี', 'โทรศัพท์' }
    }
    return $s
}

function Set-DevType([string]$t) {
    $Script:DevType = $t
    $cfg = Load-Config
    $cfg.DevType = $t
    Save-Config $cfg
}

# Russian keyboard layout -> Latin, so menu letters work without switching layout
$Script:RuLayout = @{}
$ruL = 'йцукенгшщзфывапролдячсмить'
$enL = 'qwertyuiopasdfghjklzxcvbnm'
for ($i = 0; $i -lt $ruL.Length; $i++) { $Script:RuLayout[[string]$ruL[$i]] = [string]$enL[$i] }
$Script:RuLayout['і'] = 's'   # Ukrainian layout

# ---------------------------------------------------------------------------
#  Console helpers
# ---------------------------------------------------------------------------
function Say([string]$t, [string]$c = 'Gray') { Write-Host $t -ForegroundColor $c }
function Head([string]$t) {
    Write-Host ''
    Write-Host ('=' * 74) -ForegroundColor Cyan
    Write-Host ('  ' + $t) -ForegroundColor Cyan
    Write-Host ('=' * 74) -ForegroundColor Cyan
}
function Ok([string]$t)   { Say ('  [OK] ' + $t) 'Green' }
function Warn([string]$t) { Say ('  [!]  ' + $t) 'Yellow' }
function Err([string]$t)  { Say ('  [X]  ' + $t) 'Red' }
function Info([string]$t) { Say ('  ' + $t) 'Gray' }

function Write-Wrapped([string]$text, [string]$color = 'Gray', [int]$indent = 6) {
    $w = 100
    try { $w = [Math]::Max(60, $Host.UI.RawUI.WindowSize.Width - 2) } catch { }
    $pad = ' ' * $indent
    $line = ''
    foreach ($word in ($text -split ' ')) {
        if ($word -eq '') { continue }
        if (($pad.Length + $line.Length + $word.Length + 1) -gt $w -and $line -ne '') {
            Write-Host ($pad + $line) -ForegroundColor $color
            $line = $word
        } elseif ($line -eq '') { $line = $word } else { $line = $line + ' ' + $word }
    }
    if ($line -ne '') { Write-Host ($pad + $line) -ForegroundColor $color }
}

function Normalize-Key([string]$a) {
    if ($a -eq $null) { return '' }
    $a = $a.Trim().ToLower()
    if ($a.Length -eq 1 -and $Script:RuLayout.ContainsKey($a)) { $a = $Script:RuLayout[$a] }
    return $a.ToUpper()
}

# Yes / no words: always English y/n plus the words of the current language
# (per language, because e.g. Polish 't' = yes while Indonesian 't' = no)
$Script:YesWords = @{
    'en' = @(); 'es' = @('s', 'si', 'sí'); 'zh' = @('是', '好', '对'); 'ru' = @('д', 'да')
    'fr' = @('o', 'oui'); 'de' = @('j', 'ja'); 'pt' = @('s', 'sim'); 'it' = @('s', 'si', 'sì')
    'pl' = @('t', 'tak'); 'uk' = @('т', 'так', 'д', 'да'); 'tr' = @('e', 'evet'); 'id' = @('ya')
    'vi' = @('c', 'có', 'co'); 'ja' = @('はい', 'は'); 'ko' = @('예', '네', '응')
    'hi' = @('हाँ', 'हां', 'ha', 'haan'); 'bn' = @('হ্যাঁ', 'হ্যা', 'ha'); 'th' = @('ใช่', 'ช')
}
$Script:NoWords = @{
    'en' = @(); 'es' = @(); 'zh' = @('否', '不'); 'ru' = @('н', 'нет')
    'fr' = @('non'); 'de' = @('nein'); 'pt' = @('não', 'nao'); 'it' = @()
    'pl' = @('nie'); 'uk' = @('н', 'ні', 'нет'); 'tr' = @('h', 'hayır', 'hayir'); 'id' = @('t', 'tidak')
    'vi' = @('k', 'không', 'khong'); 'ja' = @('いいえ', 'い'); 'ko' = @('아니오', '아니요', '아니')
    'hi' = @('नहीं', 'नही', 'nahi'); 'bn' = @('না', 'na'); 'th' = @('ไม่', 'ม')
}
function Get-YesWords {
    $w = @('y', 'yes', '1')
    if ($Script:YesWords.ContainsKey($Script:Lang)) { $w += $Script:YesWords[$Script:Lang] }
    return ,$w
}
function Get-NoWords {
    $w = @('n', 'no', '0')
    if ($Script:NoWords.ContainsKey($Script:Lang)) { $w += $Script:NoWords[$Script:Lang] }
    return ,$w
}

function Ask-YesNo([string]$q, [bool]$def = $true) {
    $hint = T 'yn.no'
    if ($def) { $hint = T 'yn.yes' }
    while ($true) {
        $a = Read-Host ('  ' + $q + ' ' + $hint)
        if ([string]::IsNullOrWhiteSpace($a)) { return $def }
        $a = $a.Trim().ToLower()
        if ((Get-YesWords) -contains $a) { return $true }
        if ((Get-NoWords) -contains $a) { return $false }
        Warn (T 'yn.invalid')
    }
}

function Ask-Key([string]$q, [string[]]$valid, [string]$def) {
    while ($true) {
        $a = Read-Host ('  ' + $q)
        if ([string]::IsNullOrWhiteSpace($a) -and $def) { return $def }
        $a = Normalize-Key $a
        if ($valid -contains $a) { return $a }
        Warn ((T 'key.invalid') + ' ' + ($valid -join ', '))
    }
}

function Pause-Here { [void](Read-Host ('  ' + (T 'pause'))) }
function Get-Stamp { return (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss') }
function Split-Lines([string]$text) { if (-not $text) { return @() }; return @($text -split "`r?`n") }
function ConvertTo-Num($v) {
    $d = 0.0
    if ($v -ne $null -and [double]::TryParse(([string]$v).Trim(), [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$d)) { return $d }
    return 0
}
function Ensure-Dir([string]$p) { if (-not (Test-Path $p)) { New-Item -ItemType Directory -Path $p -Force | Out-Null }; return $p }
function Is-PackageName([string]$p) { return ($p -match '^[a-zA-Z][\w]*(\.[\w]+)+$') }

# ---------------------------------------------------------------------------
#  Settings file
# ---------------------------------------------------------------------------
function Load-Config {
    $h = @{ LastTarget = ''; LastTargetType = ''; Lang = ''; DevType = ''; Aliases = @{} }
    if (Test-Path $Script:ConfigFile) {
        try {
            $j = Get-Content -Path $Script:ConfigFile -Raw -Encoding UTF8 | ConvertFrom-Json
            if ($j.LastTarget) { $h.LastTarget = [string]$j.LastTarget }
            if ($j.Lang) { $h.Lang = [string]$j.Lang }
            if ($j.DevType) { $h.DevType = [string]$j.DevType }
            if ($j.LastTargetType) { $h.LastTargetType = [string]$j.LastTargetType }
            if ($j.Aliases) { foreach ($p in $j.Aliases.PSObject.Properties) { $h.Aliases[$p.Name] = [string]$p.Value } }
        } catch { }
    }
    return $h
}
function Save-Config($h) {
    try { ($h | ConvertTo-Json -Depth 4) | Set-Content -Path $Script:ConfigFile -Encoding UTF8 } catch { }
}

# ---------------------------------------------------------------------------
#  Running adb.exe (UTF-8 safe, correct quoting, time-out protected)
# ---------------------------------------------------------------------------
function ConvertTo-ArgString([string[]]$a) {
    $parts = foreach ($x in $a) {
        $s = [string]$x
        if ($s -eq '') { '""' }
        elseif ($s -notmatch '[\s"]') { $s }
        else { '"' + (($s -replace '(\\*)"', '$1$1\"') -replace '(\\+)$', '$1$1') + '"' }
    }
    return ($parts -join ' ')
}

function Start-AdbProcess([string]$argLine, [bool]$redirect) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $Script:Adb
    $psi.Arguments = $argLine
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    if ($redirect) {
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true
        $psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8
        $psi.StandardErrorEncoding = [System.Text.Encoding]::UTF8
    }
    return [System.Diagnostics.Process]::Start($psi)
}

function Invoke-AdbLine([string]$argLine, [int]$TimeoutSec = 120) {
    try {
        $p = Start-AdbProcess $argLine $true
    } catch {
        return [pscustomobject]@{ Out = ('error: ' + $_.Exception.Message); Code = -1 }
    }
    $o = $p.StandardOutput.ReadToEndAsync()
    $e = $p.StandardError.ReadToEndAsync()
    if (-not $p.WaitForExit($TimeoutSec * 1000)) {
        try { $p.Kill() } catch { }
    }
    $out = ''
    if ($o.Wait(5000)) { $out = $o.Result }
    if ($e.Wait(2000)) { if ($e.Result) { $out = $out + $e.Result } }
    $code = -1
    try { $code = $p.ExitCode } catch { }
    return [pscustomobject]@{ Out = ($out -replace "`r", ''); Code = $code }
}

function Invoke-AdbRaw([string[]]$AdbArgs, [int]$TimeoutSec = 120) {
    return (Invoke-AdbLine (ConvertTo-ArgString $AdbArgs) $TimeoutSec)
}

function Adb([string[]]$AdbArgs, [int]$TimeoutSec = 120) {
    if ($Script:Serial) { $AdbArgs = @('-s', $Script:Serial) + $AdbArgs }
    return (Invoke-AdbRaw $AdbArgs $TimeoutSec)
}

function Sh([string]$cmd, [int]$TimeoutSec = 120) { return (Adb @('shell', $cmd) $TimeoutSec).Out }

# The adb server must be started without redirected output, otherwise it keeps our pipes open
# When the window is closed (X), Ctrl+C is pressed or Windows shuts down, stop the adb.exe
# server that ATools started (only ATools' own copy; a system adb just gets "kill-server")
function Register-ExitCleanup {
    try {
        if (-not ('AToolsExit' -as [type])) {
            Add-Type -TypeDefinition @'
using System;
using System.Diagnostics;
using System.Runtime.InteropServices;
public static class AToolsExit {
    private delegate bool HandlerRoutine(int ctrlType);
    [DllImport("kernel32.dll")]
    private static extern bool SetConsoleCtrlHandler(HandlerRoutine handler, bool add);
    private static HandlerRoutine handler;
    private static string root;
    private static string systemAdb;
    public static void Install(string folder) {
        root = folder;
        if (handler == null) { handler = new HandlerRoutine(OnCtrl); SetConsoleCtrlHandler(handler, true); }
    }
    public static void SetSystemAdb(string path) { systemAdb = path; }
    private static bool OnCtrl(int ctrlType) { Cleanup(); return false; }
    public static int Cleanup() {
        int n = 0;
        try {
            foreach (Process p in Process.GetProcessesByName("adb")) {
                try {
                    string f = p.MainModule.FileName;
                    if (root != null && f.StartsWith(root, StringComparison.OrdinalIgnoreCase)) { p.Kill(); n++; }
                } catch { }
            }
        } catch { }
        if (!String.IsNullOrEmpty(systemAdb)) {
            try {
                ProcessStartInfo psi = new ProcessStartInfo(systemAdb, "kill-server");
                psi.UseShellExecute = false; psi.CreateNoWindow = true;
                Process k = Process.Start(psi); k.WaitForExit(3000); n++;
            } catch { }
        }
        return n;
    }
}
'@
        }
        [AToolsExit]::Install($Script:Root)
    } catch { }
}

function Start-AdbServer {
    try {
        $p = Start-AdbProcess 'start-server' $false
        [void]$p.WaitForExit(20000)
    } catch { }
}

function Initialize-Adb {
    if ($Script:Adb -and (Test-Path $Script:Adb)) { return $true }
    $local = Join-Path $Script:ToolsDir 'adb.exe'
    if (Test-Path $local) {
        $Script:Adb = $local
    } else {
        $cmd = Get-Command adb.exe -ErrorAction SilentlyContinue
        if ($cmd) {
            $Script:Adb = $cmd.Source
        } else {
            Head (T 'adb.title')
            Write-Wrapped (T 'adb.explain')
            Info 'https://dl.google.com/android/repository/platform-tools-latest-windows.zip'
            if (-not (Ask-YesNo (T 'adb.download') $true)) { Err (T 'adb.needed'); return $false }
            $zip = Join-Path $env:TEMP ('platform-tools-' + [guid]::NewGuid().ToString() + '.zip')
            try {
                [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
                $oldPP = $ProgressPreference
                $ProgressPreference = 'SilentlyContinue'
                Info (T 'downloading')
                Invoke-WebRequest -Uri 'https://dl.google.com/android/repository/platform-tools-latest-windows.zip' -OutFile $zip -UseBasicParsing
                $ProgressPreference = $oldPP
                Expand-Archive -Path $zip -DestinationPath $Script:Root -Force
                Remove-Item $zip -Force -ErrorAction SilentlyContinue
            } catch {
                Err ((T 'download.failed') + ' ' + $_.Exception.Message)
                return $false
            }
            if (-not (Test-Path $local)) { Err (T 'adb.notfound'); return $false }
            $Script:Adb = $local
            Ok (T 'adb.ready')
            try {
                $sig = Get-AuthenticodeSignature -FilePath $Script:Adb
                if ($sig.Status -eq 'Valid') { Ok (T 'adb.sigok' @(($sig.SignerCertificate.Subject -replace '^CN=("?)([^,"]+).*', '$2'))) }
                else { Warn (T 'adb.signo' @([string]$sig.Status)) }
            } catch { }
        }
    }
    Register-ExitCleanup
    if (-not $Script:Adb.StartsWith($Script:Root, [StringComparison]::OrdinalIgnoreCase)) {
        try { [AToolsExit]::SetSystemAdb($Script:Adb) } catch { }
    }
    Start-AdbServer
    return $true
}


# ---------------------------------------------------------------------------
#  Window / taskbar icon and the ATools shortcut
# ---------------------------------------------------------------------------
function Set-WindowIcon {
    if (-not (Test-Path $Script:IconFile)) { return }
    try {
        Add-Type -AssemblyName System.Drawing
        if (-not ('ATools.Win32' -as [type])) {
            Add-Type -Namespace ATools -Name Win32 -MemberDefinition @'
[DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
[DllImport("user32.dll", CharSet = CharSet.Auto)] public static extern IntPtr SendMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);
'@
        }
        $h = [ATools.Win32]::GetConsoleWindow()
        if ($h -eq [IntPtr]::Zero) { return }
        $big = New-Object System.Drawing.Icon($Script:IconFile, 48, 48)
        $small = New-Object System.Drawing.Icon($Script:IconFile, 16, 16)
        [void][ATools.Win32]::SendMessage($h, 0x80, [IntPtr]1, $big.Handle)
        [void][ATools.Win32]::SendMessage($h, 0x80, [IntPtr]0, $small.Handle)
        $Script:IconRefs = @($big, $small)
    } catch { }
}

# Creates ATools.lnk next to the script (with the icon), so it can be pinned to the taskbar / Start
function Ensure-Shortcut {
    if (-not (Test-Path $Script:IconFile) -or -not $Script:ScriptPath) { return }
    $lnk = Join-Path $Script:Root 'ATools.lnk'
    try {
        $ws = New-Object -ComObject WScript.Shell
        if (Test-Path $lnk) {
            $old = $ws.CreateShortcut($lnk)
            if ($old.Arguments -like ('*' + $Script:ScriptPath + '*')) { return }
        }
        $sc = $ws.CreateShortcut($lnk)
        $conhost = Join-Path $env:SystemRoot 'System32\conhost.exe'
        $ps = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
        $psArgs = '-NoProfile -ExecutionPolicy Bypass -File "' + $Script:ScriptPath + '"'
        if (Test-Path $conhost) { $sc.TargetPath = $conhost; $sc.Arguments = '"' + $ps + '" ' + $psArgs }
        else { $sc.TargetPath = $ps; $sc.Arguments = $psArgs }
        $sc.WorkingDirectory = $Script:Root
        $sc.IconLocation = $Script:IconFile + ',0'
        $sc.Description = 'ATools - Android TV / Google TV'
        $sc.Save()
    } catch { }
}


# ---------------------------------------------------------------------------
#  Finding and connecting to the TV
# ---------------------------------------------------------------------------
function Get-LanBases {
    $bases = New-Object System.Collections.Generic.List[string]
    $skip = '(?i)vpn|tap|tun|wintun|wireguard|hyper-v|vmware|virtualbox|vethernet|loopback|docker|wsl|zerotier|tailscale|hamachi|openvpn|happ|sing-?box|clash|v2ray|xray|nekoray|outline|radmin|npcap|bluetooth'
    $private = '^(192\.168\.|10\.|172\.(1[6-9]|2\d|3[01])\.)'
    try {
        $cfgs = @(Get-NetIPConfiguration -ErrorAction Stop | Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter -and $_.NetAdapter.Status -eq 'Up' })
        foreach ($c in $cfgs) {
            $desc = [string]$c.InterfaceAlias + ' ' + [string]$c.InterfaceDescription
            if ($desc -match $skip) { continue }
            foreach ($ip in @($c.IPv4Address)) {
                $a = [string]$ip.IPAddress
                if ($a -match $private) {
                    $b = (($a -split '\.')[0..2]) -join '.'
                    if (-not $bases.Contains($b)) { $bases.Add($b) }
                }
            }
        }
    } catch { }
    if ($bases.Count -eq 0) {
        try {
            foreach ($ip in @(Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop | Where-Object { $_.IPAddress -match $private -and $_.InterfaceAlias -notmatch $skip -and ($_.PrefixOrigin -eq 'Dhcp' -or $_.PrefixOrigin -eq 'Manual') })) {
                $b = (($ip.IPAddress -split '\.')[0..2]) -join '.'
                if (-not $bases.Contains($b)) { $bases.Add($b) }
            }
        } catch { }
    }
    return ,($bases.ToArray())
}

function New-AdbCnxnPacket {
    $payload = [System.Text.Encoding]::ASCII.GetBytes("host::`0")
    $cmd = 0x4e584e43
    $sum = 0
    foreach ($b in $payload) { $sum += $b }
    $ms = New-Object System.IO.MemoryStream
    $bw = New-Object System.IO.BinaryWriter $ms
    $bw.Write([int]$cmd)
    $bw.Write([int]0x01000001)
    $bw.Write([int]4096)
    $bw.Write([int]$payload.Length)
    $bw.Write([int]$sum)
    $bw.Write([int]($cmd -bxor -1))
    $bw.Write($payload)
    $bw.Flush()
    return ,($ms.ToArray())
}

function Get-HostNameQuick([string]$ip) {
    try {
        $ar = [System.Net.Dns]::BeginGetHostEntry($ip, $null, $null)
        if ($ar.AsyncWaitHandle.WaitOne(800)) {
            $h = [System.Net.Dns]::EndGetHostEntry($ar).HostName
            if ($h -and $h -ne $ip) { return $h }
        }
    } catch { }
    return ''
}

# Only reports addresses that really answer the ADB protocol (VPN/proxy software that
# accepts every connection no longer produces hundreds of fake results)
function Find-AdbHosts {
    $found = New-Object System.Collections.Generic.List[string]
    $bases = Get-LanBases
    if ($bases.Count -eq 0) {
        Warn (T 'find.nolan')
    } else {
        Info (T 'find.scanning' @((($bases | ForEach-Object { $_ + '.1-254' }) -join ', ')))
        $pkt = New-AdbCnxnPacket
        foreach ($b in $bases) {
            $probes = New-Object System.Collections.ArrayList
            foreach ($i in 1..254) {
                try {
                    $c = New-Object System.Net.Sockets.TcpClient
                    $ar = $c.BeginConnect(($b + '.' + $i), 5555, $null, $null)
                    [void]$probes.Add(@(($b + '.' + $i), $c, $ar))
                } catch { }
            }
            Start-Sleep -Milliseconds 1500
            $open = New-Object System.Collections.ArrayList
            foreach ($p in $probes) {
                $kept = $false
                try {
                    if ($p[2].IsCompleted -and $p[1].Connected) {
                        $s = $p[1].GetStream()
                        $s.Write($pkt, 0, $pkt.Length)
                        [void]$open.Add($p)
                        $kept = $true
                    }
                } catch { }
                if (-not $kept) { try { $p[1].Close() } catch { } }
            }
            if ($open.Count -gt 0) {
                Start-Sleep -Milliseconds 1500
                foreach ($p in $open) {
                    try {
                        if ($p[1].Available -ge 4) {
                            $buf = New-Object byte[] 4
                            [void]$p[1].GetStream().Read($buf, 0, 4)
                            $tag = [System.Text.Encoding]::ASCII.GetString($buf)
                            if (@('CNXN', 'AUTH', 'STLS') -contains $tag) { $found.Add($p[0] + ':5555') }
                        }
                    } catch { }
                    try { $p[1].Close() } catch { }
                }
            }
        }
    }
    $m = (Invoke-AdbRaw @('mdns', 'services') 10).Out
    foreach ($line in (Split-Lines $m)) {
        if ($line -match '_adb-tls-connect\._tcp\.?\s+(\d+\.\d+\.\d+\.\d+:\d+)') {
            if (-not $found.Contains($Matches[1])) { $found.Add($Matches[1]) }
        }
    }
    return ,($found.ToArray())
}

function Wait-Authorized([bool]$quiet = $false) {
    $shown = $false
    $tries = 40
    if ($quiet) { $tries = 2 }
    for ($i = 0; $i -lt $tries; $i++) {
        $st = (Invoke-AdbRaw @('-s', $Script:Serial, 'get-state') 10).Out.Trim()
        if ($st -eq 'device') { return $true }
        if ($quiet) { Start-Sleep -Seconds 1; continue }
        if (-not $shown) {
            Warn (T 'conn.lookattv')
            Info (T 'conn.allow')
            $shown = $true
        }
        if ($Script:Serial -match ':\d+$' -and ($st -match 'offline' -or $st -match 'not found')) {
            [void](Invoke-AdbRaw @('connect', $Script:Serial) 10)
        }
        Start-Sleep -Seconds 3
    }
    if (-not $quiet) { Err (T 'conn.notauth'); Info (T 'conn.notauth.hint') }
    return $false
}

function Try-Connect([string]$target, [bool]$quiet = $false) {
    $target = $target.Trim()
    if ($target -eq '') { return $false }
    if ($target -notmatch ':\d+$') { $target = $target + ':5555' }
    if (-not $quiet) { Info (T 'conn.connecting' @($target)) }
    $r = Invoke-AdbRaw @('connect', $target) 12
    if (-not $quiet -and $r.Out) { Info ('adb: ' + ($r.Out.Trim() -replace "`n", ' | ')) }
    if ($r.Out -match 'cannot|failed to connect|refused|unable to connect|No route|timed out|error') {
        if (-not $quiet) { Err (T 'conn.unreachable'); Info (T 'conn.unreachable.hint') }
        return $false
    }
    $Script:Serial = $target
    if (Wait-Authorized $quiet) {
        $cfg = Load-Config
        $cfg.LastTarget = $target
        Save-Config $cfg
        Get-DeviceInfo
        if (-not $quiet) { Ok (T 'conn.ok' @($Script:Model)) }
        After-Connect
        $cfg = Load-Config
        $cfg.LastTargetType = $Script:DevType
        Save-Config $cfg
        return $true
    }
    $Script:Serial = $null
    return $false
}

function Get-DeviceInfo {
    $props = Sh 'getprop ro.product.manufacturer; getprop ro.product.model; getprop ro.build.version.release; getprop ro.build.version.sdk; getprop ro.serialno; getprop ro.build.fingerprint' 15
    $l = @(Split-Lines $props)
    while ($l.Count -lt 6) { $l += '' }
    $Script:Brand = $l[0].Trim()
    $Script:Model = ($l[0].Trim() + ' ' + $l[1].Trim()).Trim()
    if (-not $Script:Model) { $Script:Model = 'Android TV' }
    $Script:AndroidVer = $l[2].Trim()
    $sdk = 0
    [void][int]::TryParse($l[3].Trim(), [ref]$sdk)
    $Script:Sdk = $sdk
    $Script:DeviceId = $l[4].Trim()
    if (-not $Script:DeviceId) { $Script:DeviceId = $l[5].Trim() + '|' + $Script:Model }
}

function Test-Connected {
    if (-not $Script:Serial -or -not $Script:Adb) { return $false }
    return ((Invoke-AdbRaw @('-s', $Script:Serial, 'get-state') 10).Out.Trim() -eq 'device')
}

# Called by every action that needs the TV
function Ensure-Connected {
    if (-not (Initialize-Adb)) { return $false }
    if (Test-Connected) { return $true }
    if ($Script:Serial) {
        Warn (T 'conn.lost')
        if ($Script:Serial -match ':\d+$') { [void](Invoke-AdbRaw @('connect', $Script:Serial) 12) }
        if (Wait-Authorized $false) { Get-DeviceInfo; return $true }
    }
    return (Connect-TV)
}

function Show-EnableHelp {
    Head ((T 'help.title') + ' - ' + (T ('dev.' + $Script:DevType + '.short')))
    $keys = switch ($Script:DevType) {
        'phone'  { @('help.phone.1', 'help.phone.2', 'help.phone.3', 'help.phone.4', 'help.phone.5') }
        'yaos'   { @('help.yaos.1', 'help.yaos.2', 'help.yaos.3', 'help.yaos.4', 'help.yaos.5') }
        'salute' { @('help.salute.1', 'help.salute.2', 'help.salute.3') }
        'fire'   { @('help.fire.1', 'help.fire.2', 'help.fire.3') }
        default  { @('help.1', 'help.2', 'help.3', 'help.4', 'help.5', 'help.6') }
    }
    foreach ($k in $keys) {
        $c = 'Gray'
        if ($k -eq 'help.yaos.3' -or $k -eq 'help.salute.3') { $c = 'Yellow' }
        Write-Wrapped (T $k) $c
    }
    Write-Wrapped (T 'help.7') 'Yellow'
}

# Works out what kind of device is connected
function Detect-DevType {
    $o = Sh 'getprop ro.product.manufacturer; pm list features 2>/dev/null | grep -c leanback; pm list packages com.yandex.tv.services; pm list packages ru.sberdevices.starlauncher' 30
    $lines = @(Split-Lines $o)
    $man = ''
    if ($lines.Count -gt 0) { $man = $lines[0].Trim() }
    if ($man -match '(?i)amazon') { return 'fire' }
    if ($o -match 'package:com\.yandex\.tv\.services') { return 'yaos' }
    if ($o -match 'package:ru\.sberdevices\.starlauncher') { return 'salute' }
    $n = 0
    if ($lines.Count -gt 1) { [void][int]::TryParse($lines[1].Trim(), [ref]$n) }
    if ($n -gt 0) { return 'tv' }
    return 'phone'
}

function After-Connect {
    $d = Detect-DevType
    if ($d -ne $Script:DevType) {
        Warn (T 'dev.detected' @((T ('dev.' + $d + '.short'))))
        if (Ask-YesNo (T 'dev.switch') $true) { Set-DevType $d }
    }
    [void](Get-PackageDetails)
}

function Connect-TV {
    if (-not (Initialize-Adb)) { return $false }
    while ($true) {
        Head (T 'conn.title')
        $cfg = Load-Config
        if ($cfg.LastTarget) { Say ('   [L] ' + (T 'conn.last' @($cfg.LastTarget))) 'White' }
        Say ('   [1] ' + (T 'conn.search')) 'White'
        Say ('   [2] ' + (T 'conn.typeip')) 'White'
        Say ('   [3] ' + (T 'conn.pair')) 'White'
        Say ('   [4] ' + (T 'conn.usb')) 'White'
        Say ('   [H] ' + (T 'conn.help')) 'White'
        Say ('   [B] ' + (T 'back')) 'White'
        $valid = @('1', '2', '3', '4', 'H', 'B')
        if ($cfg.LastTarget) { $valid += 'L' }
        $k = Ask-Key (T 'choice') $valid 'B'
        switch ($k) {
            'L' { if (Try-Connect $cfg.LastTarget) { return $true } }
            '1' {
                $hosts = Find-AdbHosts
                if ($hosts.Count -eq 0) {
                    Warn (T 'find.none')
                } else {
                    Info (T 'find.found')
                    for ($i = 0; $i -lt $hosts.Count; $i++) {
                        $hn = Get-HostNameQuick (($hosts[$i] -split ':')[0])
                        $extra = ''
                        if ($hn) { $extra = '  (' + $hn + ')' }
                        Say ('     {0}) {1}{2}' -f ($i + 1), $hosts[$i], $extra) 'White'
                    }
                    $pick = Read-Host ('  ' + (T 'find.pick'))
                    if ([string]::IsNullOrWhiteSpace($pick)) { $pick = '1' }
                    $n = 0
                    if ([int]::TryParse($pick, [ref]$n) -and $n -ge 1 -and $n -le $hosts.Count) {
                        if (Try-Connect $hosts[$n - 1]) { return $true }
                    } else { Warn (T 'invalid.number') }
                }
            }
            '2' {
                $ip = Read-Host ('  ' + (T 'conn.ipprompt'))
                if ($ip -and (Try-Connect $ip)) { return $true }
            }
            '3' {
                Write-Wrapped (T 'pair.explain')
                $hp = Read-Host ('  ' + (T 'pair.hostport'))
                $code = Read-Host ('  ' + (T 'pair.code'))
                if ($hp -and $code) {
                    $r = Invoke-AdbRaw @('pair', $hp.Trim(), $code.Trim()) 30
                    Info ('adb: ' + $r.Out.Trim())
                    if ($r.Out -match 'Successfully paired') {
                        Ok (T 'pair.ok')
                        Write-Wrapped (T 'pair.next')
                        $cp = Read-Host ('  ' + (T 'pair.connectport'))
                        if ($cp -and (Try-Connect $cp)) { return $true }
                    } else { Err (T 'pair.fail') }
                }
            }
            '4' {
                $d = (Invoke-AdbRaw @('devices') 10).Out
                $usb = @(Split-Lines $d | Where-Object { $_ -match '^(\S+)\s+(device|unauthorized)' -and $_ -notmatch ':\d+\s' } | ForEach-Object { ($_ -split '\s+')[0] })
                if ($usb.Count -eq 0) { Warn (T 'usb.none') }
                else {
                    $Script:Serial = $usb[0]
                    if (Wait-Authorized) { Get-DeviceInfo; Ok (T 'conn.ok' @($Script:Model)); After-Connect; return $true }
                    $Script:Serial = $null
                }
            }
            'H' { Show-EnableHelp }
            'B' { return $false }
        }
    }
}


# ---------------------------------------------------------------------------
#  Device types
#    tv     = Android TV / Google TV        yaos  = YaOS (Yandex TV)
#    salute = Salute TV (Sber, StarOS)      fire  = Amazon Fire TV (Fire OS)
#    phone  = Android smartphone / tablet
#  Tags on list entries: one type, several ('tv,yaos'), 'tvs' (every TV type) or 'all'
# ---------------------------------------------------------------------------
$Script:DevTypes = @('tv', 'yaos', 'salute', 'fire', 'phone')
function Match-Dev([string]$tags) {
    if (-not $tags -or $tags -eq 'all') { return $true }
    foreach ($t in ($tags -split ',')) {
        $t = $t.Trim()
        if ($t -eq $Script:DevType) { return $true }
        if ($t -eq 'tvs' -and $Script:DevType -ne 'phone') { return $true }
    }
    return $false
}
function Is-TvType { return ($Script:DevType -ne 'phone') }

# ---------------------------------------------------------------------------
#  Adware / bloatware / risky apps.  Risk = what you lose if it is switched off.
#  Repl = a replacement from "Install useful apps".
# ---------------------------------------------------------------------------
function New-App($pkg, $name, $cat, $risk, $info, $lose, $dev = 'all', $repl = '') {
    return [pscustomobject]@{ Pkg = $pkg; Name = $name; Cat = $cat; Risk = $risk; Info = $info; Lose = $lose; Dev = $dev; Repl = $repl }
}

$Script:Catalog = @(
    # ===== Google / Android TV (all Android-based TVs) =====
    (New-App 'com.google.android.tvrecommendations' 'Android TV Recommendations service' 'Ads / sponsored content' 'Low' 'Feeds the "recommended" and sponsored rows of the home screen with content pushed by apps and partners.' 'Recommendation rows on the home screen. Apps keep working.' 'tvs'),
    (New-App 'com.google.android.leanbacklauncher.recommendations' 'Leanback Recommendations' 'Ads / sponsored content' 'Low' 'Recommendation provider of the older Android TV home screen; supplies promoted rows.' 'Promoted rows on older home screens.' 'tvs'),
    (New-App 'com.google.android.backdrop' 'Backdrop (ambient mode)' 'Background load' 'Low' 'Ambient screensaver that loads photos and promoted content from the internet.' 'The Google ambient screensaver (Aerial Views is a replacement).' 'tvs'),
    (New-App 'com.google.android.play.games' 'Google Play Games' 'Preinstalled extra' 'Low' 'Google''s games hub. Most games work without it; it promotes games on the home screen.' 'Play Games achievements and game hub.' 'all'),
    (New-App 'com.google.android.youtube.tvmusic' 'YouTube Music' 'Preinstalled extra' 'Low' 'Preinstalled YouTube Music; runs background services even if unused.' 'YouTube Music on the TV (normal YouTube is separate).' 'tvs'),
    (New-App 'com.google.android.youtube.tvkids' 'YouTube Kids' 'Preinstalled extra' 'Low' 'Preinstalled YouTube Kids app.' 'YouTube Kids on the TV.' 'tvs'),
    (New-App 'com.google.android.feedback' 'Google Feedback' 'Telemetry' 'Low' 'Sends feedback and crash reports to Google.' 'Sending feedback / crash reports to Google.' 'all'),
    (New-App 'com.google.android.videos' 'Google TV / Play Movies' 'Store / promotions' 'Medium' 'Google''s film and TV store and the "Shop" part of Google TV, which promotes paid content.' 'Buying / renting films from Google; your Google film library.' 'tvs'),
    (New-App 'com.google.android.apps.mediashell' 'Chromecast built-in (Google Cast)' 'Can wake the TV' 'Medium' 'Lets phones cast to the TV (about 60-95 MB of memory). Casting can switch the TV on from standby. Some apps (e.g. Stremio for TV) need it.' 'The "cast" button in phone apps.' 'tvs'),
    (New-App 'com.google.android.katniss' 'Google app for TV (Assistant / voice search)' 'Uses the microphone' 'Medium' 'Runs voice search and Google Assistant / Gemini (about 100-140 MB of memory). Main user of the microphone.' 'Voice search and the Assistant, including the remote''s microphone button.' 'tvs'),
    (New-App 'com.netflix.ninja' 'Netflix (preinstalled)' 'Preinstalled streaming' 'Medium' 'Preinstalled Netflix (about 150 MB of memory); it also wakes Google''s DroidGuard service. Keep it if you use Netflix.' 'Netflix on this TV.' 'tvs'),

    # ===== TCL =====
    (New-App 'com.tcl.waterfall.overseas' 'TCL Channel' 'Ads / sponsored content' 'Low' 'TCL''s free ad-supported channel service; sponsored tiles and ad / usage reporting in the background.' 'The TCL Channel app.' 'tv'),
    (New-App 'com.tcl.bootadservice' 'TCL boot ads' 'Ads' 'Low' 'Shows advertising when the TV starts.' 'Nothing - only the start-up ads.' 'tv'),
    (New-App 'com.tcl.bi' 'TCL usage statistics' 'Telemetry' 'Low' 'TCL "business intelligence" service that reports how the TV is used.' 'Nothing you would notice.' 'tv'),
    (New-App 'com.tcl.esticker' 'TCL e-sticker (shop demo)' 'Showroom mode' 'Low' 'On-screen feature stickers for shop display mode.' 'Nothing at home.' 'tv'),
    (New-App 'com.tcl.exhibit' 'TCL exhibition mode' 'Showroom mode' 'Low' 'Shop demonstration mode.' 'Nothing at home.' 'tv'),
    (New-App 'com.tcl.hotelmenu' 'TCL hotel menu' 'Showroom / hotel mode' 'Low' 'Hotel-installation menu, unused at home.' 'Nothing at home.' 'tv'),
    (New-App 'com.tcl.tvweishi' 'TCL background scanner' 'Background load' 'Low' 'Background scanner / "TV guard" service.' 'Nothing you would notice.' 'tv'),
    (New-App 'com.tcl.guard' 'TCL Safety Guard' 'Fake optimiser / background load' 'Low' 'TCL "security and optimiser" app with heavy background CPU use; Google Play Protect already scans apps.' 'TCL''s cleaner and scanner.' 'tv'),
    (New-App 'com.tcl.browser' 'TCL Browser' 'Preinstalled extra' 'Low' 'TCL''s own web browser.' 'The TCL browser.' 'tv'),
    (New-App 'com.tcl.appmarket2' 'TCL App Store' 'Store / promotions' 'Low' 'TCL''s own app market that promotes partner apps.' 'TCL''s app market (Google Play stays).' 'tv'),
    (New-App 'com.tcl.assistant' 'TCL Assistant' 'Assistant' 'Low' 'TCL''s own voice / help assistant.' 'TCL''s assistant (Google Assistant is separate).' 'tv'),
    (New-App 'com.tcl.smartalexa' 'TCL Alexa integration' 'Voice / cloud' 'Low' 'Amazon Alexa integration.' 'Alexa control of the TV.' 'tv'),
    (New-App 'com.tcl.messagebox' 'TCL Message box' 'Promotions' 'Low' 'Pushes TCL notifications and promotional messages.' 'TCL messages.' 'tv'),
    (New-App 'com.tcl.notereminder' 'TCL reminders' 'Preinstalled extra' 'Low' 'Reminder pop-ups.' 'TCL reminders.' 'tv'),
    (New-App 'com.tcl.tv.tclhome_master' 'TCL SmartHome' 'Vendor cloud service' 'Low' 'TCL''s SmartHome platform with a permanent cloud connection.' 'TCL''s own smart-home features.' 'tv'),
    (New-App 'com.tcl.tv.tclhome_passive' 'TCL SmartHome (background)' 'Vendor cloud service' 'Low' 'Background part of TCL''s SmartHome platform.' 'TCL''s own smart-home features.' 'tv'),
    (New-App 'com.tcl.dashboard' 'TCL SmartHome Dashboard' 'Vendor cloud service' 'Low' 'Dashboard screen of TCL''s SmartHome platform.' 'TCL''s smart-home dashboard.' 'tv'),
    (New-App 'com.tcl.usercenter' 'TCL Account' 'Vendor account / data collection' 'Medium' 'Sign-in service for a TCL cloud account.' 'TCL account features.' 'tv'),
    (New-App 'com.tcl.MultiScreenInteraction_TV' 'T-Cast / TCL Home phone link' 'Network listener' 'Medium' 'Lets the TCL phone app control the TV; listens on the network all the time.' 'Control from TCL''s phone app (Google Cast stays).' 'tv'),
    (New-App 'com.tcl.magiconnectfree' 'TCL MagiConnect' 'Network listener' 'Low' 'T-Cast / MagiConnect receiver.' 'Casting from TCL''s phone app.' 'tv'),

    # ===== Haier / Xiaomi TV / other TV vendors =====
    (New-App 'ru.haier.evo' 'Haier Evo' 'Vendor cloud service' 'Low' 'Haier smart-home / shop app.' 'Haier Evo.' 'tv'),
    (New-App 'com.haier.apps.evoSmart' 'Haier evoSmart' 'Vendor cloud service' 'Low' 'Haier smart-home service.' 'Haier smart-home control.' 'tv'),
    (New-App 'com.haierubic.usmartdevice' 'Haier U+ smart device' 'Vendor cloud service' 'Low' 'Haier IoT service.' 'Haier IoT features.' 'tv'),
    (New-App 'com.cltv.fast' 'FAST channels (CLTV)' 'Ad-supported channels' 'Low' 'Free ad-supported channel service preinstalled on some MediaTek TVs.' 'These free channels.' 'tv'),
    (New-App 'com.mitv.tvhome.mitvplus' 'Mi TV+ (PatchWall)' 'Ad-supported channels' 'Low' 'Xiaomi''s free ad-supported channels.' 'Mi TV+ channels.' 'tv'),
    (New-App 'com.mitv.tvhome.michannel' 'Mi Channel (PatchWall)' 'Ads / recommendations' 'Low' 'PatchWall content / recommendation service.' 'PatchWall content rows.' 'tv'),
    (New-App 'com.xiaomi.floatingframe' 'Xiaomi floating frame' 'Background load' 'Low' 'Xiaomi floating overlay service.' 'Nothing you would notice.' 'tv'),
    (New-App 'com.miui.tv.analytics' 'Xiaomi TV analytics' 'Telemetry' 'Low' 'Reports TV usage to Xiaomi.' 'Nothing you would notice.' 'tv'),
    (New-App 'com.xiaomi.statistic' 'Xiaomi statistics' 'Telemetry' 'Low' 'Usage statistics service.' 'Nothing you would notice.' 'tv'),
    (New-App 'com.xiaomi.mitv.tvmanager' 'Xiaomi TV Manager' 'Fake optimiser' 'Low' 'Cleaner / optimiser app.' 'The TV manager cleaner.' 'tv'),
    (New-App 'com.sony.dtv.sonyselect' 'Sony Select' 'Promoted apps (Sony)' 'Low' 'Sony Bravia app that promotes partner apps.' 'Sony''s promoted app picks.' 'tv'),
    (New-App 'ru.more.play' 'Okko / More.tv (preinstalled)' 'Preinstalled streaming' 'Low' 'Preinstalled streaming service from a partner deal.' 'This streaming app.' 'tvs'),
    (New-App 'ru.mts.mtstv' 'MTS TV (preinstalled)' 'Preinstalled streaming' 'Low' 'Preinstalled operator TV service.' 'MTS TV.' 'tvs'),
    (New-App 'ru.ivi.client' 'ivi (preinstalled)' 'Preinstalled streaming' 'Low' 'Preinstalled streaming service.' 'ivi.' 'tvs'),
    (New-App 'mobi.zona.lite' 'Zona' 'Unlicensed streaming' 'Low' 'Streaming app with unlicensed content; such apps are a frequent source of ads and malware.' 'Zona.' 'all'),
    (New-App 'tv.pluto.android' 'Pluto TV' 'Ad-supported preload' 'Low' 'Free ad-supported channels, preinstalled through partner deals; ad tracking.' 'Pluto TV.' 'all'),
    (New-App 'com.tubitv' 'Tubi' 'Ad-supported preload' 'Low' 'Free ad-supported films, preinstalled through partner deals.' 'Tubi.' 'all'),

    # ===== YaOS (Yandex TV) - only the parts that are safe to switch off =====
    (New-App 'com.yandex.android.advid' 'Yandex advertising service' 'Ads' 'Low' 'Main source of the banner and video ads on YaOS.' 'Nothing - only the ads.' 'yaos'),
    (New-App 'com.yandex.tv.bugreportsender' 'Yandex bug-report sender' 'Telemetry' 'Low' 'Sends logs and crash reports to Yandex.' 'Nothing you would notice.' 'yaos'),
    (New-App 'com.yandex.io.sdk' 'Yandex services (io.sdk)' 'Ads / assistant platform' 'Medium' 'Also delivers ads, but runs the Alice assistant. Firmware from 2025 on protects it - the TV may refuse.' 'Alice voice assistant.' 'yaos'),
    (New-App 'com.yandex.tv.alice' 'Alice (voice assistant)' 'Uses the microphone' 'Medium' 'Yandex''s voice assistant.' 'Voice control with Alice.' 'yaos'),
    (New-App 'com.yandex.tv.music' 'Yandex Music' 'Preinstalled extra' 'Low' 'Yandex Music for TV.' 'Yandex Music.' 'yaos'),
    (New-App 'com.yandex.browser.tv' 'Yandex Browser for TV' 'Preinstalled extra' 'Low' 'Yandex''s TV browser (TV Bro is a replacement).' 'The Yandex TV browser.' 'yaos' 'TV Bro'),
    (New-App 'com.yandex.tv.webplayer' 'Yandex web player' 'Preinstalled extra' 'Low' 'Web-based player used by some Yandex services.' 'Some web video inside Yandex services.' 'yaos'),
    (New-App 'com.yandex.tv.videoplayer' 'Yandex video player' 'Preinstalled extra' 'Low' 'Yandex''s built-in video player (VLC / Kodi are replacements).' 'Playing videos through Yandex''s player.' 'yaos' 'VLC'),
    (New-App 'com.yandex.tv.daydream' 'Yandex screensaver' 'Background load' 'Low' 'Yandex screensaver that loads content from the internet.' 'The Yandex screensaver.' 'yaos' 'Aerial Views'),
    (New-App 'com.yandex.tv.ytplayer' 'Yandex YouTube player' 'Preinstalled extra' 'Low' 'YouTube integration inside the Yandex interface (SmartTube is an ad-free replacement).' 'YouTube inside the Yandex interface.' 'yaos' 'SmartTube'),
    (New-App 'ru.kinopoisk.yandex.tv' 'Kinopoisk' 'Preinstalled streaming' 'Medium' 'Yandex''s subscription cinema. Keep it if you use it.' 'Kinopoisk on this TV.' 'yaos'),
    (New-App 'com.yandex.launcher.updaterapp' 'Yandex TV updates' 'Updater' 'Medium' 'Installs Yandex TV updates, which can switch disabled ad packages back on. Recent firmware protects it.' 'Automatic updates (including fixes).' 'yaos'),
    (New-App 'com.yandex.tv.appudater' 'Yandex app updater' 'Updater' 'Medium' 'Updates Yandex apps; updates can switch disabled ad packages back on.' 'Automatic updates of Yandex apps.' 'yaos'),
    (New-App 'com.cultraview.osupdate' 'CVTE system update' 'Updater' 'Medium' 'Firmware updater of CVTE-based TVs.' 'Automatic firmware updates.' 'yaos,tv'),

    # ===== Salute TV (Sber) =====
    (New-App 'ru.sberdevices.crashreporter' 'Sber crash reporter' 'Telemetry' 'Low' 'Sends crash reports to Sber.' 'Nothing you would notice.' 'salute'),
    (New-App 'ru.sberdevices.smarthome.promo' 'Sber smart-home promo' 'Ads / promotions' 'Low' 'Promotes Sber smart-home devices.' 'Nothing - only the promotions.' 'salute'),
    (New-App 'ru.sberdevices.trafficwidget' 'Sber traffic widget' 'Preinstalled extra' 'Low' 'Traffic information widget.' 'The traffic widget.' 'salute'),
    (New-App 'ru.sberdevices.newswidget' 'Sber news widget' 'Preinstalled extra' 'Low' 'News widget on the home screen.' 'The news widget.' 'salute'),
    (New-App 'tv.lfstrm.smotreshka_stb' 'Smotreshka (preinstalled)' 'Preinstalled streaming' 'Low' 'Preinstalled IPTV service.' 'Smotreshka.' 'salute,yaos,tv'),

    # ===== Amazon Fire TV =====
    (New-App 'com.amazon.device.crashmanager' 'Amazon Crash Manager' 'Telemetry' 'Low' 'Collects and uploads crash and diagnostic reports to Amazon.' 'Nothing you would notice.' 'fire'),

    # ===== Smartphones: Xiaomi / Redmi / POCO (MIUI, HyperOS) =====
    (New-App 'com.miui.msa.global' 'MIUI System Ads (MSA)' 'Ads' 'Low' 'The main ad service of MIUI / HyperOS: delivers ads inside the file manager, gallery, music, video, cleaner and other system apps.' 'Nothing - only the ads.' 'phone'),
    (New-App 'com.miui.analytics' 'Xiaomi Analytics' 'Telemetry' 'Low' 'Collects and uploads usage statistics.' 'Nothing you would notice.' 'all'),
    (New-App 'com.xiaomi.joyose' 'Joyose' 'Telemetry / cloud config' 'Medium' 'Xiaomi cloud-control and tracking service. Some phones also use it for game performance profiles.' 'Possibly some game-performance tuning.' 'phone'),
    (New-App 'com.miui.daemon' 'MIUI daemon' 'Telemetry' 'Low' 'Background service that collects device usage data.' 'Nothing you would notice.' 'phone'),
    (New-App 'com.miui.hybrid' 'Quick Apps' 'Ads / promotions' 'Low' 'Web "mini apps" that push promotional notifications.' 'Quick Apps.' 'phone'),
    (New-App 'com.miui.hybrid.accessory' 'Quick Apps add-on' 'Ads / promotions' 'Low' 'Add-on for Quick Apps.' 'Nothing you would notice.' 'phone'),
    (New-App 'com.xiaomi.mipicks' 'GetApps' 'Store / ads' 'Low' 'Xiaomi''s app store; periodically shows advertising and pushes app suggestions.' 'GetApps (Google Play stays).' 'phone'),
    (New-App 'com.mi.globalminusscreen' 'App Vault' 'Ads / feed' 'Low' 'The swipe-left feed on the home screen with news, shortcuts and ads.' 'The App Vault feed.' 'phone'),
    (New-App 'com.miui.android.fashiongallery' 'Wallpaper Carousel' 'Ads / data use' 'Low' 'Lock-screen wallpaper service that keeps downloading images and shows promoted content.' 'Changing lock-screen wallpapers.' 'phone'),
    (New-App 'com.mi.globalbrowser' 'Mi Browser' 'Ads' 'Low' 'Xiaomi''s browser with news feed and ads.' 'Mi Browser.' 'phone' 'Fennec F-Droid'),
    (New-App 'com.android.browser' 'Xiaomi / stock browser' 'Ads' 'Low' 'On Xiaomi phones this is the Xiaomi browser with news feed and ads.' 'The stock browser.' 'phone' 'Fennec F-Droid'),
    (New-App 'com.miui.videoplayer' 'Mi Video' 'Ads' 'Low' 'Video player with ads and promoted videos.' 'Mi Video.' 'phone' 'VLC'),
    (New-App 'com.miui.player' 'Mi Music' 'Ads' 'Low' 'Music player with ads.' 'Mi Music.' 'phone' 'Fossify Music Player'),
    (New-App 'com.mi.android.globalFileexplorer' 'Mi File Manager' 'Ads in a system app' 'Medium' 'Xiaomi''s file manager; shows ads and "recommended" content. Install a replacement first.' 'Xiaomi''s file manager.' 'phone' 'Fossify File Manager'),
    (New-App 'com.miui.gallery' 'Mi Gallery' 'Ads in a system app' 'Medium' 'Xiaomi''s gallery; shows recommendations / ads in some regions. Install a replacement first.' 'Xiaomi''s gallery and its editor.' 'phone' 'Fossify Gallery'),
    (New-App 'com.miui.cleanmaster' 'MIUI Cleaner' 'Ads / fake optimiser' 'Low' 'Cleaner app with ads; Android manages storage and memory itself.' 'The cleaner.' 'phone'),
    (New-App 'com.miui.yellowpage' 'Yellow Pages' 'Data collection' 'Low' 'Caller-ID / business directory that sends phone numbers to Xiaomi.' 'Xiaomi caller ID.' 'phone'),
    (New-App 'com.xiaomi.glgm' 'Xiaomi Games' 'Ads / promotions' 'Low' 'Game store that promotes games.' 'Xiaomi Games.' 'phone'),
    (New-App 'com.miui.bugreport' 'MIUI bug report' 'Telemetry' 'Low' 'Feedback / bug report sender.' 'Sending feedback to Xiaomi.' 'phone'),
    (New-App 'com.xiaomi.discover' 'System apps updater' 'Updater / promotions' 'Low' 'Pushes updates and suggestions for Xiaomi apps.' 'Automatic updates of Xiaomi apps.' 'phone'),
    (New-App 'com.miui.global.packageinstaller' 'MIUI package installer (ads)' 'Ads in a system app' 'Medium' 'Xiaomi''s app installer screen that shows recommendations / ads and scans apps. Removing it for the user makes Android use the standard installer on most phones - if installing apps stops working, use Undo.' 'The MIUI install screen.' 'phone'),

    # ===== Smartphones: Samsung =====
    (New-App 'com.samsung.android.rubin.app' 'Customization Service' 'Data collection' 'Low' 'Analyses how you use the phone to personalise content and ads.' 'Personalised suggestions.' 'phone'),
    (New-App 'com.samsung.android.app.spage' 'Samsung Free / Bixby Home' 'Ads / feed' 'Low' 'The swipe-left feed with news, games and promotions.' 'The Samsung Free feed.' 'phone'),
    (New-App 'com.samsung.android.tvplus' 'Samsung TV Plus' 'Ad-supported channels' 'Low' 'Free ad-supported TV channels.' 'Samsung TV Plus.' 'phone'),
    (New-App 'com.samsung.android.ipsgeofence' 'Samsung Visit In' 'Location ads' 'Low' 'Location-based promotions and suggestions.' 'Location-based suggestions.' 'phone'),
    (New-App 'com.samsung.android.game.gamehome' 'Game Launcher' 'Promotions' 'Low' 'Game hub that promotes games; also hosts Game Booster settings.' 'Game Launcher / Game Booster.' 'phone'),
    (New-App 'com.samsung.android.bixby.agent' 'Bixby Voice' 'Uses the microphone' 'Medium' 'Samsung''s voice assistant.' 'Bixby voice commands.' 'phone'),
    (New-App 'com.samsung.android.app.tips' 'Samsung Tips' 'Promotions' 'Low' 'Tips and feature promotion notifications.' 'Samsung Tips.' 'phone'),
    (New-App 'com.samsung.android.ardrawing' 'AR Doodle' 'Preinstalled extra' 'Low' 'Augmented-reality drawing.' 'AR Doodle.' 'phone'),
    (New-App 'com.samsung.android.aremoji' 'AR Emoji' 'Preinstalled extra' 'Low' 'AR Emoji avatars.' 'AR Emoji.' 'phone'),
    (New-App 'com.samsung.android.arzone' 'AR Zone' 'Preinstalled extra' 'Low' 'AR features hub.' 'AR Zone.' 'phone'),
    (New-App 'com.samsung.android.dqagent' 'Device Quality Agent' 'Telemetry' 'Low' 'Collects device diagnostics for Samsung.' 'Nothing you would notice.' 'phone'),
    (New-App 'com.sec.android.app.sbrowser' 'Samsung Internet' 'Ads / feed' 'Medium' 'Samsung''s browser with news / promotions.' 'Samsung Internet.' 'phone' 'Fennec F-Droid'),

    # ===== Smartphones: OPPO / Realme / OnePlus (ColorOS) and Vivo =====
    (New-App 'com.heytap.browser' 'HeyTap Browser' 'Ads / feed' 'Low' 'Browser with news feed and ads.' 'The HeyTap browser.' 'phone' 'Fennec F-Droid'),
    (New-App 'com.heytap.market' 'App Market (OPPO / Realme)' 'Store / ads' 'Low' 'Vendor app store that pushes promoted apps.' 'The vendor app market (Google Play stays).' 'phone'),
    (New-App 'com.heytap.pictorial' 'Lock-screen magazine' 'Ads / data use' 'Low' 'Lock-screen picture magazine with promoted content.' 'Changing lock-screen pictures.' 'phone'),
    (New-App 'com.nearme.statistics.rom' 'ColorOS usage statistics' 'Telemetry' 'Low' 'Uploads usage statistics.' 'Nothing you would notice.' 'phone'),
    (New-App 'com.heytap.themestore' 'Theme Store' 'Store / ads' 'Low' 'Theme store with promotions.' 'The theme store.' 'phone'),
    (New-App 'com.vivo.browser' 'Vivo Browser' 'Ads / feed' 'Low' 'Vivo browser with news feed and ads.' 'The Vivo browser.' 'phone' 'Fennec F-Droid'),
    (New-App 'com.bbk.appstore' 'V-Appstore' 'Store / ads' 'Low' 'Vivo app store that pushes promoted apps.' 'The Vivo app store (Google Play stays).' 'phone'),

    # ===== Smartphones: Tecno / Infinix / itel (Transsion) =====
    (New-App 'com.transsion.phoenix' 'Phoenix Browser' 'Ads / feed' 'Low' 'Preinstalled browser with news feed and ads.' 'Phoenix Browser.' 'phone' 'Fennec F-Droid'),
    (New-App 'com.transsnet.store' 'Palm Store' 'Store / ads' 'Low' 'Transsion app store that pushes promoted apps and games.' 'Palm Store (Google Play stays).' 'phone'),
    (New-App 'com.afmobi.boomplayer' 'Boomplay' 'Preinstalled streaming / ads' 'Low' 'Preinstalled music streaming app with ads.' 'Boomplay.' 'phone' 'Fossify Music Player'),
    (New-App 'com.transsion.phonemaster' 'Phone Master' 'Ads / fake optimiser' 'Medium' 'Cleaner / booster with ads. Some versions also hold battery settings.' 'Phone Master''s cleaner and some battery tools.' 'phone'),

    # ===== Smartphones: lock-screen ads and carrier / partner preloads (any brand) =====
    (New-App 'com.glance.internet' 'Glance lock screen' 'Ads / data use' 'Low' 'Lock-screen content feed with ads, preinstalled on many Samsung, Xiaomi, Realme and other phones.' 'The Glance lock screen.' 'phone'),
    (New-App 'com.amazon.mShop.android.shopping' 'Amazon Shopping (preinstalled)' 'Partner preload' 'Low' 'Preinstalled through a partner deal; runs background services.' 'Amazon Shopping (reinstallable).' 'phone'),
    (New-App 'com.amazon.appmanager' 'Amazon App Manager' 'Partner preload' 'Low' 'Keeps preinstalled Amazon apps updated.' 'Nothing you would notice.' 'phone'),
    (New-App 'com.booking' 'Booking.com (preinstalled)' 'Partner preload' 'Low' 'Preinstalled through a partner deal.' 'Booking.com (reinstallable).' 'phone'),
    (New-App 'com.netflix.partner.activation' 'Netflix partner activation' 'Preinstall helper' 'Low' 'Helper preinstalled through a vendor deal.' 'Nothing you would notice.' 'all'),
    (New-App 'com.facebook.appmanager' 'Facebook App Manager' 'Tracking preload' 'Low' 'Keeps preinstalled Facebook parts updated and reporting.' 'Nothing you would notice.' 'all'),
    (New-App 'com.facebook.services' 'Facebook Services' 'Tracking preload' 'Low' 'Background Facebook service bundled with preinstalls.' 'Nothing you would notice.' 'all'),
    (New-App 'com.facebook.system' 'Facebook App Installer' 'Tracking preload' 'Low' 'Background Facebook installer service.' 'Nothing you would notice.' 'all'),
    (New-App 'com.facebook.katana' 'Facebook' 'Tracking preload' 'Low' 'Facebook app; preinstalled copies come with background services.' 'Facebook on this device.' 'all'),

    # ===== Known adware / risky apps (any device) =====
    (New-App 'com.yandex.browser' 'Yandex Browser' 'Bundled browser / data collection' 'Low' 'Browser often bundled through ad deals; pushes Yandex search and promoted content and sends usage data.' 'The Yandex browser.' 'tv,fire,phone' 'Fennec F-Droid'),
    (New-App 'com.yandex.browser.lite' 'Yandex Browser Lite' 'Bundled browser / data collection' 'Low' 'Light version of the Yandex browser.' 'Yandex Browser Lite.' 'tv,fire,phone'),
    (New-App 'ru.yandex.searchplugin' 'Yandex Start / Alice' 'Bundled assistant / data collection' 'Low' 'Yandex search with the Alice voice assistant and promoted feeds.' 'Yandex search and Alice.' 'tv,fire,phone'),
    (New-App 'com.yandex.launcher' 'Yandex Launcher' 'Home screen with ads' 'Medium' 'Replacement home screen with news feed and promoted apps.' 'The Yandex home screen.' 'tv,fire,phone'),
    (New-App 'com.UCMobile.intl' 'UC Browser' 'Adware / privacy risk' 'Low' 'Researchers reported data leaks and code downloaded outside Google Play''s checks. Heavy ads.' 'UC Browser.' 'all' 'Fennec F-Droid'),
    (New-App 'com.uc.browser.en' 'UC Browser Mini' 'Adware / privacy risk' 'Low' 'Smaller UC Browser with the same behaviour.' 'UC Browser Mini.' 'all'),
    (New-App 'com.cleanmaster.mguard' 'Clean Master' 'Adware / fake optimiser' 'Low' 'Cheetah Mobile "cleaner"; its apps were reported for ad fraud and removed from Google Play in 2020.' 'Nothing useful.' 'all'),
    (New-App 'com.cleanmaster.security' 'CM Security' 'Adware / fake optimiser' 'Low' 'Cheetah Mobile antivirus with heavy ads.' 'CM Security.' 'all'),
    (New-App 'com.ksmobile.launcher' 'CM Launcher' 'Adware' 'Medium' 'Cheetah Mobile home screen reported for ad fraud.' 'The CM home screen.' 'all'),
    (New-App 'com.estrongs.android.pop' 'ES File Explorer' 'Adware / security risk' 'Low' 'File manager full of ads; older versions ran a file server open to the whole network (CVE-2019-6447).' 'ES File Explorer.' 'all' 'Material Files'),
    (New-App 'org.hola' 'Hola Free VPN' 'Risky VPN' 'Low' 'Free "VPN" that routes other people''s traffic through your connection.' 'Hola.' 'all' 'Happ'),
    (New-App 'free.vpn.unblock.proxy.turbovpn' 'Turbo VPN' 'Risky VPN' 'Low' 'Free VPN with opaque ownership; researchers reported weak security. Many ads.' 'Turbo VPN.' 'all' 'Happ'),
    (New-App 'com.snaptube.premium' 'Snaptube' 'Adware / ad fraud' 'Low' 'Video downloader found generating fake ad clicks and sign-ups.' 'Snaptube.' 'all'),
    (New-App 'com.apusapps.launcher' 'APUS Launcher' 'Adware' 'Medium' 'Home screen with aggressive ads and broad data collection.' 'The APUS home screen.' 'all'),
    (New-App 'cm.aptoide.pt' 'Aptoide' 'Unofficial app store' 'Low' 'Third-party store with unchecked uploads; had a breach of about 20 million accounts in 2020.' 'Aptoide.' 'all'),
    (New-App 'com.lenovo.anyshare.gps' 'SHAREit' 'Adware / security risk' 'Low' 'File-sharing app full of ads with reported security flaws.' 'SHAREit.' 'all' 'LocalSend'),
    (New-App 'com.qisiemoji.inputmethod' 'Kika Keyboard' 'Adware / ad fraud' 'Medium' 'Keyboard reported for ad fraud. Install another keyboard first.' 'Kika keyboard.' 'all' 'HeliBoard'),
    (New-App 'com.nitroxenon.terrarium' 'Terrarium TV' 'Abandoned piracy app' 'Low' 'Discontinued in 2018; circulating copies often contain malware.' 'Terrarium TV.' 'all'),
    (New-App 'com.mobdro.android' 'Mobdro' 'Piracy app / malware risk' 'Low' 'Shut down; circulating copies are often bundled with malware.' 'Mobdro.' 'all'),
    (New-App 'com.teamviewer.quicksupport.market' 'TeamViewer QuickSupport' 'Remote control' 'Low' 'Lets someone else see and control this device. Fine if you installed it; scammers often ask people to install it.' 'Remote support.' 'all'),
    (New-App 'com.anydesk.anydeskandroid' 'AnyDesk' 'Remote control' 'Low' 'Lets someone else see and control this device. Fine if you installed it; scammers often ask people to install it.' 'Remote support.' 'all')
)

function New-Family($regex, $name, $cat, $risk, $info, $lose, $dev = 'all') {
    return [pscustomobject]@{ Regex = $regex; Name = $name; Cat = $cat; Risk = $risk; Info = $info; Lose = $lose; Dev = $dev }
}
$Script:Families = @(
    (New-Family '^(com|ru)\.yandex\.' 'Yandex app' 'Bundled / data collection' 'Low' 'App from the Yandex family; often bundled through ad deals and reports usage data to Yandex.' 'This Yandex app. Skip it if you use it on purpose.' 'tv,fire,phone'),
    (New-Family '^ru\.mail\.' 'Mail.ru / VK app' 'Bundled / data collection' 'Low' 'App from Mail.ru Group (VK), often bundled with other software.' 'This app. Skip it if you use it on purpose.'),
    (New-Family '^com\.baidu\.' 'Baidu app' 'Bundled / data collection' 'Low' 'App from Baidu; its Android apps have been reported for sending sensitive device data.' 'This Baidu app.'),
    (New-Family '^(com\.cleanmaster|com\.ksmobile|com\.cmcm|com\.cheetah)\.' 'Cheetah Mobile app' 'Adware' 'Low' 'The publisher''s apps were reported for ad fraud and removed from Google Play in 2020.' 'This app.'),
    (New-Family '^(com\.dianxinos|com\.duapps)\.' 'DU apps (Baidu)' 'Adware / fake optimiser' 'Low' 'DU Battery Saver / Speed Booster family; many removed from Google Play in 2019 for ad fraud.' 'This app.'),
    (New-Family '^(com\.UCMobile|com\.uc\.)' 'UC / Alibaba browser app' 'Adware / privacy risk' 'Low' 'UC Browser family: heavy ads, reported data leaks.' 'This app.'),
    (New-Family '^com\.apusapps\.' 'APUS app' 'Adware' 'Low' 'APUS Group app: aggressive ads and broad data collection.' 'This app.'),
    (New-Family '^cm\.aptoide\.' 'Aptoide component' 'Unofficial app store' 'Low' 'Part of the Aptoide third-party store.' 'This component.'),
    (New-Family '^com\.estrongs\.' 'ES / EStrongs app' 'Adware / security risk' 'Low' 'From the ES File Explorer publisher.' 'This app.'),
    (New-Family '^(org\.hola|com\.hola)' 'Hola app' 'Risky VPN' 'Low' 'Hola shares your connection with others as a resold proxy network.' 'This app.'),
    (New-Family '^com\.lionmobi\.' 'Lionmobi app' 'Adware / fake optimiser' 'Low' 'Lionmobi apps were removed from Google Play in 2019 for ad fraud.' 'This app.'),
    (New-Family '^(com\.qisiemoji|com\.kikatech)\.' 'Kika Tech app' 'Adware / ad fraud' 'Low' 'Kika Tech keyboards / apps were reported for ad fraud. Install another keyboard first.' 'This app.'),
    (New-Family '^(com\.ironsource|com\.aura)\.' 'ironSource / Aura installer' 'Preinstall installer' 'Low' 'Silently installs promoted apps during setup and updates.' 'Nothing you would notice.'),
    (New-Family '^(com\.digitalturbine|com\.dti)\.' 'Digital Turbine installer' 'Preinstall installer' 'Low' 'Pushes and installs promoted apps.' 'Nothing you would notice.'),
    (New-Family '^android\.autoinstalls\.config\.' 'Auto-installs config' 'Preinstall installer' 'Low' 'Makes the phone / TV download promoted apps automatically from Google Play during setup and updates.' 'Nothing you would notice.'),
    (New-Family '^(tv\.alphonso|tv\.anoki\.acr|tv\.samba|com\.samba)' 'ACR (content recognition)' 'Spyware-like tracking' 'Low' 'Automatic content recognition: identifies what you watch (also from HDMI devices) and reports it for advertising.' 'Nothing - only the tracking.'),
    (New-Family '^com\.glance\.' 'Glance component' 'Ads / data use' 'Low' 'Part of the Glance lock-screen ad platform.' 'Nothing you would notice.' 'phone'),
    (New-Family '^com\.mobdro\.' 'Mobdro component' 'Piracy app / malware risk' 'Low' 'Part of the shut-down Mobdro app.' 'This component.')
)
function Match-Family([string]$pkg) {
    foreach ($f in $Script:Families) { if ((Match-Dev $f.Dev) -and $pkg -cmatch $f.Regex) { return $f } }
    return $null
}

# ---------------------------------------------------------------------------
#  Never touch (per device type).  Disabling these breaks inputs, the remote,
#  Wi-Fi, calls, or makes the device boot-loop / enter recovery.
# ---------------------------------------------------------------------------
$Script:ProtectedBase = @(
    'android', 'com.android.systemui', 'com.android.settings', 'com.android.tv.settings', 'com.android.shell',
    'com.android.vending', 'com.android.location.fused', 'com.android.packageinstaller', 'com.google.android.packageinstaller',
    'com.google.android.gms', 'com.google.android.gsf', 'com.google.android.tv.remote.service', 'com.android.providers.tv',
    'com.google.android.tungsten.setupwraith', 'com.google.android.tv', 'com.google.android.webview', 'com.android.webview',
    'com.google.android.ext.services', 'com.android.ext.services', 'com.google.android.ext.shared', 'com.android.ext.shared',
    'com.google.android.permissioncontroller', 'com.android.permissioncontroller', 'com.android.modulemetadata', 'com.google.android.modulemetadata',
    'com.dolby.android.audio.service'
)
$Script:ProtectedByType = @{
    'tv' = @('com.tcl.suspension', 'com.tcl.ttvs', 'com.tcl.tv', 'com.tcl.tvinput', 'com.tcl.tcl_bt_rcu_service', 'com.tcl.autopair', 'com.tcl.settings',
             'com.tcl.channelplus', 'com.tcl.system.server', 'com.tcl.systemui.plugin', 'com.tcl.common.shortcutmenu', 'com.tcl.keycustomfunctionservice',
             'com.tcl.micmanager', 'com.tcl.xian.StartandroidService', 'com.tcl.partnercustomizer', 'com.xiaomi.android.tvsetup.partnercustomizer',
             'mitv.service', 'com.cltv.mal', 'com.sony.dtv.tvx', 'com.nvidia.ota')
    'yaos' = @('com.yandex.tv.services.platform', 'com.yandex.tv.services', 'com.yandex.tv.live', 'com.yandex.tv.input.efir',
               'ru.yandex.androidkeyboard.tv', 'com.yandex.tv.settings')
    'salute' = @('ru.sberdevices.starlauncher', 'ru.sberdevices.SberDevicesServiceSystem', 'ru.sberdevices.settings', 'ru.sberdevices.starlivetv')
    'fire' = @('com.amazon.tv.launcher', 'com.amazon.tv.settings.v2', 'com.amazon.device.software.ota')
    'phone' = @('com.android.phone', 'com.android.server.telecom', 'com.android.providers.telephony', 'com.android.mms.service', 'com.android.se',
                'com.android.launcher3', 'com.miui.home', 'com.sec.android.app.launcher', 'com.huawei.android.launcher', 'com.oppo.launcher', 'com.bbk.launcher2',
                'com.miui.securitycenter', 'com.miui.securityadd', 'com.miui.securitycore', 'com.lbe.security.miui', 'com.xiaomi.finddevice', 'com.xiaomi.account',
                'com.samsung.android.provider.filterprovider', 'com.samsung.android.app.smartcapture', 'com.google.android.dialer', 'com.android.dialer')
}
$Script:ProtectedRegexBase = '(?i)inputmethod|\.ime$|keyboard|^com\.android\.providers\.|setupwraith|setupwizard|packageinstaller|permissioncontroller|bluetooth|networkstack|tethering|webview|^com\.google\.android\.gms|^com\.google\.android\.overlay\.modules|systemui|tvinput|^com\.mediatek\.|^com\.mstar\.|^com\.realtek\.|^com\.rtk\.|^com\.amlogic\.|^com\.droidlogic\.|^org\.droidtv\.|^com\.qualcomm\.|^com\.qti\.|\.ota$|fota|remote\.service|rcu|factory|facmenu|testpq|hkcfac|^com\.cvte\.tv\.launcher'
$Script:ProtectedRegexByType = @{
    'phone' = '(?i)^com\.samsung\.android\.(knox|kgclient|sm\.provider)|^com\.sec\.android\.app\.launcher|launcher$|telephony|^com\.android\.(phone|server)'
    'fire'  = '(?i)^com\.amazon\.(tv\.launcher|tv\.settings|device\.software|kso|tv\.oobe)'
}
# filled at run time from the device (persistent apps, TV-input owners) and from the community list ("Unsafe")
$Script:DynProtected = New-Object 'System.Collections.Generic.HashSet[string]'

function Is-Protected([string]$p) {
    if ($Script:ProtectedBase -contains $p) { return $true }
    if ($Script:ProtectedByType.ContainsKey($Script:DevType) -and $Script:ProtectedByType[$Script:DevType] -contains $p) { return $true }
    if ($Script:DynProtected.Contains($p)) { return $true }
    if ($p -match $Script:ProtectedRegexBase) { return $true }
    if ($Script:ProtectedRegexByType.ContainsKey($Script:DevType) -and $p -match $Script:ProtectedRegexByType[$Script:DevType]) { return $true }
    return $false
}
# Service / factory menus must never be opened (they can change factory settings)
function Is-FactoryMenu([string]$p) { return ($p -match '(?i)factory|facmenu|testpq|hkcfac') }

$Script:SuspiciousRegex = '(?i)(^|\.)(acr|ads|adservice|adsdk|advert\w*|analytics?|telemetry|tracking|tracker|promo\w*|sponsor\w*|marketing|messagebox|recommend\w*|freeplay|bootad\w*)(\.|_|$)|samba|alphonso|inscape|waterfall|viewinginfo|advid'

# ---------------------------------------------------------------------------
#  Descriptions of common packages (installed-apps list).  The community
#  Universal Android Debloater list adds thousands more at run time.
# ---------------------------------------------------------------------------
$Script:KB = @{
    'android' = 'Android system|The Android operating system core. Essential.'
    'com.android.systemui' = 'System UI|Notifications, volume and on-screen system overlays. Essential.'
    'com.android.tv.settings' = 'TV Settings|The Android TV settings app. Essential - also holds the emergency fallback home screen.'
    'com.android.settings' = 'Settings|Android settings app. Essential.'
    'com.android.providers.tv' = 'TV channel database|Channels and programme guide data for Live TV.'
    'com.android.shell' = 'Shell|Identity used by ADB commands (this program). Essential.'
    'com.android.vending' = 'Google Play Store|App store and app updates.'
    'com.google.android.gms' = 'Google Play services|Google sign-in, Cast, updates and APIs used by most apps. Essential.'
    'com.google.android.gsf' = 'Google Services Framework|Core Google account services. Essential.'
    'com.google.android.tvlauncher' = 'Android TV Home|Classic Android TV home screen.'
    'com.google.android.apps.tv.launcherx' = 'Google TV Home|Google TV home screen with recommendations and ads. Only disable through the Home screen menu of this program.'
    'com.google.android.tv.remote.service' = 'Android TV Remote Service|Makes Bluetooth remotes, voice input and the phone remote work. Essential.'
    'com.google.android.tungsten.setupwraith' = 'TV setup wizard|First-time setup; on some TVs it owns the saved Wi-Fi networks. Keep it.'
    'com.google.android.youtube.tv' = 'YouTube|YouTube for TVs.'
    'com.google.android.leanback.ime' = 'Gboard for TV|On-screen keyboard.'
    'com.netflix.ninja' = 'Netflix|Netflix for TVs.'
    'com.amazon.amazonvideo.livingroom' = 'Prime Video|Amazon Prime Video for TVs.'
    'com.mediatek.wwtv.tvcenter' = 'MediaTek TV center|Broadcast TV, tuner and inputs on MediaTek TVs. Essential.'
    'com.cltv.mal' = 'CLTV middleware|TV middleware on Haier / MediaTek TVs. Essential - disabling causes boot loops.'
    'mitv.service' = 'Mi TV service|Core Xiaomi TV service. Essential.'
    'com.tcl.tv' = 'TCL Live TV|TV tuner, HDMI inputs and channels on TCL. Essential.'
    'com.tcl.channelplus' = 'TCL channels|Live TV channel handling on TCL. Essential.'
    'com.yandex.tv.home' = 'Yandex TV home screen|YaOS home screen. Only disable through the Home screen menu after a replacement works.'
    'com.yandex.tv.services.platform' = 'Yandex TV platform|YaOS core. Essential - disabling sends the TV into recovery / black screen.'
    'com.yandex.tv.services' = 'Yandex TV services|YaOS core. Essential.'
    'com.yandex.tv.live' = 'Yandex Live TV / inputs|Switches HDMI and video inputs. Essential.'
    'com.yandex.tv.input.efir' = 'Yandex broadcast TV input|Broadcast TV input. Essential.'
    'ru.yandex.androidkeyboard.tv' = 'Yandex Keyboard for TV|The only on-screen keyboard on YaOS. Essential.'
    'com.yandex.tv.settings' = 'YaOS Settings|System settings (Wi-Fi, Bluetooth...). Essential.'
    'ru.sberdevices.starlauncher' = 'Salute TV home screen|Must not be disabled - causes an endless recovery loop. Use a launcher''s Home-button service instead.'
    'ru.sberdevices.starlivetv' = 'Salute TV live TV|Broadcast TV and HDMI inputs. Essential.'
    'com.amazon.tv.launcher' = 'Fire TV Home|Fire TV home screen. Essential on Fire TV.'
    'com.fgl27.twitch' = 'SmartTV Client for Twitch|Unofficial Twitch client for TVs.'
    'com.teamsmart.videomanager.tv' = 'SmartTube|Unofficial ad-free YouTube client for TVs.'
    'org.futo.voiceinput' = 'FUTO Voice Input|Offline speech-to-text (Whisper); can act as the speech recognizer for other apps.'
    'com.phlox.tvwebbrowser' = 'TV Bro|Web browser made for TV remotes, with ad blocking.'
    'com.phlox.tvwebbrowser.gecko' = 'TV Bro (Firefox engine)|Web browser made for TV remotes, Firefox engine, with ad blocking.'
    'com.spocky.projengmenu' = 'Projectivy Launcher|Ad-free customisable home screen.'
    'com.happproxy' = 'Happ|Proxy / VPN client based on Xray.'
    'com.limelight' = 'Moonlight|Streams games from your PC.'
    'com.retroarch' = 'RetroArch|Emulator front-end for retro consoles.'
    'org.ppsspp.ppsspp' = 'PPSSPP|PlayStation Portable emulator.'
    'io.github.virresh.matvt' = 'MATVT|Mouse pointer controlled with the remote (uses accessibility - expected).'
    'org.fdroid.fdroid' = 'F-Droid|Store for free and open-source apps.'
    'com.aurora.store' = 'Aurora Store|Open-source Google Play client.'
    'com.celzero.bravedns' = 'RethinkDNS|Firewall and ad-blocking DNS.'
    'org.schabi.newpipe' = 'NewPipe|Ad-free YouTube client for phones.'
    'helium314.keyboard' = 'HeliBoard|Private open-source keyboard.'
    'org.fossify.gallery' = 'Fossify Gallery|Ad-free gallery.'
    'org.fossify.filemanager' = 'Fossify File Manager|Ad-free file manager.'
    'org.fossify.musicplayer' = 'Fossify Music Player|Ad-free music player.'
    'org.localsend.localsend_app' = 'LocalSend|Share files over Wi-Fi.'
    'app.organicmaps' = 'Organic Maps|Offline maps without tracking.'
    'com.miui.securitycenter' = 'MIUI Security|Core MIUI component (permissions, cleaner, battery). Essential - disabling can boot-loop the phone.'
    'com.miui.home' = 'MIUI home screen|The phone''s launcher. Essential.'
    'com.sec.android.app.launcher' = 'One UI Home|Samsung''s launcher. Essential.'
}

$Script:PrefixRules = @(
    @('(?i)overlay', 'Resource overlay - changes colours / settings of another system app. Contains no running code.'),
    @('^com\.android\.providers\.', 'Android data storage (settings, media, downloads...). Essential.'),
    @('^com\.android\.', 'Android system component.'),
    @('^com\.google\.android\.', 'Google system component or app.'),
    @('^com\.google\.', 'Google app.'),
    @('^com\.tcl\.', 'TCL component.'),
    @('^com\.yandex\.tv\.', 'YaOS / Yandex TV component.'),
    @('^ru\.sberdevices\.', 'Salute TV / Sber devices component.'),
    @('^com\.(cvte|cultraview)\.', 'CVTE board component (no-name TV platform). Many are essential.'),
    @('^com\.mediatek\.', 'MediaTek chipset component (tuner, picture, sound, HDMI). Usually essential.'),
    @('^(com\.realtek|com\.rtk)\.', 'Realtek chipset component. Usually essential.'),
    @('^(com\.amlogic|com\.droidlogic)\.', 'Amlogic chipset component. Usually essential.'),
    @('^com\.mstar\.', 'MStar chipset component. Usually essential.'),
    @('^(com\.qualcomm|com\.qti|vendor\.qti)\.', 'Qualcomm chipset component. Usually essential.'),
    @('^com\.(samsung|sec)\.', 'Samsung component.'),
    @('^com\.(miui|xiaomi|mi)\.', 'Xiaomi component.'),
    @('^com\.(heytap|coloros|oplus|oppo|nearme|realme)\.', 'OPPO / Realme / OnePlus (ColorOS) component.'),
    @('^com\.(vivo|bbk|iqoo)\.', 'Vivo component.'),
    @('^com\.(transsion|transsnet|talpa|afmobi)\.', 'Tecno / Infinix / itel (Transsion) component.'),
    @('^com\.(huawei|hihonor|honor)\.', 'Huawei / Honor component.'),
    @('^com\.motorola\.', 'Motorola component.'),
    @('^com\.sony\.', 'Sony component.'),
    @('^org\.droidtv\.', 'Philips (TP Vision) TV component. Many are essential.'),
    @('^(com\.hisense|com\.jamdeo)\.', 'Hisense component.'),
    @('^com\.nvidia\.', 'NVIDIA SHIELD component.'),
    @('^com\.amazon\.', 'Amazon / Fire TV component or app.'),
    @('^(com\.skyworth|com\.coocaa)\.', 'Skyworth / Coocaa component.'),
    @('^com\.netflix\.', 'Netflix component.'),
    @('^com\.facebook\.', 'Facebook / Meta component.'),
    @('^com\.microsoft\.', 'Microsoft app.')
)

# ---------------------------------------------------------------------------
#  Useful apps this PC can download and install directly (no Play Store)
#  Src: 'fdroid' | 'github:owner/repo' | 'url:https://...' | 'kodi'
# ---------------------------------------------------------------------------
function New-InstallApp($cat, $pkg, $name, $info, $src, $alt = @(), $prefer = '', $post = '', $dev = 'tvs', $minSdk = 0) {
    return [pscustomobject]@{ Cat = $cat; Pkg = $pkg; Name = $name; Info = $info; Src = $src; Alt = @($alt); Prefer = $prefer; Post = $post; Dev = $dev; MinSdk = $minSdk }
}

$Script:InstallCatalog = @(
    # ----- TVs -----
    (New-InstallApp 'cat.launchers' 'com.spocky.projengmenu' 'Projectivy Launcher' 'Most popular ad-free home screen for Android TV / Google TV / Fire TV: app and channel rows, wallpapers, many layouts (some cosmetics are paid). Its Home-button service is the reliable way to replace stock home screens that cannot be disabled (Salute TV, Fire TV). From the developer''s GitHub.' 'github:spocky/miproja1'),
    (New-InstallApp 'cat.launchers' 'com.tvlauncher' 'TV Launcher' 'Open-source (GPL) minimal home screen with very low memory use: grid of favourite apps, app search, dark design, optional Home-key override. Good for slow TVs. From F-Droid.' 'fdroid'),
    (New-InstallApp 'cat.launchers' 'com.conreo.couchytv' 'Couchy Launcher' 'Open-source (GPL) one-screen home: carousel, grid or dock layout, app sections, status bar. No ads, no tracking, no network traffic by default. From F-Droid.' 'fdroid'),
    (New-InstallApp 'cat.launchers' 'com.odiousapps.mx3launcher' 'MX3 Launcher' 'Minimal home screen made for Google TV: a flat grid of apps. Brings itself back if the stock home screen takes over after standby. From F-Droid.' 'fdroid'),

    (New-InstallApp 'cat.vpn' 'com.happproxy' 'Happ - Proxy Utility' 'Proxy / VPN client on the Xray core (VLESS, VMess, Trojan, Shadowsocks and more) for TVs and phones. Covers most VPN / proxy subscriptions: import a subscription link from your provider or your own server. Official APK from the developer''s GitHub.' 'url:https://github.com/Happ-proxy/happ-android/releases/latest/download/Happ.apk' @() '' '' 'all'),
    (New-InstallApp 'cat.vpn' 'de.blinkt.openvpn' 'OpenVPN for Android' 'Open-source client for classic OpenVPN (.ovpn) configuration files - the one common protocol Happ does not handle. From F-Droid.' 'fdroid' @() '' '' 'all'),
    (New-InstallApp 'cat.adblock' 'com.celzero.bravedns' 'RethinkDNS (firewall + ad blocker)' 'Blocks ads and trackers for the whole phone with encrypted DNS and block-lists, and has a per-app firewall: cut off internet for system apps that cannot be removed but show ads (e.g. a stock gallery or file manager). No root. Open source, from F-Droid.' 'fdroid' @() '' '' 'phone'),

    (New-InstallApp 'cat.browsers' 'com.phlox.tvwebbrowser.gecko' 'TV Bro - Firefox engine (recommended)' 'Open-source browser built for TV remotes (on-screen cursor, tabs, bookmarks, voice search) using the Firefox (GeckoView) engine for the best site compatibility. Built-in ad and pop-up blocker, on by default, with EasyList / uBlock-style filter lists; also DNS-over-HTTPS and a kids profile. Updates itself from GitHub - no Play Store. Android 8+. From the developer''s GitHub.' 'github:truefedex/tv-bro' @() '(?i)geckoIncluded' 'tvbro' 'tvs' 26),
    (New-InstallApp 'cat.browsers' 'com.phlox.tvwebbrowser' 'TV Bro - light (Android WebView engine)' 'The same TV Bro and ad blocker, using the TV''s built-in Android WebView engine: much smaller and lighter, for weak or low-memory TVs. Can be installed next to the Firefox-engine version. From the developer''s GitHub.' 'github:truefedex/tv-bro' @() '(?i)geckoExcluded' 'tvbro'),
    (New-InstallApp 'cat.browsers' 'org.mozilla.fennec_fdroid' 'Fennec F-Droid (Firefox)' 'Firefox built by F-Droid with telemetry removed. Supports add-ons such as uBlock Origin. On a TV use it with an air-mouse or MATVT. From F-Droid (large download).' 'fdroid' @() '' '' 'all'),

    (New-InstallApp 'cat.media' 'com.teamsmart.videomanager.tv' 'SmartTube' 'Unofficial YouTube client for TVs: no ads, SponsorBlock, 4K / HDR, no Google services needed. Not approved by YouTube. Official stable build from the developer''s GitHub.' 'url:https://github.com/yuliskov/SmartTube/releases/download/latest/smarttube_stable.apk' @('com.liskovsoft.smarttubetv.beta', 'com.liskovsoft.smarttubetv', 'app.smarttube.fdroid')),
    (New-InstallApp 'cat.media' 'com.fgl27.twitch' 'SmartTV Client for Twitch' 'Unofficial Twitch client built for TV remotes: live streams, VODs and clips with chat, multistream, picture-in-picture, BetterTTV / FrankerFaceZ / 7TV emotes. From the developer''s GitHub. Uninstall a Play Store copy first.' 'github:fgl27/SmartTwitchTV'),
    (New-InstallApp 'cat.media' 'org.schabi.newpipe' 'NewPipe' 'Ad-free YouTube client for phones: background play, pop-up player, downloads, subscriptions without a Google account. Open source, from F-Droid.' 'fdroid' @() '' '' 'phone'),
    (New-InstallApp 'cat.media' 'org.videolan.vlc' 'VLC' 'Free, open-source player for nearly any video / audio file. No ads, no tracking. From F-Droid.' 'fdroid' @() '' '' 'all'),
    (New-InstallApp 'cat.media' 'org.xbmc.kodi' 'Kodi' 'Free, open-source media centre for your own library. Only use add-ons from the official Kodi repository. From the official Kodi mirrors.' 'kodi'),
    (New-InstallApp 'cat.media' 'org.jellyfin.androidtv' 'Jellyfin for Android TV' 'Client for your own Jellyfin media server. From the developer''s GitHub.' 'github:jellyfin/jellyfin-androidtv'),

    (New-InstallApp 'cat.games' 'com.limelight' 'Moonlight Game Streaming' 'Streams games or your whole desktop from your PC with low latency, up to 4K HDR, using the free Sunshine host. Open source, from F-Droid.' 'fdroid' @() '' '' 'all'),
    (New-InstallApp 'cat.games' 'com.retroarch' 'RetroArch' 'All-in-one emulator front-end for retro consoles with gamepad support. You provide your own game files. From F-Droid.' 'fdroid' @() '' '' 'all'),
    (New-InstallApp 'cat.games' 'org.ppsspp.ppsspp' 'PPSSPP' 'PlayStation Portable emulator with HD upscaling. You provide your own game files. From F-Droid.' 'fdroid' @() '' '' 'all'),

    (New-InstallApp 'cat.replace' 'org.fossify.gallery' 'Fossify Gallery' 'Ad-free open-source gallery with photo editor, recycle bin and support for most formats - replaces stock galleries that show ads. From F-Droid.' 'fdroid' @() '' '' 'phone'),
    (New-InstallApp 'cat.replace' 'org.fossify.filemanager' 'Fossify File Manager' 'Ad-free open-source file manager - replaces stock file managers with ads and "recommendations". From F-Droid.' 'fdroid' @() '' '' 'phone'),
    (New-InstallApp 'cat.replace' 'org.fossify.musicplayer' 'Fossify Music Player' 'Ad-free open-source music player. From F-Droid.' 'fdroid' @() '' '' 'phone'),
    (New-InstallApp 'cat.replace' 'helium314.keyboard' 'HeliBoard' 'Private open-source keyboard with no network access - replaces ad-filled preinstalled keyboards. From F-Droid.' 'fdroid' @() '' '' 'phone'),

    (New-InstallApp 'cat.tools' 'io.github.virresh.matvt' 'MATVT (mouse pointer for the remote)' 'Adds a mouse pointer moved with the remote''s arrow keys, for touch-only apps and websites. ATools gives it the overlay permission and switches its service on in the safe order. The Info button shows / hides the pointer. From the developer''s GitHub.' 'github:virresh/matvt' @() '(?i)^(?!.*phone).*$' 'matvt'),
    (New-InstallApp 'cat.tools' 'org.futo.voiceinput' 'FUTO Voice Input (offline speech-to-text)' 'Turns speech into text on the device itself with OpenAI''s Whisper model - nothing is sent to Google. Can replace Google''s speech recognizer for apps like SmartTube, which helps when Google voice search fails (for example with Google TV Home disabled). Experimental on TVs: some TVs only pass the remote''s microphone to Google''s own app. About 70 MB. From FUTO''s official F-Droid repository.' 'fdrepo:https://app.futo.org/fdroid/repo' @() '' 'futo' 'all'),
    (New-InstallApp 'cat.tools' 'org.fdroid.fdroid' 'F-Droid' 'Store for free and open-source apps; keeps the F-Droid apps installed here up to date. Official APK from f-droid.org.' 'url:https://f-droid.org/F-Droid.apk' @() '' '' 'all'),
    (New-InstallApp 'cat.tools' 'com.aurora.store' 'Aurora Store' 'Open-source client for Google Play apps that works without a Google account. From F-Droid.' 'fdroid' @() '' '' 'all'),
    (New-InstallApp 'cat.tools' 'org.localsend.localsend_app' 'LocalSend' 'Send files between phones and computers over Wi-Fi, no internet or account needed - replaces ad-filled sharing apps. From F-Droid.' 'fdroid' @() '' '' 'phone'),
    (New-InstallApp 'cat.tools' 'app.organicmaps' 'Organic Maps' 'Offline maps and navigation without ads or tracking. From F-Droid.' 'fdroid' @() '' '' 'phone'),
    (New-InstallApp 'cat.tools' 'com.neilturner.aerialviews' 'Aerial Views' 'Open-source screensaver with aerial videos and clock / weather overlays. From the developer''s GitHub.' 'github:theothernt/AerialViews'),
    (New-InstallApp 'cat.tools' 'io.github.sds100.keymapper' 'Key Mapper' 'Remap remote / phone buttons to any app or action. From F-Droid.' 'fdroid' @() '' '' 'all'),
    (New-InstallApp 'cat.tools' 'me.zhanghai.android.files' 'Material Files' 'Open-source file manager (USB drives, network shares, APK install). From F-Droid.' 'fdroid' @() '' '' 'all')
)
function Get-InstallCatalog { return @($Script:InstallCatalog | Where-Object { Match-Dev $_.Dev }) }

function Get-KnownInfo([string]$p) {
    $a = $Script:Catalog | Where-Object { $_.Pkg -eq $p -and (Match-Dev $_.Dev) } | Select-Object -First 1
    if ($a) { return [pscustomobject]@{ Name = $a.Name; Desc = $a.Info; Flag = 'ADWARE' } }
    $f = Match-Family $p
    if ($f) { return [pscustomobject]@{ Name = $f.Name; Desc = $f.Info; Flag = 'ADWARE' } }
    $i = $Script:InstallCatalog | Where-Object { $_.Pkg -eq $p -or $_.Alt -contains $p } | Select-Object -First 1
    if ($i) { return [pscustomobject]@{ Name = $i.Name; Desc = $i.Info; Flag = '' } }
    $flag = ''
    if (Is-Protected $p) { $flag = 'ESSENTIAL' }
    if ($Script:KB.ContainsKey($p)) {
        $parts = $Script:KB[$p] -split '\|', 2
        return [pscustomobject]@{ Name = $parts[0]; Desc = $parts[1]; Flag = $flag }
    }
    $u = Get-UadInfo $p
    if ($u) {
        if ($u.Removal -eq 'Unsafe') { $flag = 'ESSENTIAL' }
        return [pscustomobject]@{ Name = ''; Desc = ('[UAD: ' + $u.Removal + '] ' + $u.Short); Flag = $flag }
    }
    foreach ($r in $Script:PrefixRules) {
        if ($p -match $r[0]) { return [pscustomobject]@{ Name = ''; Desc = $r[1]; Flag = $flag } }
    }
    return [pscustomobject]@{ Name = ''; Desc = ''; Flag = $flag }
}


# ---------------------------------------------------------------------------
#  Community debloat list - Universal Android Debloater (UAD-ng)
#  Thousands of packages from Google, AOSP, phone / TV makers and carriers,
#  each with a description and a safety level:
#    Recommended (safe) / Advanced / Expert / Unsafe (never touch)
#  Downloaded once a week; ATools works without it if offline.
# ---------------------------------------------------------------------------
$Script:Uad = $null
$Script:UadFile = Join-Path $Script:Root 'uad_lists.json'
$Script:UadUrl = 'https://raw.githubusercontent.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/main/resources/assets/uad_lists.json'

function Add-UadEntry($map, [string]$id, $e) {
    if (-not $id) { return }
    $desc = ''
    $rem = ''
    $list = ''
    try { $desc = [string]$e['description']; $rem = [string]$e['removal']; $list = [string]$e['list'] } catch { }
    $short = ($desc -replace '\s+', ' ').Trim()
    if ($short.Length -gt 280) { $short = $short.Substring(0, 277) + '...' }
    $map[$id] = [pscustomobject]@{ List = $list; Removal = $rem; Short = $short }
}

function Load-Uad {
    if ($Script:Uad -ne $null) { return ($Script:Uad.Count -gt 0) }
    $fresh = $false
    if (Test-Path $Script:UadFile) { $fresh = ((Get-Item $Script:UadFile).LastWriteTime -gt (Get-Date).AddDays(-7)) }
    if (-not $fresh) {
        Info (T 'uad.loading')
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            $tmp = $Script:UadFile + '.tmp'
            $wc = New-Object System.Net.WebClient
            $wc.Headers.Add('User-Agent', 'ATools')
            $wc.DownloadFile($Script:UadUrl, $tmp)
            if ((Get-Item $tmp).Length -gt 100000) { Move-Item -Path $tmp -Destination $Script:UadFile -Force }
            else { Remove-Item $tmp -Force -ErrorAction SilentlyContinue }
        } catch {
            Warn (T 'uad.failed')
        }
    }
    $map = @{}
    if (Test-Path $Script:UadFile) {
        try {
            Add-Type -AssemblyName System.Web.Extensions
            $ser = New-Object System.Web.Script.Serialization.JavaScriptSerializer
            $ser.MaxJsonLength = [int]::MaxValue
            $obj = $ser.DeserializeObject([System.IO.File]::ReadAllText($Script:UadFile, [System.Text.Encoding]::UTF8))
            if ($obj -is [System.Collections.IDictionary]) {
                foreach ($k in $obj.Keys) { Add-UadEntry $map $k $obj[$k] }
            } else {
                foreach ($e in $obj) { try { Add-UadEntry $map ([string]$e['id']) $e } catch { } }
            }
        } catch {
            Warn ((T 'uad.failed') + ' ' + $_.Exception.Message)
        }
    }
    foreach ($k in $map.Keys) { if ($map[$k].Removal -eq 'Unsafe') { [void]$Script:DynProtected.Add($k) } }
    $Script:Uad = $map
    if ($map.Count -gt 0) { Info (T 'uad.count' @($map.Count)) }
    return ($map.Count -gt 0)
}

function Get-UadInfo([string]$p) {
    if ($Script:Uad -ne $null -and $Script:Uad.ContainsKey($p)) { return $Script:Uad[$p] }
    return $null
}

# On YaOS / Salute TV the community list may not know which vendor parts are essential
function Skip-UadSuggestion([string]$p) {
    if ($Script:DevType -eq 'yaos' -and $p -match '^(com|ru)\.yandex\.|^com\.(cvte|cultraview)\.') { return $true }
    if ($Script:DevType -eq 'salute' -and $p -match '^ru\.sberdevices\.') { return $true }
    return $false
}


# ---------------------------------------------------------------------------
#  Package lists and states
# ---------------------------------------------------------------------------
function Get-PkgSet([string]$flags) {
    $set = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($l in (Split-Lines (Sh "pm list packages $flags" 60))) {
        $l = $l.Trim()
        if ($l -like 'package:*') { [void]$set.Add($l.Substring(8)) }
    }
    return ,$set
}

function Get-PackageStates {
    return @{
        Installed = (Get-PkgSet '--user 0')
        Disabled  = (Get-PkgSet '-d --user 0')
        All       = (Get-PkgSet '-u --user 0')
        System    = (Get-PkgSet '-s -u --user 0')
    }
}

function Get-State($states, [string]$pkg) {
    if ($states.Installed.Contains($pkg)) {
        if ($states.Disabled.Contains($pkg)) { return 'disabled' }
        return 'enabled'
    }
    if ($states.All.Contains($pkg)) { return 'removed' }
    return 'absent'
}

function Get-StateText([string]$s) { return (T ('state.' + $s)) }

# Version, installer and flags of every package (one call)
function Get-PackageDetails {
    $out = Sh "dumpsys package packages | grep -E '^  Package \[|versionName=|installerPackageName=|pkgFlags=|firstInstallTime=|TV_INPUT_HARDWARE|TV_INPUT_BUTTON|CONNECT_INPUT'" 180
    $d = @{}
    $cur = $null
    foreach ($l in (Split-Lines $out)) {
        if ($l -match '^\s{2}Package \[([^\]]+)\]') {
            $p = $Matches[1]
            $curName = $p
            if ($d.ContainsKey($p)) { $cur = $null }
            else { $cur = [pscustomobject]@{ Version = ''; Installer = ''; System = $false; Updated = $false; First = '' }; $d[$p] = $cur }
            continue
        }
        if ($cur -eq $null) { continue }
        if ($l -match 'versionName=(\S*)') { if (-not $cur.Version) { $cur.Version = $Matches[1] } }
        elseif ($l -match 'installerPackageName=(\S*)') { if (-not $cur.Installer) { $cur.Installer = $Matches[1] } }
        elseif ($l -match 'pkgFlags=\[([^\]]*)\]') {
            $f = $Matches[1]; $cur.System = ($f -match '\bSYSTEM\b'); $cur.Updated = ($f -match 'UPDATED_SYSTEM_APP')
            if ($f -match '\bPERSISTENT\b') { [void]$Script:DynProtected.Add($curName) }
        }
        elseif ($l -match 'TV_INPUT_HARDWARE|TV_INPUT_BUTTON|CONNECT_INPUT') { [void]$Script:DynProtected.Add($curName) }
        elseif ($l -match 'firstInstallTime=(.+)$') { if (-not $cur.First) { $cur.First = $Matches[1].Trim() } }
    }
    return $d
}

function Get-SourceText($det) {
    if ($det -eq $null) { return '' }
    switch -regex ($det.Installer) {
        '^com\.android\.vending$' { return 'Play' }
        '^org\.fdroid\.' { return 'F-Droid' }
        '^com\.aurora\.store$' { return 'Aurora' }
        '^com\.amazon\.venezia$' { return 'Amazon' }
        'packageinstaller' { return 'APK' }
    }
    if ($det.System) { return (T 'src.preinstalled') }
    if (-not $det.Installer -or $det.Installer -eq 'null') { return 'ADB/APK' }
    return $det.Installer
}

# Robust "is it installed" check: expected package, alternative names and learned aliases
function Test-AppInstalled($app, $set = $null) {
    if ($set -eq $null) { $set = Get-PkgSet '--user 0' }
    if ($set.Contains($app.Pkg)) { return $app.Pkg }
    foreach ($a in $app.Alt) { if ($a -and $set.Contains($a)) { return $a } }
    $cfg = Load-Config
    if ($cfg.Aliases.ContainsKey($app.Pkg) -and $set.Contains($cfg.Aliases[$app.Pkg])) {
        $t = $cfg.Aliases[$app.Pkg]
        # an alias that is another catalog app of its own (e.g. TV Bro light vs Firefox engine) does not count
        if (-not ($Script:InstallCatalog | Where-Object { $_.Pkg -eq $t -and $_.Pkg -ne $app.Pkg })) { return $t }
    }
    return $null
}

function Test-Installed([string]$pkg) {
    return (Get-PkgSet '--user 0').Contains($pkg)
}

# ---------------------------------------------------------------------------
#  Change log (everything can be undone)
# ---------------------------------------------------------------------------
function Log-Change([string]$type, [string]$target, [string]$old, [string]$new, [string]$result) {
    $row = [pscustomobject]@{
        Id = [guid]::NewGuid().ToString(); Time = (Get-Date -Format 's'); Device = $Script:DeviceId
        Type = $type; Target = $target; Old = $old; New = $new; Result = $result
    }
    $Script:ChangedThisSession = $true
    try { $row | Export-Csv -Path $Script:LogFile -Append -NoTypeInformation -Encoding UTF8 } catch { Warn (T 'log.fail') }
}

# ---------------------------------------------------------------------------
#  Home screen helpers
# ---------------------------------------------------------------------------
function Get-HomePackage {
    $o = Sh 'cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME' 20
    $last = Split-Lines $o | Where-Object { $_ -match '^[\w\.]+/' } | Select-Object -Last 1
    if ($last) { return (($last.Trim()) -split '/')[0] }
    return $null
}

function Get-HomeComponents {
    $o = Sh 'cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME' 20
    return @(Split-Lines $o | ForEach-Object { $_.Trim() } | Where-Object { $_ -match '^[\w\.]+/[\w\.\$]+$' })
}

function Confirm-NotHome([string]$pkg) {
    $homePkg = Get-HomePackage
    if ($homePkg -and $homePkg -eq $pkg) {
        Warn (T 'home.iscurrent')
        return (Ask-YesNo (T 'continue.anyway') $false)
    }
    return $true
}

# ---------------------------------------------------------------------------
#  App actions
# ---------------------------------------------------------------------------
function Confirm-NotProtected([string]$pkg) {
    if (Is-Protected $pkg) {
        Warn (T 'list.essential')
        return (Ask-YesNo (T 'continue.anyway') $false)
    }
    return $true
}

function Disable-App([string]$pkg, [bool]$isSys) {
    if (-not (Confirm-NotProtected $pkg)) { return $false }
    if (-not (Confirm-NotHome $pkg)) { return $false }
    [void](Sh "am force-stop $pkg")
    $o = Sh "pm disable-user --user 0 $pkg"
    if ($o -match 'disabled-user') {
        Ok (T 'app.disabled')
        Log-Change 'disable' $pkg 'enabled' 'disabled-user' 'ok'
        return $true
    }
    Err ((T 'tv.refused') + ' ' + ($o.Trim() -replace "`n", ' '))
    if ($isSys -and (Ask-YesNo (T 'app.tryremove') $true)) { return (Remove-App $pkg $true $true) }
    return $false
}

function Enable-App([string]$pkg) {
    $o = Sh "pm enable --user 0 $pkg"
    if ($o -notmatch 'enabled') { $o = Sh "pm enable $pkg" }
    if ($o -match 'new state: enabled|new state: default') {
        Ok (T 'app.enabled')
        Log-Change 'enable' $pkg 'disabled' 'enabled' 'ok'
        return $true
    }
    Err ((T 'tv.refused') + ' ' + ($o.Trim() -replace "`n", ' '))
    return $false
}

function Remove-App([string]$pkg, [bool]$isSys, [bool]$checked = $false) {
    if (-not $isSys) { return (Uninstall-App $pkg) }
    if (-not $checked -and -not (Confirm-NotProtected $pkg)) { return $false }
    if (-not $checked -and -not (Confirm-NotHome $pkg)) { return $false }
    [void](Sh "am force-stop $pkg")
    $o = Sh "pm uninstall -k --user 0 $pkg"
    if ($o -match 'Success') {
        Ok (T 'app.removed')
        Log-Change 'remove' $pkg 'installed' 'removed-for-user' 'ok'
        return $true
    }
    Err ((T 'tv.refused') + ' ' + ($o.Trim() -replace "`n", ' '))
    return $false
}

function Restore-App([string]$pkg) {
    $o = Sh "cmd package install-existing --user 0 $pkg"
    if ($o -notmatch '(?i)installed for user|success') { $o = Sh "pm install-existing $pkg" }
    if ($o -match '(?i)installed for user|success') { Ok (T 'app.restored'); Log-Change 'install' $pkg 'removed' 'installed' 'ok'; return $true }
    Err ((T 'tv.refused') + ' ' + ($o.Trim() -replace "`n", ' '))
    return $false
}

function Uninstall-App([string]$pkg) {
    if (-not (Confirm-NotProtected $pkg)) { return $false }
    if (-not (Confirm-NotHome $pkg)) { return $false }
    if (Ask-YesNo (T 'app.backupapk') $false) { [void](Backup-Apk $pkg) }
    [void](Sh "am force-stop $pkg")
    $r = Adb @('uninstall', $pkg) 120
    if ($r.Out -match 'Success') {
        Ok (T 'app.uninstalled')
        Log-Change 'remove' $pkg 'installed' 'uninstalled' 'ok'
        return $true
    }
    Err ((T 'tv.refused') + ' ' + ($r.Out.Trim() -replace "`n", ' '))
    return $false
}

function Start-TvApp([string]$pkg) {
    $o = Sh "monkey -p $pkg -c android.intent.category.LEANBACK_LAUNCHER 1"
    if ($o -match '(?i)no activities|aborted') { $o = Sh "monkey -p $pkg -c android.intent.category.LAUNCHER 1" }
    if ($o -match '(?i)no activities|aborted') { Warn (T 'app.nolaunch') } else { Ok (T 'app.opened') }
}

function Show-AppCard($a, [string]$state, [int]$idx, [int]$total) {
    Write-Host ''
    Write-Host ('  ' + ('-' * 70)) -ForegroundColor DarkGray
    Write-Host ('  [{0}/{1}]  {2}' -f $idx, $total, $a.Name) -ForegroundColor White
    Write-Host ('        {0} : {1}' -f (T 'lbl.package'), $a.Pkg) -ForegroundColor DarkGray
    $rc = 'Green'
    if ($a.Risk -ne 'Low') { $rc = 'Yellow' }
    Write-Host ('        {0} : {1}' -f (T 'lbl.type'), $a.Cat) -ForegroundColor Gray
    Write-Host ('        {0} : {1}    {2}: {3}' -f (T 'lbl.risk'), $a.Risk, (T 'lbl.state'), (Get-StateText $state)) -ForegroundColor $rc
    Write-Wrapped ((T 'lbl.whatitis') + ' ' + $a.Info) 'Gray' 8
    if ($a.Lose) { Write-Wrapped ((T 'lbl.youlose') + ' ' + $a.Lose) 'DarkYellow' 8 }
    if ($a.Repl) { Write-Wrapped ((T 'lbl.repl') + ' ' + $a.Repl) 'Green' 8 }
}

# ---------------------------------------------------------------------------
#  Backup
# ---------------------------------------------------------------------------
# backups\<Brand Model> (<serial>)\<yyyy-MM-dd HH-mm-ss>\
function Get-DeviceFolderName {
    $tag = [string]$Script:DeviceId
    if (-not $tag -or $tag -match '[|/:\\]' -or $tag.Length -gt 24) {
        # no usable serial number: use a short fingerprint of the device identity instead
        $sha = [System.Security.Cryptography.SHA1]::Create()
        $bytes = $sha.ComputeHash([System.Text.Encoding]::UTF8.GetBytes([string]$Script:DeviceId))
        $tag = (($bytes[0..3] | ForEach-Object { $_.ToString('x2') }) -join '')
    }
    $model = $Script:Model
    if (-not $model) { $model = 'Device' }
    return ((('{0} ({1})' -f $model, $tag) -replace '[\\/:*?"<>|]', '_').Trim())
}

function Write-BackupInfo([string]$dir) {
    $info = [ordered]@{
        Created = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'); DeviceId = $Script:DeviceId; Model = $Script:Model
        Android = $Script:AndroidVer; DeviceType = $Script:DevType; Connection = $Script:Serial; Tool = 'ATools'
    }
    try { ($info | ConvertTo-Json) | Set-Content -Path (Join-Path $dir 'backup-info.json') -Encoding UTF8 } catch { }
}

function Ensure-BackupDir {
    if (-not $Script:CurrentBackup) {
        $devDir = Join-Path $Script:BackupRoot (Get-DeviceFolderName)
        $Script:CurrentBackup = Ensure-Dir (Join-Path $devDir (Get-Date -Format 'yyyy-MM-dd HH-mm-ss'))
        Write-BackupInfo $Script:CurrentBackup
    }
    return $Script:CurrentBackup
}

# All backups (new device folders and older flat ones), newest first; Mine = made from the connected device
function Get-BackupList {
    $res = @()
    if (-not (Test-Path $Script:BackupRoot)) { return ,$res }
    $rootFull = (Resolve-Path -LiteralPath $Script:BackupRoot).ProviderPath.TrimEnd('\')
    foreach ($d in @(Get-ChildItem -Path $Script:BackupRoot -Recurse -Directory -ErrorAction SilentlyContinue | Where-Object { Test-Path (Join-Path $_.FullName 'packages-enabled.txt') })) {
        $id = ''
        $model = ''
        $created = $d.CreationTime
        $jf = Join-Path $d.FullName 'backup-info.json'
        if (Test-Path $jf) {
            try {
                $j = Get-Content -Path $jf -Raw -Encoding UTF8 | ConvertFrom-Json
                $id = [string]$j.DeviceId
                $model = [string]$j.Model
                $created = [datetime]::ParseExact([string]$j.Created, 'yyyy-MM-dd HH:mm:ss', [System.Globalization.CultureInfo]::InvariantCulture)
            } catch { }
        } else {
            $pf = Join-Path $d.FullName 'device-properties.txt'
            if (Test-Path $pf) {
                $props = Get-Content -Path $pf -Raw -Encoding UTF8
                if ($props -match '\[ro\.serialno\]: \[([^\]]*)\]') { $id = $Matches[1] }
                if ($props -match '\[ro\.product\.model\]: \[([^\]]*)\]') { $model = $Matches[1] }
            }
        }
        if (-not $model) {
            if ($d.Parent.FullName.TrimEnd('\') -eq $rootFull) { $model = $d.Name } else { $model = $d.Parent.Name }
        }
        $mine = ($id -and $Script:DeviceId -and ($id -eq $Script:DeviceId -or $Script:DeviceId -like ('*' + $id + '*')))
        $res += [pscustomobject]@{ Path = $d.FullName; DeviceId = $id; Model = $model; Created = $created; Mine = [bool]$mine }
    }
    return ,@($res | Sort-Object Created -Descending)
}

function Backup-Apk([string]$pkg) {
    $dir = Ensure-BackupDir
    $dest = Ensure-Dir (Join-Path $dir ('apks\' + $pkg))
    $paths = @(Split-Lines (Sh "pm path $pkg") | ForEach-Object { $_.Trim() } | Where-Object { $_ -like 'package:*' } | ForEach-Object { $_.Substring(8) })
    $n = 0
    foreach ($p in $paths) {
        $r = Adb @('pull', $p, $dest) 300
        if ($r.Out -match 'pulled') { $n++ }
    }
    if ($n -gt 0) { Ok (T 'backup.apkok' @($n, $pkg)) } else { Warn (T 'backup.apkfail' @($pkg)) }
    return $n
}

function Invoke-Backup {
    if (-not (Ensure-Connected)) { return }
    Head (T 'backup.title')
    Write-Wrapped (T 'backup.explain')
    $Script:CurrentBackup = $null
    $dir = Ensure-BackupDir
    $items = [ordered]@{
        'device-properties.txt'       = 'getprop'
        'packages-all-with-paths.txt' = 'pm list packages -f -u --user 0'
        'packages-enabled.txt'        = 'pm list packages -e --user 0'
        'packages-disabled.txt'       = 'pm list packages -d --user 0'
        'packages-installed.txt'      = 'pm list packages --user 0'
        'packages-system.txt'         = 'pm list packages -s --user 0'
        'packages-third-party.txt'    = 'pm list packages -3 --user 0'
        'settings-global.txt'         = 'settings list global'
        'settings-secure.txt'         = 'settings list secure'
        'settings-system.txt'         = 'settings list system'
    }
    foreach ($k in $items.Keys) {
        try { Sh $items[$k] | Set-Content -Path (Join-Path $dir $k) -Encoding UTF8; Info (T 'backup.saved' @($k)) } catch { Warn $k }
    }
    if (Ask-YesNo (T 'backup.askapk') $false) {
        foreach ($p in (Get-PkgSet '-3 --user 0')) { [void](Backup-Apk $p) }
    }
    Ok (T 'backup.done' @($dir))
}


# ---------------------------------------------------------------------------
#  Adware / malware / bloatware scan
# ---------------------------------------------------------------------------
function Get-SecurityFindings($st, $det) {
    $f = New-Object System.Collections.ArrayList
    $okInstallers = @('com.android.vending', 'org.fdroid.fdroid', 'org.fdroid.basic', 'com.aurora.store', 'com.amazon.venezia')
    $known = @($Script:InstallCatalog | ForEach-Object { $_.Pkg; $_.Alt })

    # 1. Apps pretending to be system components
    foreach ($p in $det.Keys) {
        $d = $det[$p]
        if (-not $d.System -and $p -match '^(com\.android\.|com\.google\.android\.|android\.)' -and $d.Installer -ne 'com.android.vending') {
            [void]$f.Add([pscustomobject]@{ Sev = 3; Pkg = $p; Text = (T 'sec.fakesys' @($p)) })
        }
    }
    # 2. Accessibility services (can read the screen and press buttons)
    $acc = (Sh 'settings get secure enabled_accessibility_services').Trim()
    if ($acc -and $acc -ne 'null') {
        foreach ($c in ($acc -split ':')) {
            $p = ($c -split '/')[0]
            if (-not $p) { continue }
            $sev = 2
            if ($known -contains $p -or ($det.ContainsKey($p) -and $det[$p].System)) { $sev = 1 }
            [void]$f.Add([pscustomobject]@{ Sev = $sev; Pkg = $p; Text = (T 'sec.access' @($p)) })
        }
    }
    # 3. Notification access
    $nl = (Sh 'settings get secure enabled_notification_listeners').Trim()
    if ($nl -and $nl -ne 'null') {
        foreach ($c in ($nl -split ':')) {
            $p = ($c -split '/')[0]
            if ($p -and -not ($det.ContainsKey($p) -and $det[$p].System)) { [void]$f.Add([pscustomobject]@{ Sev = 1; Pkg = $p; Text = (T 'sec.notif' @($p)) }) }
        }
    }
    # 4. Device administrators
    $dp = Sh 'dumpsys device_policy'
    foreach ($m in [regex]::Matches($dp, 'ComponentInfo\{([^/}]+)/')) {
        $p = $m.Groups[1].Value
        if (-not ($det.ContainsKey($p) -and $det[$p].System)) { [void]$f.Add([pscustomobject]@{ Sev = 2; Pkg = $p; Text = (T 'sec.admin' @($p)) }) }
    }
    # 5. Draw over other apps (pop-up ads) / install other apps
    foreach ($op in @(@('SYSTEM_ALERT_WINDOW', 'sec.overlay'), @('REQUEST_INSTALL_PACKAGES', 'sec.installer'))) {
        foreach ($l in (Split-Lines (Sh ('appops query-op ' + $op[0] + ' allow')))) {
            $p = $l.Trim()
            if ((Is-PackageName $p) -and $det.ContainsKey($p) -and -not $det[$p].System -and $known -notcontains $p) {
                [void]$f.Add([pscustomobject]@{ Sev = 1; Pkg = $p; Text = (T $op[1] @($p)) })
            }
        }
    }
    # 6. Apps from outside an app store
    $side = @($det.Keys | Where-Object { -not $det[$_].System -and $okInstallers -notcontains $det[$_].Installer -and $known -notcontains $_ } | Sort-Object)
    foreach ($p in $side) { [void]$f.Add([pscustomobject]@{ Sev = 1; Pkg = $p; Text = (T 'sec.sideload' @($p)) }) }
    # 7. Known TV-box system malware (Android.Vo1d) and root
    $vo = Sh 'ls /system/xbin/vo1d /system/xbin/wd /system/bin/debuggerd_real 2>/dev/null'
    if ($vo -match 'vo1d|/wd|debuggerd_real') { [void]$f.Add([pscustomobject]@{ Sev = 3; Pkg = ''; Text = (T 'sec.vo1d') }) }
    $su = Sh 'which su 2>/dev/null'
    if ($su -match '/su') { [void]$f.Add([pscustomobject]@{ Sev = 1; Pkg = ''; Text = (T 'sec.root') }) }
    return $f
}

function Invoke-AppScan {
    if (-not (Ensure-Connected)) { return }
    Head (T 'scan.title')
    Info (T 'scan.reading')
    $st = Get-PackageStates
    if ($st.All.Count -eq 0) { Err (T 'scan.noread'); return }
    $det = Get-PackageDetails

    $hits = New-Object System.Collections.ArrayList
    $seen = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($a in $Script:Catalog) {
        if (-not (Match-Dev $a.Dev)) { continue }
        $s = Get-State $st $a.Pkg
        if ($s -ne 'absent') { [void]$hits.Add([pscustomobject]@{ App = $a; State = $s }); [void]$seen.Add($a.Pkg) }
    }
    $sus = @()
    foreach ($p in $st.All) {
        if ($seen.Contains($p)) { continue }
        $fam = Match-Family $p
        if ($fam -and -not (Is-Protected $p)) {
            [void]$hits.Add([pscustomobject]@{ App = (New-App $p ($fam.Name + ': ' + $p) $fam.Cat $fam.Risk $fam.Info $fam.Lose); State = (Get-State $st $p) })
            [void]$seen.Add($p)
            continue
        }
        if ($p -match $Script:SuspiciousRegex -and -not (Is-Protected $p)) { $sus += $p }
    }

    # Community debloat list (Universal Android Debloater)
    $uadRec = New-Object System.Collections.ArrayList
    $uadAdv = New-Object System.Collections.ArrayList
    if (Load-Uad) {
        foreach ($p in ($st.Installed | Sort-Object)) {
            if ($seen.Contains($p) -or $st.Disabled.Contains($p) -or (Is-Protected $p) -or (Skip-UadSuggestion $p)) { continue }
            $u = Get-UadInfo $p
            if ($u -eq $null) { continue }
            $card = New-App $p $p ((T 'scan.uadcat') + ': ' + $u.List) 'Low' $u.Short ''
            if ($u.Removal -eq 'Recommended') { [void]$uadRec.Add([pscustomobject]@{ App = $card; State = 'enabled' }) }
            elseif ($u.Removal -eq 'Advanced') { $card.Risk = 'Medium'; [void]$uadAdv.Add([pscustomobject]@{ App = $card; State = 'enabled' }) }
        }
        $sus = @($sus | Where-Object { -not (Get-UadInfo $_) })
    }

    Info (T 'scan.checksec')
    $sec = Get-SecurityFindings $st $det

    Info (T 'scan.summary' @($st.All.Count, $hits.Count, $sec.Count, $sus.Count))
    if ($uadRec.Count + $uadAdv.Count -gt 0) { Info (T 'scan.uadsum' @($uadRec.Count, $uadAdv.Count)) }
    Write-Host ''
    foreach ($h in $hits) {
        $c = 'White'
        if ($h.State -ne 'enabled') { $c = 'DarkGray' }
        Say ('    - {0,-46} {1}' -f $h.App.Name, (Get-StateText $h.State)) $c
    }
    if ($sec.Count -gt 0) {
        Write-Host ''
        Say ('  ' + (T 'scan.sechead')) 'Cyan'
        $sevCol = @{ 3 = 'Red'; 2 = 'Yellow'; 1 = 'Gray' }
        foreach ($x in ($sec | Sort-Object Sev -Descending)) { Write-Wrapped ('- ' + $x.Text) $sevCol[$x.Sev] 4 }
    }

    try {
        $rep = Join-Path (Ensure-Dir $Script:ReportRoot) ('scan_' + (Get-Stamp) + '.txt')
        $lines = @("Scan of $($Script:Model) ($($Script:DevType)) - $(Get-Date)", '', '[Known adware / bloatware]')
        $lines += @($hits | ForEach-Object { '  {0}  [{1}]  {2}' -f $_.App.Pkg, $_.State, $_.App.Name })
        $lines += @('', '[Community list - Recommended]')
        $lines += @($uadRec | ForEach-Object { '  {0}  {1}' -f $_.App.Pkg, $_.App.Info })
        $lines += @('', '[Community list - Advanced]')
        $lines += @($uadAdv | ForEach-Object { '  {0}  {1}' -f $_.App.Pkg, $_.App.Info })
        $lines += @('', '[Security checks]')
        $lines += @($sec | ForEach-Object { '  ' + $_.Text })
        $lines += @('', '[Unrecognised, suspicious-sounding names]')
        $lines += @($sus | ForEach-Object { '  ' + $_ })
        $lines | Set-Content -Path $rep -Encoding UTF8
        Info (T 'report.saved' @($rep))
    } catch { }

    # Review queue: active known apps, then security findings about apps, then suspicious names
    $queue = New-Object System.Collections.ArrayList
    foreach ($h in $hits) { if ($h.State -eq 'enabled') { [void]$queue.Add($h) } }
    foreach ($x in ($sec | Where-Object { $_.Pkg -and $_.Sev -ge 2 })) {
        if ($seen.Contains($x.Pkg)) { continue }
        if ((Get-State $st $x.Pkg) -ne 'enabled') { continue }
        $ki = Get-KnownInfo $x.Pkg
        $nm = $x.Pkg
        if ($ki.Name) { $nm = $ki.Name + ' (' + $x.Pkg + ')' }
        [void]$queue.Add([pscustomobject]@{ App = (New-App $x.Pkg $nm (T 'scan.secfinding') 'Unknown' $x.Text ''); State = 'enabled' })
        [void]$seen.Add($x.Pkg)
    }
    foreach ($p in $sus) {
        if ((Get-State $st $p) -ne 'enabled') { continue }
        [void]$queue.Add([pscustomobject]@{ App = (New-App $p $p (T 'scan.unrecognised') 'Unknown' (T 'scan.unrec.info') (T 'scan.unrec.lose')); State = 'enabled' })
    }
    $anything = $false
    $stop = $false
    if ($queue.Count -gt 0) {
        $anything = $true
        Write-Host ''
        if (Ask-YesNo (T 'scan.review' @($queue.Count)) $true) { $stop = Review-Queue $queue $st }
    }
    if (-not $stop -and $uadRec.Count -gt 0) {
        $anything = $true
        Write-Host ''
        if (Ask-YesNo (T 'scan.uadreview' @($uadRec.Count)) $true) { $stop = Review-Queue $uadRec $st }
    }
    if (-not $stop -and $uadAdv.Count -gt 0) {
        $anything = $true
        Write-Host ''
        if (Ask-YesNo (T 'scan.uadadv' @($uadAdv.Count)) $false) { [void](Review-Queue $uadAdv $st) }
    }
    Write-Host ''
    if (-not $anything) { Ok (T 'scan.nothing'); return }
    Ok (T 'scan.done')
    Info (T 'scan.updatenote')
}

# Goes through a list of apps one by one; returns $true if the user chose Stop
function Review-Queue($queue, $st) {
    Write-Wrapped (T 'scan.keys') 'Cyan'
    $i = 0
    foreach ($h in $queue) {
        $i++
        Show-AppCard $h.App $h.State $i $queue.Count
        $isSys = $st.System.Contains($h.App.Pkg)
        if ($isSys) {
            $k = Ask-Key ('[D] ' + (T 'act.disable') + '  [R] ' + (T 'act.remove') + '  [S] ' + (T 'act.skip') + '  [Q] ' + (T 'act.stop') + '  (Enter = S)') @('D', 'R', 'S', 'Q') 'S'
        } else {
            Say ('        ' + (T 'scan.notfactory')) 'DarkCyan'
            $k = Ask-Key ('[D] ' + (T 'act.disable') + '  [U] ' + (T 'act.uninstall') + '  [S] ' + (T 'act.skip') + '  [Q] ' + (T 'act.stop') + '  (Enter = S)') @('D', 'U', 'S', 'Q') 'S'
        }
        if ($k -eq 'Q') { return $true }
        if ($k -eq 'D') { [void](Disable-App $h.App.Pkg $isSys) }
        elseif ($k -eq 'R') { [void](Remove-App $h.App.Pkg $isSys) }
        elseif ($k -eq 'U') { [void](Uninstall-App $h.App.Pkg) }
    }
    return $false
}


# ---------------------------------------------------------------------------
#  Installed apps: full list with descriptions, and per-app actions
# ---------------------------------------------------------------------------
function Get-AppRows {
    Info (T 'list.reading')
    [void](Load-Uad)
    $st = Get-PackageStates
    $det = Get-PackageDetails
    $rows = New-Object System.Collections.ArrayList
    foreach ($p in ($st.All | Sort-Object)) {
        $d = $null
        if ($det.ContainsKey($p)) { $d = $det[$p] }
        $isSys = $st.System.Contains($p)
        $type = 'USER'
        if ($isSys) { $type = 'SYS' }
        if ($d -and $d.Updated) { $type = 'SYS+' }
        $ki = Get-KnownInfo $p
        $flag = $ki.Flag
        if (-not $isSys -and $p -match '^(com\.android\.|com\.google\.android\.)' -and $d -and $d.Installer -ne 'com.android.vending') { $flag = 'SUSPICIOUS' }
        [void]$rows.Add([pscustomobject]@{
            Pkg = $p; State = (Get-State $st $p); Type = $type; System = $isSys
            Source = (Get-SourceText $d); Version = $(if ($d) { $d.Version } else { '' })
            Name = $ki.Name; Desc = $ki.Desc; Flag = $flag
        })
    }
    return ,($rows.ToArray())
}

function Format-AppLine($r, [int]$n) {
    $w = 110
    try { $w = [Math]::Max(70, $Host.UI.RawUI.WindowSize.Width - 1) } catch { }
    $st = 'ON '
    if ($r.State -eq 'disabled') { $st = 'OFF' } elseif ($r.State -eq 'removed') { $st = 'DEL' }
    $flag = ''
    if ($r.Flag) { $flag = ' !' + $r.Flag }
    $txt = $r.Desc
    if ($r.Name) { $txt = $r.Name + ' - ' + $r.Desc }
    if (-not $txt) { $txt = '?' }
    $line = '{0,4}) [{1}][{2,-4}] {3}{4}  {5}' -f $n, $st, $r.Type, $r.Pkg, $flag, $txt
    if ($line.Length -gt $w) { $line = $line.Substring(0, $w - 3) + '...' }
    $c = 'Gray'
    if ($r.State -ne 'enabled') { $c = 'DarkGray' }
    if ($r.Flag -eq 'ADWARE' -and $r.State -eq 'enabled') { $c = 'Yellow' }
    if ($r.Flag -eq 'SUSPICIOUS') { $c = 'Red' }
    if ($r.Type -eq 'USER' -and $c -eq 'Gray') { $c = 'White' }
    Say $line $c
}

function Export-AppList($rows) {
    $file = Join-Path (Ensure-Dir $Script:ReportRoot) ('installed-apps_' + (Get-Stamp) + '.csv')
    $rows | Select-Object Pkg, Name, State, Type, Source, Version, Flag, Desc | Export-Csv -Path $file -NoTypeInformation -Encoding UTF8
    Ok (T 'report.saved' @($file))
}

function Show-AppDetail($r) {
    while ($true) {
        $st = Get-PackageStates
        $state = Get-State $st $r.Pkg
        Write-Host ''
        Write-Host ('  ' + ('-' * 70)) -ForegroundColor DarkGray
        $title = $r.Pkg
        if ($r.Name) { $title = $r.Name + '  (' + $r.Pkg + ')' }
        Say ('  ' + $title) 'White'
        Info ('{0}: {1}   {2}: {3}   {4}: {5}   {6}: {7}' -f (T 'lbl.state'), (Get-StateText $state), (T 'lbl.type'), $r.Type, (T 'lbl.source'), $r.Source, (T 'lbl.version'), $r.Version)
        if ($r.Desc) { Write-Wrapped $r.Desc 'Gray' 4 } else { Write-Wrapped (T 'list.nodesc') 'DarkGray' 4 }
        if ($r.Flag -eq 'ESSENTIAL') { Warn (T 'list.essential') }
        if ($r.Flag -eq 'SUSPICIOUS') { Err (T 'sec.fakesys' @($r.Pkg)) }
        $opts = @()
        if ($state -eq 'enabled') { Say ('   [D] ' + (T 'act.disable')) 'White'; $opts += 'D' }
        if ($state -eq 'disabled') { Say ('   [E] ' + (T 'act.enable')) 'White'; $opts += 'E' }
        if ($state -ne 'removed' -and $r.System) { Say ('   [R] ' + (T 'act.remove')) 'White'; $opts += 'R' }
        if ($state -ne 'removed' -and -not $r.System) { Say ('   [U] ' + (T 'act.uninstall')) 'White'; $opts += 'U' }
        if ($state -eq 'removed') { Say ('   [I] ' + (T 'act.restore')) 'White'; $opts += 'I' }
        if ($state -eq 'enabled' -and (Is-FactoryMenu $r.Pkg)) { Warn (T 'list.factory') }
        if ($state -eq 'enabled' -and -not (Is-FactoryMenu $r.Pkg)) {
            Say ('   [O] ' + (T 'act.open')) 'White'; $opts += 'O'
            Say ('   [F] ' + (T 'act.forcestop')) 'White'; $opts += 'F'
            Say ('   [S] ' + (T 'act.settings')) 'White'; $opts += 'S'
        }
        if ($state -ne 'removed') { Say ('   [C] ' + (T 'act.cleardata')) 'White'; $opts += 'C' }
        Say ('   [B] ' + (T 'back')) 'White'
        $opts += 'B'
        $k = Ask-Key (T 'choice') $opts 'B'
        if ($k -eq 'B') { return }
        if ((Is-Protected $r.Pkg) -and $k -eq 'C') {
            Warn (T 'list.essential')
            if (-not (Ask-YesNo (T 'continue.anyway') $false)) { continue }
        }
        switch ($k) {
            'D' { [void](Disable-App $r.Pkg $r.System) }
            'E' { [void](Enable-App $r.Pkg) }
            'R' { [void](Remove-App $r.Pkg $true) }
            'U' { if (Uninstall-App $r.Pkg) { return } }
            'I' { [void](Restore-App $r.Pkg) }
            'O' { Start-TvApp $r.Pkg }
            'F' { [void](Sh "am force-stop $($r.Pkg)"); Ok (T 'app.stopped') }
            'S' { [void](Sh "am start -a android.settings.APPLICATION_DETAILS_SETTINGS -d package:$($r.Pkg)"); Ok (T 'app.settingsopen') }
            'C' {
                Warn (T 'app.clearwarn')
                if (Ask-YesNo (T 'continue.anyway') $false) {
                    $o = Sh "pm clear --user 0 $($r.Pkg)"
                    if ($o -match 'Success') { Ok (T 'app.cleared') } else { Err ((T 'tv.refused') + ' ' + $o.Trim()) }
                }
            }
        }
    }
}

function Invoke-AppList {
    if (-not (Ensure-Connected)) { return }
    Head (T 'list.title')
    $rows = Get-AppRows
    $filter = 'USER'
    $text = ''
    while ($true) {
        $view = @($rows | Where-Object {
            ($filter -eq 'ALL') -or
            ($filter -eq 'USER' -and ($_.Type -eq 'USER' -or $_.Flag -eq 'ADWARE' -or $_.Flag -eq 'SUSPICIOUS')) -or
            ($filter -eq 'SYS' -and $_.Type -ne 'USER') -or
            ($filter -eq 'OFF' -and $_.State -ne 'enabled')
        } | Where-Object { -not $text -or $_.Pkg -like "*$text*" -or $_.Name -like "*$text*" -or $_.Desc -like "*$text*" })
        Write-Host ''
        Say ('  ' + (T 'list.legend')) 'DarkCyan'
        for ($i = 0; $i -lt $view.Count; $i++) { Format-AppLine $view[$i] ($i + 1) }
        Write-Host ''
        $fname = T ('list.f.' + $filter)
        $known = @($rows | Where-Object { $_.Desc }).Count
        Info (T 'list.status' @($view.Count, $rows.Count, $fname, $known))
        if ($text) { Info (T 'list.textfilter' @($text)) }
        Say ('   [U] ' + (T 'list.f.USER') + '   [A] ' + (T 'list.f.ALL') + '   [Y] ' + (T 'list.f.SYS') + '   [O] ' + (T 'list.f.OFF')) 'White'
        Say ('   [F] ' + (T 'list.find') + '   [X] ' + (T 'list.export') + '   [G] ' + (T 'list.refresh') + '   [B] ' + (T 'back')) 'White'
        $a = Read-Host ('  ' + (T 'list.prompt'))
        if ([string]::IsNullOrWhiteSpace($a)) { continue }
        $n = 0
        if ([int]::TryParse($a.Trim(), [ref]$n)) {
            if ($n -ge 1 -and $n -le $view.Count) { Show-AppDetail $view[$n - 1]; $rows = Get-AppRows } else { Warn (T 'invalid.number') }
            continue
        }
        switch (Normalize-Key $a) {
            'U' { $filter = 'USER' }
            'A' { $filter = 'ALL' }
            'Y' { $filter = 'SYS' }
            'O' { $filter = 'OFF' }
            'F' { $text = (Read-Host ('  ' + (T 'list.findprompt'))).Trim() }
            'X' { Export-AppList $rows }
            'G' { $rows = Get-AppRows }
            'B' { return }
            default { Warn (T 'key.invalid') }
        }
    }
}


# ---------------------------------------------------------------------------
#  Downloading and installing apps (directly from this PC - no Play Store)
# ---------------------------------------------------------------------------
function Get-DeviceAbis {
    $l = (Sh 'getprop ro.product.cpu.abilist').Trim()
    if (-not $l) { $l = (Sh 'getprop ro.product.cpu.abi').Trim() }
    return @($l -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
}

function Get-Web([string]$url) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $oldPP = $ProgressPreference
    $ProgressPreference = 'SilentlyContinue'
    try { return (Invoke-WebRequest -Uri $url -UseBasicParsing -Headers @{ 'User-Agent' = 'ATools' } -TimeoutSec 40).Content }
    finally { $ProgressPreference = $oldPP }
}

function Get-Json([string]$url) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    return (Invoke-RestMethod -Uri $url -UseBasicParsing -Headers @{ 'User-Agent' = 'ATools'; 'Accept' = 'application/json' } -TimeoutSec 40)
}

function Get-AbiPattern([string]$abi) {
    switch ($abi) {
        'arm64-v8a' { return '(?i)arm64|aarch64|v8a' }
        'armeabi-v7a' { return '(?i)armeabi|armv7|arm32|v7a|(^|[^\w])arm([^\w6]|$)' }
        'x86_64' { return '(?i)x86_64|x64' }
        'x86' { return '(?i)x86(?!_64)' }
    }
    return '(?!)'
}

function Resolve-FdroidUrl($app, [string[]]$abis) {
    $suggestedName = ''
    $sc = $null
    try {
        $j = Get-Json ('https://f-droid.org/api/v1/packages/' + $app.Pkg)
        $sc = $j.suggestedVersionCode
        $suggestedName = ($j.packages | Where-Object { $_.versionCode -eq $sc } | Select-Object -First 1).versionName
    } catch { }
    $html = Get-Web ('https://f-droid.org/en/packages/' + $app.Pkg + '/')
    $segs = @($html -split 'package-version-header')
    $cands = @()
    for ($i = 1; $i -lt $segs.Count; $i++) {
        $s = $segs[$i]
        $m = [regex]::Match($s, 'https://f-droid\.org/repo/' + [regex]::Escape($app.Pkg) + '_(\d+)\.apk')
        if (-not $m.Success) { continue }
        $ver = ''
        $vm = [regex]::Match($s, 'Version\s+([^\s<(]+)')
        if ($vm.Success) { $ver = $vm.Groups[1].Value }
        $segAbis = @([regex]::Matches($s, '>\s*(arm64-v8a|armeabi-v7a|x86_64|x86)\s*<') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique)
        $cands += [pscustomobject]@{ Url = $m.Value; Ver = $ver; Abis = $segAbis }
    }
    foreach ($pass in 1..2) {
        foreach ($c in $cands) {
            if ($pass -eq 1 -and $suggestedName -and $c.Ver -ne $suggestedName) { continue }
            if ($c.Abis.Count -eq 0) { return $c }
            foreach ($a in $abis) { if ($c.Abis -contains $a) { return $c } }
        }
    }
    if ($cands.Count -eq 0 -and $sc) {
        return [pscustomobject]@{ Url = ('https://f-droid.org/repo/{0}_{1}.apk' -f $app.Pkg, $sc); Ver = $suggestedName; Abis = @() }
    }
    return $null
}

function Resolve-GithubUrl($app, [string[]]$abis) {
    $repo = $app.Src.Substring(7)
    $j = Get-Json ('https://api.github.com/repos/' + $repo + '/releases/latest')
    $apks = @($j.assets | Where-Object { $_.name -match '\.apk$' -and $_.name -notmatch '(?i)debug' })
    if ($apks.Count -eq 0) { Warn (T 'inst.noapkasset' @([string]$j.tag_name)); return $null }
    $best = $null
    $bestScore = -999
    foreach ($a in $apks) {
        $score = 0
        if ($app.Prefer -and $a.name -match $app.Prefer) { $score += 20 }
        $rank = 10
        $hitOther = $false
        foreach ($abi in @('arm64-v8a', 'armeabi-v7a', 'x86_64', 'x86')) {
            if ($a.name -match (Get-AbiPattern $abi)) {
                $idx = [array]::IndexOf($abis, $abi)
                if ($idx -ge 0) { $score += ($rank - $idx) } else { $hitOther = $true }
            }
        }
        if ($hitOther -and $score -lt 5) { $score -= 50 }
        if ($a.name -match '(?i)universal') { $score += 3 }
        if ($score -gt $bestScore) { $bestScore = $score; $best = $a }
    }
    Info (T 'inst.ghrelease' @([string]$j.tag_name, $best.name))
    return $best.browser_download_url
}

# Third-party F-Droid repository (e.g. FUTO's): newest version that fits this processor
function Resolve-FdRepoUrl($app, [string[]]$abis) {
    $repo = $app.Src.Substring(7).TrimEnd('/')
    $cands = @()
    try {
        $j = Get-Json ($repo + '/index-v1.json')
        foreach ($v in @($j.packages.($app.Pkg))) {
            if (-not $v) { continue }
            $cands += [pscustomobject]@{ Code = [int64]$v.versionCode; Name = [string]$v.versionName; File = [string]$v.apkName; Abis = @($v.nativecode | Where-Object { $_ }) }
        }
    } catch { }
    if ($cands.Count -eq 0) {
        $j = Get-Json ($repo + '/index-v2.json')
        $pk = $j.packages.($app.Pkg)
        if ($pk) {
            foreach ($prop in $pk.versions.PSObject.Properties) {
                $v = $prop.Value
                $cands += [pscustomobject]@{ Code = [int64]$v.manifest.versionCode; Name = [string]$v.manifest.versionName; File = ([string]$v.file.name).TrimStart('/'); Abis = @($v.manifest.nativecode | Where-Object { $_ }) }
            }
        }
    }
    $fit = @($cands | Where-Object { $_.File -and ($_.Abis.Count -eq 0 -or @($_.Abis | Where-Object { $abis -contains $_ }).Count -gt 0) } | Sort-Object Code -Descending)
    if ($fit.Count -eq 0) { Warn (T 'inst.fdroidnone'); return $null }
    Info (T 'inst.fdroid' @($fit[0].Name))
    return ($repo + '/' + $fit[0].File)
}

function Resolve-KodiUrl([string[]]$abis) {
    $dir = 'armeabi-v7a'
    if ($abis -contains 'arm64-v8a') { $dir = 'arm64-v8a' }
    $base = 'https://mirrors.kodi.tv/releases/android/' + $dir + '/'
    $html = Get-Web $base
    $best = $null
    $bestV = [version]'0.0'
    foreach ($m in [regex]::Matches($html, 'href="(kodi-(\d+(?:\.\d+)+)-[A-Za-z]+-' + [regex]::Escape($dir) + '\.apk)"')) {
        $v = [version]'0.0'
        if ([version]::TryParse($m.Groups[2].Value, [ref]$v) -and $v -gt $bestV) { $bestV = $v; $best = $m.Groups[1].Value }
    }
    if ($best) { Info (T 'inst.kodi' @([string]$bestV, $dir)); return ($base + $best) }
    return $null
}

function Resolve-ApkUrl($app) {
    $sdk = ConvertTo-Num $Script:Sdk
    if ($app.MinSdk -gt 0 -and $sdk -gt 0 -and $sdk -lt $app.MinSdk) { Err (T 'inst.e.sdk'); return $null }
    try {
        $abis = Get-DeviceAbis
        Info (T 'inst.abi' @(($abis -join ', ')))
        if ($app.Src -like 'url:*') { return $app.Src.Substring(4) }
        if ($app.Src -eq 'fdroid') {
            $c = Resolve-FdroidUrl $app $abis
            if ($c) { Info (T 'inst.fdroid' @($c.Ver)); return $c.Url }
            Warn (T 'inst.fdroidnone')
            return $null
        }
        if ($app.Src -like 'github:*') { return (Resolve-GithubUrl $app $abis) }
        if ($app.Src -like 'fdrepo:*') { return (Resolve-FdRepoUrl $app $abis) }
        if ($app.Src -eq 'kodi') { return (Resolve-KodiUrl $abis) }
    } catch {
        Warn ((T 'inst.lookupfail') + ' ' + $_.Exception.Message)
    }
    return $null
}

function Save-Download([string]$url, [string]$name) {
    $dir = Ensure-Dir $Script:DownloadDir
    $file = Join-Path $dir (($name -replace '[^\w\.\-]', '_') + '_' + (Get-Stamp) + '.apk')
    Info (T 'inst.downloading' @($url))
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        $wc = New-Object System.Net.WebClient
        $wc.Headers.Add('User-Agent', 'ATools')
        $wc.DownloadFile($url, $file)
    } catch {
        Err ((T 'download.failed') + ' ' + $_.Exception.Message)
        return $null
    }
    $len = (Get-Item $file).Length
    if ($len -lt 10000) { Err (T 'inst.toosmall'); return $null }
    $hash = (Get-FileHash -Algorithm SHA256 -Path $file).Hash
    Info (T 'inst.saved' @((Split-Path $file -Leaf), ('{0:N1}' -f ($len / 1MB)), $hash))
    return $file
}

function Show-InstallError([string]$out) {
    Err ((T 'inst.failed') + ' ' + ($out.Trim() -replace "`n", ' '))
    if ($out -match 'INSTALL_FAILED_UPDATE_INCOMPATIBLE|signatures do not match') { Info (T 'inst.e.sig') }
    if ($out -match 'INSTALL_FAILED_NO_MATCHING_ABIS') { Info (T 'inst.e.abi') }
    if ($out -match 'INSTALL_FAILED_OLDER_SDK') { Info (T 'inst.e.sdk') }
    if ($out -match 'INSTALL_FAILED_INSUFFICIENT_STORAGE') { Info (T 'inst.e.space') }
    if ($out -match 'INSTALL_FAILED_VERSION_DOWNGRADE') { Info (T 'inst.e.downgrade') }
    if ($out -match 'INSTALL_PARSE_FAILED|not an APK|Invalid APK') { Info (T 'inst.e.parse') }
}

# Installs one or more APK files (split APKs go together) and reports the package(s) that appeared
function Install-ApkFiles([string[]]$files, [string]$expectedPkg = '') {
    $before = Get-PkgSet '--user 0'
    Info (T 'inst.installing')
    if ($files.Count -eq 1) { $r = Adb @('install', '-r', $files[0]) 900 }
    else { $r = Adb (@('install-multiple', '-r') + $files) 900 }
    if ($r.Out -notmatch 'Success') { Show-InstallError $r.Out; return $null }
    $after = Get-PkgSet '--user 0'
    $new = @($after | Where-Object { -not $before.Contains($_) })
    $pkg = $null
    if ($new.Count -gt 0) {
        $pkg = $new[0]
        foreach ($p in $new) { Log-Change 'install' $p 'absent' 'installed' 'ok' }
    } elseif ($expectedPkg -and $after.Contains($expectedPkg)) {
        $pkg = $expectedPkg
    }
    if ($pkg) { Ok (T 'inst.ok' @($pkg)) } else { Ok (T 'inst.okupdate') }
    if ($expectedPkg -and $pkg -and $pkg -ne $expectedPkg) {
        $cfg = Load-Config
        $cfg.Aliases[$expectedPkg] = $pkg
        Save-Config $cfg
    }
    return $(if ($pkg) { $pkg } else { 'updated' })
}

function Install-CatalogApp($app) {
    $url = Resolve-ApkUrl $app
    $ok = $null
    if ($url) {
        $file = Save-Download $url $app.Pkg
        if ($file) { $ok = Install-ApkFiles @($file) $app.Pkg }
    }
    if ($ok) {
        Info (T 'inst.updatenote')
        $p = $app.Pkg
        if ($ok -ne 'updated') { $p = $ok }
        if ($app.Post) { Invoke-PostInstall $app.Post $p }
        if (Ask-YesNo (T 'inst.opennow') $false) { Start-TvApp $p }
        return $true
    }
    if (Test-Installed 'com.android.vending') {
        if (Ask-YesNo (T 'inst.tryplay') $false) {
            [void](Sh "am start -a android.intent.action.VIEW -d 'market://details?id=$($app.Pkg)' -p com.android.vending")
            Ok (T 'inst.playopen')
        }
    }
    return $false
}

function Invoke-Installer {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'inst.title')
        Write-Wrapped (T 'inst.explain')
        $set = Get-PkgSet '--user 0'
        $catalog = Get-InstallCatalog
        $i = 0
        $cat = ''
        foreach ($a in $catalog) {
            $i++
            if ($a.Cat -ne $cat) { $cat = $a.Cat; Write-Host ''; Say ('  ' + (T $cat)) 'Cyan' }
            $mark = ''
            $c = 'White'
            if (Test-AppInstalled $a $set) { $mark = '  [' + (T 'installed') + ']'; $c = 'DarkGray' }
            Say ('   {0,2}) {1}{2}' -f $i, $a.Name, $mark) $c
            Write-Wrapped $a.Info 'DarkGray' 8
        }
        Write-Host ''
        Say ('   [B] ' + (T 'back')) 'White'
        $a = Read-Host ('  ' + (T 'inst.prompt'))
        if ([string]::IsNullOrWhiteSpace($a)) { continue }
        if ((Normalize-Key $a) -eq 'B') { return }
        foreach ($tok in ($a -split '[,\s]+')) {
            $n = 0
            if (-not ([int]::TryParse($tok, [ref]$n)) -or $n -lt 1 -or $n -gt $catalog.Count) { if ($tok) { Warn (T 'inst.skiptok' @($tok)) }; continue }
            $app = $catalog[$n - 1]
            Write-Host ''
            Say ('  >>> ' + $app.Name) 'White'
            $have = Test-AppInstalled $app
            if ($have) {
                Info (T 'inst.already' @($have))
                if (-not (Ask-YesNo (T 'inst.update') $false)) { continue }
            }
            [void](Install-CatalogApp $app)
        }
        Pause-Here
    }
}

# ---------------------------------------------------------------------------
#  Install APK / split APK bundles from this PC
# ---------------------------------------------------------------------------
function Select-ApkFiles {
    $result = @()
    try {
        Add-Type -AssemblyName System.Windows.Forms
        $d = New-Object System.Windows.Forms.OpenFileDialog
        $d.Title = (T 'apk.dialog')
        $d.Filter = 'Android apps (*.apk;*.apks;*.xapk;*.apkm)|*.apk;*.apks;*.xapk;*.apkm|All files (*.*)|*.*'
        $d.Multiselect = $true
        if ($d.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { $result = @($d.FileNames) }
    } catch { }
    if ($result.Count -eq 0) {
        Info (T 'apk.typepath')
        $p = Read-Host ('  ' + (T 'apk.path'))
        if ($p) {
            foreach ($x in ($p -split '"\s+"|;')) {
                $x = $x.Trim().Trim('"').Trim("'")
                if ($x -and (Test-Path -LiteralPath $x)) { $result += (Resolve-Path -LiteralPath $x).ProviderPath }
                elseif ($x) { Warn (T 'apk.notfound' @($x)) }
            }
        }
    }
    return ,$result
}

# Opens .apks / .xapk bundles (zip files) and picks the parts this TV needs
function Expand-ApkBundle([string]$file, [string[]]$abis) {
    $tmp = Ensure-Dir (Join-Path $env:TEMP ('apkbundle_' + [guid]::NewGuid().ToString()))
    $zip = Join-Path $tmp 'bundle.zip'
    Copy-Item -LiteralPath $file -Destination $zip
    Expand-Archive -Path $zip -DestinationPath (Join-Path $tmp 'x') -Force
    $all = @(Get-ChildItem -Path (Join-Path $tmp 'x') -Recurse -Filter *.apk | ForEach-Object { $_.FullName })
    $abiTags = @{ 'arm64-v8a' = 'arm64_v8a'; 'armeabi-v7a' = 'armeabi_v7a'; 'x86_64' = 'x86_64'; 'x86' = 'x86' }
    $hasAbiSplits = @($all | Where-Object { (Split-Path $_ -Leaf) -match '(arm64_v8a|armeabi_v7a|x86_64|x86)' }).Count -gt 0
    $keep = @()
    $primary = 'armeabi_v7a'
    if ($abis.Count -gt 0 -and $abiTags.ContainsKey($abis[0])) { $primary = $abiTags[$abis[0]] }
    foreach ($f in $all) {
        $leaf = Split-Path $f -Leaf
        if ($hasAbiSplits -and $leaf -match '(arm64_v8a|armeabi_v7a|x86_64|x86)') {
            if ($leaf -match [regex]::Escape($primary)) { $keep += $f }
        } else { $keep += $f }
    }
    $obb = @(Get-ChildItem -Path (Join-Path $tmp 'x') -Recurse -Filter *.obb -ErrorAction SilentlyContinue)
    return [pscustomobject]@{ Apks = $keep; Obb = $obb; Tmp = $tmp }
}

function Invoke-ApkInstall {
    if (-not (Ensure-Connected)) { return }
    Head (T 'apk.title')
    Write-Wrapped (T 'apk.warn') 'Yellow'
    $files = Select-ApkFiles
    if ($files.Count -eq 0) { Info (T 'cancelled'); return }
    $abis = Get-DeviceAbis
    $apks = @()
    $bundles = @()
    foreach ($f in $files) {
        $ext = [IO.Path]::GetExtension($f).ToLower()
        Info ('{0}  SHA-256: {1}' -f (Split-Path $f -Leaf), (Get-FileHash -Algorithm SHA256 -LiteralPath $f).Hash)
        if ($ext -eq '.apk') { $apks += $f }
        elseif ($ext -eq '.apkm') { Warn (T 'apk.apkm') }
        elseif ($ext -eq '.apks' -or $ext -eq '.xapk' -or $ext -eq '.zip') { $bundles += $f }
        else { $apks += $f }
    }
    if (-not (Ask-YesNo (T 'apk.confirm') $true)) { return }
    if ($apks.Count -gt 0) {
        if ($apks.Count -gt 1) { Info (T 'apk.multi') }
        [void](Install-ApkFiles $apks '')
    }
    foreach ($b in $bundles) {
        try {
            $x = Expand-ApkBundle $b $abis
            if ($x.Apks.Count -eq 0) { Err (T 'apk.emptybundle'); continue }
            Info (T 'apk.bundleparts' @($x.Apks.Count))
            $pkg = Install-ApkFiles $x.Apks ''
            if ($pkg -and $x.Obb.Count -gt 0 -and $pkg -ne 'updated') {
                foreach ($o in $x.Obb) {
                    [void](Sh "mkdir -p /sdcard/Android/obb/$pkg")
                    [void](Adb @('push', $o.FullName, "/sdcard/Android/obb/$pkg/") 900)
                }
                Ok (T 'apk.obb')
            }
            Remove-Item -Recurse -Force $x.Tmp -ErrorAction SilentlyContinue
        } catch { Err ((T 'apk.bundlefail') + ' ' + $_.Exception.Message) }
    }
}


# Extra set-up some apps need after installing
function Invoke-PostInstall([string]$what, [string]$pkg) {
    if ($what -eq 'tvbro') { Write-Wrapped (T 'inst.tvbro.tip') 'Cyan' 2; return }
    if ($what -eq 'futo') { Write-Wrapped (T 'inst.futo.tip') 'Cyan' 2; return }
    if ($what -eq 'matvt') {
        Info (T 'inst.matvt.setup')
        # 1) overlay permission FIRST (otherwise MATVT can capture the remote without being able to draw)
        [void](Sh "appops set $pkg SYSTEM_ALERT_WINDOW allow")
        [void](Sh "pm grant $pkg android.permission.SYSTEM_ALERT_WINDOW 2>/dev/null")
        $ov = Sh "appops get $pkg SYSTEM_ALERT_WINDOW"
        if ($ov -notmatch 'allow') { Warn (T 'inst.matvt.fail'); return }
        # 2) then its accessibility service (logged - Undo switches it off again)
        if (Enable-HomeOverride $pkg) { Ok (T 'inst.matvt.ok') } else { Warn (T 'inst.matvt.fail') }
    }
}


# ---------------------------------------------------------------------------
#  Send files / folders from this PC to the TV's Downloads folder
# ---------------------------------------------------------------------------
$Script:TvDownloads = '/sdcard/Download'

function Select-AnyFiles {
    $result = @()
    try {
        Add-Type -AssemblyName System.Windows.Forms
        $d = New-Object System.Windows.Forms.OpenFileDialog
        $d.Title = (T 'files.dialog')
        $d.Filter = 'All files (*.*)|*.*'
        $d.Multiselect = $true
        if ($d.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { $result = @($d.FileNames) }
    } catch { }
    if ($result.Count -eq 0) { $result = @(Read-TypedPaths) }
    return ,$result
}

function Select-AnyFolder {
    $result = @()
    try {
        Add-Type -AssemblyName System.Windows.Forms
        $d = New-Object System.Windows.Forms.FolderBrowserDialog
        $d.Description = (T 'files.folderdialog')
        $d.ShowNewFolderButton = $false
        if ($d.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK -and $d.SelectedPath) { $result = @($d.SelectedPath) }
    } catch { }
    if ($result.Count -eq 0) { $result = @(Read-TypedPaths) }
    return ,$result
}

function Read-TypedPaths {
    $result = @()
    Info (T 'apk.typepath')
    $p = Read-Host ('  ' + (T 'apk.path'))
    if ($p) {
        foreach ($x in ($p -split '"\s+"|;')) {
            $x = $x.Trim().Trim('"').Trim("'")
            if ($x -and (Test-Path -LiteralPath $x)) { $result += (Resolve-Path -LiteralPath $x).ProviderPath }
            elseif ($x) { Warn (T 'apk.notfound' @($x)) }
        }
    }
    return ,$result
}

function Get-TvFreeBytes {
    $o = Sh "df -k $($Script:TvDownloads)" 20
    foreach ($l in (Split-Lines $o)) {
        if ($l -match '\s(\d+)\s+(\d+)\s+(\d+)\s+\d+%') { return ([double]$Matches[3] * 1024) }
    }
    return -1
}

function Get-PathBytes([string]$p) {
    $item = Get-Item -LiteralPath $p
    if ($item.PSIsContainer) {
        $sum = (Get-ChildItem -LiteralPath $p -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        if ($sum) { return [double]$sum }
        return 0
    }
    return [double]$item.Length
}

function Show-TvDownloads {
    Info (T 'files.listing' @($Script:TvDownloads))
    $o = Sh "ls -la $($Script:TvDownloads)" 20
    foreach ($l in (Split-Lines $o)) {
        if ($l -match '^total' -or $l -match '\s\.{1,2}$' -or -not $l.Trim()) { continue }
        Say ('    ' + $l) 'DarkGray'
    }
}

function Invoke-SendFiles {
    if (-not (Ensure-Connected)) { return }
    Head (T 'files.title')
    Write-Wrapped (T 'files.explain')
    Say ('   [1] ' + (T 'files.pickfiles')) 'White'
    Say ('   [2] ' + (T 'files.pickfolder')) 'White'
    Say ('   [3] ' + (T 'files.show')) 'White'
    Say ('   [B] ' + (T 'back')) 'White'
    $k = Ask-Key (T 'choice') @('1', '2', '3', 'B') '1'
    if ($k -eq 'B') { return }
    if ($k -eq '3') { Show-TvDownloads; return }
    if ($k -eq '1') { $paths = Select-AnyFiles } else { $paths = Select-AnyFolder }
    if ($paths.Count -eq 0) { Info (T 'cancelled'); return }

    [void](Sh "mkdir -p $($Script:TvDownloads)")
    $total = 0
    foreach ($p in $paths) { $total += Get-PathBytes $p }
    $free = Get-TvFreeBytes
    if ($free -ge 0) {
        Info (T 'files.space' @(('{0:N1}' -f ($free / 1GB)), ('{0:N1}' -f ($total / 1MB))))
        if ($total -gt ($free - 200MB)) {
            Err (T 'files.nospace')
            if (-not (Ask-YesNo (T 'continue.anyway') $false)) { return }
        }
    }
    Info (T 'files.esc')
    $n = 0
    $sentNames = @()
    foreach ($p in $paths) {
        $name = Split-Path $p -Leaf
        Info (T 'files.sending' @($name))
        $argLine = '-s ' + (ConvertTo-ArgString @($Script:Serial)) + ' push ' + (ConvertTo-ArgString @($p, ($Script:TvDownloads + '/')))
        Invoke-AdbStream $argLine
        $chk = Sh ("ls -d " + (ConvertTo-ShellQuoted ($Script:TvDownloads + '/' + $name)) + " 2>/dev/null") 20
        if ($chk.Trim()) { Ok (T 'files.ok' @($name)); $n++; $sentNames += $name } else { Err (T 'files.fail' @($name)) }
    }
    # Let gallery / media apps see new pictures, music and videos right away
    foreach ($nm in $sentNames) {
        [void](Sh ('am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d ' + (ConvertTo-ShellQuoted ('file://' + $Script:TvDownloads + '/' + $nm))) 20)
    }
    Write-Host ''
    Ok (T 'files.done' @($n, $Script:TvDownloads))
    Write-Wrapped (T 'files.where') 'DarkCyan'
}

# Quotes a path for the TV's shell (handles spaces and special characters)
function ConvertTo-ShellQuoted([string]$s) {
    return ("'" + ($s -replace "'", "'\''") + "'")
}


# ---------------------------------------------------------------------------
#  Home screen (launcher)
# ---------------------------------------------------------------------------
$Script:StockHomes = @('com.google.android.apps.tv.launcherx', 'com.google.android.tvlauncher', 'com.google.android.leanbacklauncher', 'com.amazon.tv.launcher',
    'com.mitv.tvhome', 'com.mitv.tvhome.atv', 'com.yandex.tv.home', 'ru.sberdevices.starlauncher')
$Script:SetupWraith = 'com.google.android.tungsten.setupwraith'

# Stock home screens that must never be disabled (recovery / boot loops) - only the Home-button service is used there
function Test-StockDisableAllowed {
    return -not ($Script:DevType -eq 'salute' -or $Script:DevType -eq 'fire' -or $Script:DevType -eq 'phone')
}
function Is-NoDisableHome([string]$p) {
    return ($p -match '^com\.cvte\.tv\.launcher|^ru\.sberdevices\.starlauncher|^com\.amazon\.tv\.launcher|^com\.huawei\.')
}

function Get-ForegroundPackage {
    $o = Sh "dumpsys activity activities | grep -E 'ResumedActivity'" 20
    $m = [regex]::Match($o, '\s([a-zA-Z][\w\.]+)/[\w\.\$]+')
    if ($m.Success) { return $m.Groups[1].Value }
    return $null
}

function Test-HomeButton([string]$pkg) {
    Info (T 'home.testing')
    $fg = $null
    for ($i = 0; $i -lt 3; $i++) {
        [void](Sh 'input keyevent KEYCODE_HOME')
        Start-Sleep -Milliseconds 2500
        $fg = Get-ForegroundPackage
        if ($fg -eq $pkg) { Ok (T 'home.works'); return $true }
    }
    $shown = $fg
    if (-not $shown) { $shown = '?' }
    Warn (T 'home.stillopens' @($shown))
    return $false
}

function Set-HomeApp([string]$pkg, [bool]$log = $true) {
    $old = Get-HomePackage
    if ($Script:Sdk -ge 29) { [void](Sh "cmd role add-role-holder --user 0 android.app.role.HOME $pkg 0") }
    if ((Get-HomePackage) -ne $pkg) {
        $comp = Get-HomeComponents | Where-Object { $_ -like "$pkg/*" } | Select-Object -First 1
        if ($comp) { [void](Sh "cmd package set-home-activity --user 0 $comp") }
        if ((Get-HomePackage) -ne $pkg -and $comp) { [void](Sh "pm set-home-activity --user 0 $comp") }
    }
    $now = Get-HomePackage
    if ($now -eq $pkg) {
        if ($log) { Log-Change 'home' $pkg $old $pkg 'ok' }
        return $true
    }
    return $false
}

function Enable-HomeOverride([string]$pkg) {
    $svcs = @(Split-Lines (Sh 'cmd package query-services --brief -a android.accessibilityservice.AccessibilityService') |
        ForEach-Object { $_.Trim() } | Where-Object { $_ -like "$pkg/*" })
    if ($svcs.Count -eq 0) { return $false }
    $cur = (Sh 'settings get secure enabled_accessibility_services').Trim()
    $list = @()
    if ($cur -and $cur -ne 'null') { $list = @($cur -split ':' | Where-Object { $_ }) }
    if ($list -contains $svcs[0]) { return $true }
    $ok = Set-AndroidSetting 'secure' 'enabled_accessibility_services' ((@($list) + $svcs[0]) -join ':')
    [void](Set-AndroidSetting 'secure' 'accessibility_enabled' '1')
    return $ok
}

function Get-StockHomeList([string]$except) {
    $st = Get-PackageStates
    $homes = @(Get-HomeComponents | ForEach-Object { ($_ -split '/')[0] })
    $all = @($homes + ($Script:StockHomes | Where-Object { $st.Installed.Contains($_) })) | Select-Object -Unique
    $list = @($all | Where-Object {
        $_ -ne $except -and $_ -ne 'com.android.tv.settings' -and $_ -ne 'com.android.settings' -and $_ -ne 'android' -and
        -not (Is-NoDisableHome $_) -and $st.System.Contains($_) -and $st.Installed.Contains($_) -and -not $st.Disabled.Contains($_)
    })
    # The Google TV setup wizard can act as a fallback home screen: it must be switched off BEFORE the launcher
    $sw = @($list | Where-Object { $_ -eq $Script:SetupWraith })
    $rest = @($list | Where-Object { $_ -ne $Script:SetupWraith })
    return @($sw + $rest)
}

function Test-SettingsVisible {
    $o = Sh 'cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.LEANBACK_LAUNCHER' 20
    return ($o -match 'com\.android\.tv\.settings/|com\.android\.settings/')
}

# Disables the stock home screen(s) with a safety net: if the new launcher does not take over, everything is switched back on
function Disable-StockHome([string]$newPkg) {
    if (-not (Test-StockDisableAllowed)) { Warn (T 'home.notallowed'); return $false }
    if (-not (Get-HomeComponents | Where-Object { $_ -like "$newPkg/*" })) { Err (T 'home.notahome' @($newPkg)); return $false }
    $stock = Get-StockHomeList $newPkg
    if ($stock.Count -eq 0) { Info (T 'home.nostock'); return $true }
    # Saved Wi-Fi networks can belong to the launcher / setup wizard - disabling the owner deletes them
    $wifi = Sh "dumpsys wifi | grep -oE 'cname=[^ ]*'" 20
    foreach ($s0 in $stock) {
        if ($wifi -match [regex]::Escape($s0)) { Err (T 'home.wifiowner' @($s0)); return $false }
    }
    Head (T 'home.disablestock.title')
    Info (T 'home.stocklist' @(($stock -join ', ')))
    Write-Wrapped (T 'home.disablestock.warn') 'Yellow'
    if (Test-SettingsVisible) { Ok (T 'home.settingsvisible') } else { Warn (T 'home.settingshidden') }
    Write-Wrapped (T 'home.emergencynote') 'DarkCyan'
    if (-not (Ask-YesNo (T 'home.disablestock.confirm') $false)) { return $false }
    $done = @()
    foreach ($s in $stock) {
        [void](Sh "am force-stop $s")
        $o = Sh "pm disable-user --user 0 $s"
        if ($o -match 'disabled-user') { $done += $s } else { Warn ((T 'tv.refused') + ' ' + $s + ': ' + $o.Trim()) }
    }
    [void](Set-HomeApp $newPkg $false)
    Start-Sleep -Seconds 2
    if (Test-HomeButton $newPkg) {
        foreach ($d in $done) { Log-Change 'disable' $d 'enabled' 'disabled-user' 'ok' }
        Ok (T 'home.stockoff' @($done.Count))
        return $true
    }
    Err (T 'home.safety')
    foreach ($d in $done) {
        $o = Sh "pm enable --user 0 $d"
        if ($o -notmatch 'enabled') { [void](Sh "pm enable $d") }
    }
    [void](Sh 'input keyevent KEYCODE_HOME')
    Info (T 'home.restoredstock')
    return $false
}

function Invoke-LauncherSetup($app) {
    $pkg = $app.Pkg
    $have = Test-AppInstalled $app
    if (-not $have) {
        Info (T 'home.installing' @($app.Name))
        if (-not (Install-CatalogApp $app)) { return }
        $have = Test-AppInstalled $app
        if (-not $have) { Err (T 'home.notinstalled'); return }
    }
    $pkg = $have
    Info (T 'home.openonce')
    Start-TvApp $pkg
    Start-Sleep -Seconds 4
    Info (T 'home.setting')
    $set = Set-HomeApp $pkg
    if ($set) { Ok (T 'home.isdefault' @($app.Name)) } else { Warn (T 'home.rejected') }
    $works = Test-HomeButton $pkg
    if ($works) {
        if (Test-StockDisableAllowed) {
            Write-Wrapped (T 'home.offerstock') 'DarkCyan'
            if (Ask-YesNo (T 'home.disablestock.q') $false) { [void](Disable-StockHome $pkg) }
        }
        return
    }
    while ($true) {
        Write-Host ''
        Write-Wrapped (T 'home.options') 'Cyan'
        $valid = @('2', 'B')
        $def = '2'
        if (Test-StockDisableAllowed) { Say ('   [1] ' + (T 'home.opt.disable')) 'White'; $valid += '1'; $def = '1' }
        else { Info (T 'home.notallowed') }
        Say ('   [2] ' + (T 'home.opt.override')) 'White'
        Say ('   [B] ' + (T 'home.opt.leave')) 'White'
        $k = Ask-Key (T 'choice') $valid $def
        if ($k -eq 'B') { return }
        if ($k -eq '1') { if (Disable-StockHome $pkg) { return } }
        if ($k -eq '2') {
            if (Enable-HomeOverride $pkg) {
                Ok (T 'home.override.on')
                if ($pkg -eq 'com.spocky.projengmenu') { Info (T 'home.override.projectivy') }
                if ($pkg -eq 'com.tvlauncher') { Info (T 'home.override.tvlauncher') }
                Start-Sleep -Seconds 2
                if (Test-HomeButton $pkg) { return }
                Info (T 'home.override.manual')
            } else { Warn (T 'home.override.none' @($app.Name)) }
        }
    }
}

function Invoke-Launcher {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'home.title')
        Write-Wrapped (T 'home.explain')
        $set = Get-PkgSet '--user 0'
        $st = Get-PackageStates
        $cur = Get-HomePackage
        $curTxt = $cur
        if (-not $curTxt) { $curTxt = '?' }
        if ($cur -eq 'com.android.tv.settings' -or $cur -eq 'android') { $curTxt = $cur + '  <- ' + (T 'home.nohome') }
        Info (T 'home.current' @($curTxt))
        $list = @(Get-InstallCatalog | Where-Object { $_.Cat -eq 'cat.launchers' })
        foreach ($h in (Get-HomeComponents | ForEach-Object { ($_ -split '/')[0] } | Select-Object -Unique)) {
            if (-not $st.System.Contains($h) -and -not ($list | Where-Object { $_.Pkg -eq $h })) {
                $ki = Get-KnownInfo $h
                $nm = $h
                if ($ki.Name) { $nm = $ki.Name }
                $list += (New-InstallApp 'cat.launchers' $h $nm (T 'home.otherinstalled') '')
            }
        }
        for ($i = 0; $i -lt $list.Count; $i++) {
            $mark = ''
            $inst = Test-AppInstalled $list[$i] $set
            if ($inst) { $mark = '  [' + (T 'installed') + ']' }
            if ($inst -and $cur -eq $inst) { $mark = '  [' + (T 'home.currentmark') + ']' }
            Say ('   {0}) {1}{2}' -f ($i + 1), $list[$i].Name, $mark) 'White'
            Write-Wrapped $list[$i].Info 'DarkGray' 7
        }
        $stockOff = @($Script:StockHomes | Where-Object { $st.Disabled.Contains($_) })
        if ($stockOff.Count -gt 0) { Info (T 'home.stockdisabled' @(($stockOff -join ', '))) }
        $valid = @(1..$list.Count | ForEach-Object { [string]$_ }) + @('G', 'B')
        if (Test-StockDisableAllowed) { Say ('   [S] ' + (T 'home.menu.disablestock')) 'White'; $valid += 'S' }
        else { Info (T 'home.notallowed') }
        Say ('   [G] ' + (T 'home.menu.restore')) 'White'
        Say ('   [B] ' + (T 'back')) 'White'
        $k = Ask-Key (T 'choice') $valid 'B'
        if ($k -eq 'B') { return }
        if ($k -eq 'G') { Invoke-RestoreStockHome; continue }
        if ($k -eq 'S') {
            if ($cur -and -not $st.System.Contains($cur)) { [void](Disable-StockHome $cur) } else { Warn (T 'home.needother') }
            continue
        }
        Invoke-LauncherSetup $list[[int]$k - 1]
        Pause-Here
    }
}

# Switches every stock home screen back on (also used by the emergency menu)
function Invoke-RestoreStockHome {
    $st = Get-PackageStates
    $n = 0
    foreach ($p in @($Script:StockHomes + $Script:SetupWraith)) {
        $s = Get-State $st $p
        if ($s -eq 'disabled') {
            $o = Sh "pm enable --user 0 $p"
            if ($o -notmatch 'enabled') { $o = Sh "pm enable $p" }
            if ($o -match 'enabled') { Ok (T 'emerg.enabled' @($p)); $n++ }
        } elseif ($s -eq 'removed') {
            $o = Sh "cmd package install-existing --user 0 $p"
            if ($o -match '(?i)installed|success') { Ok (T 'emerg.enabled' @($p)); $n++ }
        }
    }
    $st = Get-PackageStates
    foreach ($p in $Script:StockHomes) {
        if ($st.Installed.Contains($p) -and -not $st.Disabled.Contains($p)) { [void](Set-HomeApp $p $false); break }
    }
    [void](Sh 'input keyevent KEYCODE_HOME')
    Start-Sleep -Seconds 2
    $fg = Get-ForegroundPackage
    if (-not $fg) { $fg = '?' }
    Info (T 'emerg.result' @($n, $fg))
}

function Invoke-Emergency {
    Head (T 'emerg.title')
    Write-Wrapped (T 'emerg.explain')
    if (-not (Ensure-Connected)) {
        Write-Wrapped (T 'emerg.noconn') 'Yellow'
        return
    }
    while ($true) {
        Say ('   [1] ' + (T 'emerg.opt.home')) 'White'
        Say ('   [2] ' + (T 'emerg.opt.settings')) 'White'
        Say ('   [3] ' + (T 'emerg.opt.undoall')) 'White'
        Say ('   [B] ' + (T 'back')) 'White'
        $k = Ask-Key (T 'choice') @('1', '2', '3', 'B') '1'
        switch ($k) {
            '1' { Invoke-RestoreStockHome }
            '2' { [void](Sh 'am start -a android.settings.SETTINGS'); Ok (T 'emerg.settingsopen') }
            '3' { Invoke-Undo }
            'B' { return }
        }
    }
}

# ---------------------------------------------------------------------------
#  Microphone: which apps can listen, per-app and system-wide on / off
# ---------------------------------------------------------------------------
# Voice assistants / services that the voice button or a wake word goes to
$Script:MicInfo = @{
    'com.google.android.katniss'               = 'Google app for TV|Voice search and Google Assistant / Gemini on Android TV and Google TV. When you press the microphone button on the remote, this is the app that listens.'
    'com.google.android.googlequicksearchbox'  = 'Google app|Google Search, "Hey Google" / Gemini voice and the Assistant on phones. The main voice service that can listen for the wake word.'
    'com.google.android.apps.googleassistant'  = 'Google Assistant (Go)|Shortcut / light version of the Google Assistant on phones; voice goes through the Google app.'
    'com.google.android.tv.remote.service'     = 'Android TV Remote Service|Handles remote controls, including voice from the Google TV phone app and some Bluetooth remotes.'
    'com.google.android.as'                    = 'Android System Intelligence|On-device features such as Live Caption and Now Playing; uses the microphone for them.'
    'com.yandex.tv.alice'                      = 'Alice|Yandex voice assistant on YaOS TVs. Listens when you press the voice button (and for "Alice" on models with a built-in microphone).'
    'com.amazon.vizzini'                       = 'Alexa voice service|Alexa on Fire TV - handles the voice button of the remote.'
    'com.samsung.android.bixby.agent'          = 'Bixby Voice|Samsung voice assistant ("Hi, Bixby").'
    'com.miui.voiceassist'                     = 'Xiao AI / Mi voice assistant|Xiaomi voice assistant.'
    'com.heytap.speechassist'                  = 'Breeno|OPPO / Realme / OnePlus voice assistant.'
    'com.coloros.speechassist'                 = 'Breeno|OPPO / Realme voice assistant (older ColorOS).'
    'com.vivo.agent'                           = 'Jovi|Vivo voice assistant.'
    'com.huawei.vassistant'                    = 'Celia|Huawei voice assistant.'
    'com.tcl.micmanager'                       = 'TCL microphone manager|TCL system service that handles microphone input on TCL TVs. Part of the system (protected).'
}
$Script:MicMain = @('com.google.android.katniss', 'com.google.android.googlequicksearchbox', 'com.google.android.apps.googleassistant',
                    'com.google.android.tv.remote.service', 'com.yandex.tv.alice', 'com.amazon.vizzini', 'com.samsung.android.bixby.agent',
                    'com.miui.voiceassist', 'com.heytap.speechassist', 'com.coloros.speechassist', 'com.vivo.agent', 'com.huawei.vassistant')
# Never blocked by "block all": calls, Bluetooth headsets, system telephony
$Script:MicEssentialRegex = '(?i)(dialer|telecom|incallui|\.phone$|\.phone\.|bluetooth|voicecall|\.ims$|\.ims\.|cellbroadcast)'

function Test-MicEssential([string]$p) { return ((Is-Protected $p) -or ($p -match $Script:MicEssentialRegex)) }

function ConvertFrom-AgoText([string]$t) {
    # "-1d2h3m4s567ms" -> seconds
    $sec = 0
    if ($t -match '(\d+)d') { $sec += [int]$Matches[1] * 86400 }
    if ($t -match '(\d+)h') { $sec += [int]$Matches[1] * 3600 }
    if ($t -match '(\d+)m(?!s)') { $sec += [int]$Matches[1] * 60 }
    if ($t -match '(\d+)s') { $sec += [int]$Matches[1] }
    return $sec
}

function Format-Ago([int]$sec) {
    if ($sec -ge 86400) { return ('{0}d {1}h' -f [math]::Floor($sec / 86400), [math]::Floor(($sec % 86400) / 3600)) }
    if ($sec -ge 3600) { return ('{0}h {1}m' -f [math]::Floor($sec / 3600), [math]::Floor(($sec % 3600) / 60)) }
    if ($sec -ge 60) { return ('{0}m' -f [math]::Floor($sec / 60)) }
    return ('{0}s' -f $sec)
}

# Every installed app that asks for RECORD_AUDIO, with its permission, app-ops mode,
# enabled state and (where Android keeps it) when it last used the microphone
function Get-MicApps {
    $states = Get-PackageStates
    $out = Sh "dumpsys package packages | grep -E '^  Package \[|^    User [0-9]+:|android.permission.RECORD_AUDIO'" 180
    $apps = @{}
    $cur = $null; $user = $null
    foreach ($l in (Split-Lines $out)) {
        if ($l -match '^\s{2}Package \[([^\]]+)\]') { $cur = $Matches[1]; $user = $null; continue }
        if ($l -match '^\s{4}User (\d+):') { $user = $Matches[1]; continue }
        if (-not $cur -or $cur -eq 'android' -or $l -notmatch 'android\.permission\.RECORD_AUDIO') { continue }
        if (-not $apps.ContainsKey($cur)) {
            $apps[$cur] = [pscustomobject]@{ Pkg = $cur; Granted = $false; Fixed = $false; Op = 'default'; State = ''; Ago = -1; Running = $false; Main = ($Script:MicMain -contains $cur) }
        }
        if ($l -match 'granted=(true|false)' -and ($user -eq $null -or $user -eq '0')) {
            $a = $apps[$cur]
            if ($Matches[1] -eq 'true') { $a.Granted = $true }
            if ($l -match 'SYSTEM_FIXED|POLICY_FIXED') { $a.Fixed = $true }
        }
    }
    foreach ($p in @($apps.Keys)) {
        $s = Get-State $states $p
        if ($s -ne 'enabled' -and $s -ne 'disabled') { $apps.Remove($p); continue }
        $apps[$p].State = $s
    }
    if ($apps.Count -eq 0) { return @() }

    # App-ops modes (one query per mode; older Android: one query per app)
    $probe = Sh 'appops query-op RECORD_AUDIO ignore' 30
    if ($probe -match '(?i)unknown command|error|usage') {
        foreach ($a in $apps.Values) {
            $o = Sh ('appops get ' + $a.Pkg + ' RECORD_AUDIO') 20
            if ($o -match 'RECORD_AUDIO: (\w+)') { $a.Op = $Matches[1] }
        }
    } else {
        foreach ($mode in @('ignore', 'deny', 'errored', 'foreground', 'allow')) {
            $o = $probe
            if ($mode -ne 'ignore') { $o = Sh ('appops query-op RECORD_AUDIO ' + $mode) 30 }
            foreach ($l in (Split-Lines $o)) {
                $p = $l.Trim()
                if ($apps.ContainsKey($p) -and $apps[$p].Op -eq 'default') { $apps[$p].Op = $mode }
            }
        }
    }

    # Last use of the microphone (Android 10+ keeps this in app-ops history)
    $hist = Sh "dumpsys appops --op RECORD_AUDIO | grep -E 'Package |^ *[A-Z_]+ \(|Access:|Running'" 60
    $p = $null; $op = ''
    foreach ($l in (Split-Lines $hist)) {
        if ($l -match '^\s*Package (\S+):') { $p = $Matches[1]; $op = ''; continue }
        if ($l -match '^\s*([A-Z_]+) \(') { $op = $Matches[1]; continue }
        if (-not $p -or $op -ne 'RECORD_AUDIO' -or -not $apps.ContainsKey($p)) { continue }
        if ($l -match '(?i)Running start|running=true|\(running\)') { $apps[$p].Running = $true }
        if ($l -match 'Access:.*\(-([0-9dhms]+)\)') {
            $sec = ConvertFrom-AgoText $Matches[1]
            if ($apps[$p].Ago -lt 0 -or $sec -lt $apps[$p].Ago) { $apps[$p].Ago = $sec }
        }
    }

    foreach ($a in $apps.Values) { if ($a.State -ne 'enabled') { $a.Running = $false } }   # a disabled app can't be recording
    # emitted one by one: callers collect them with @(Get-MicApps)
    return @($apps.Values | Sort-Object @{ Expression = { -not $_.Main } }, @{ Expression = { (Get-MicStatus $_) -ne 'on' } }, Pkg)
}

function Get-MicStatus($a) {
    if ($a.State -eq 'disabled') { return 'disabled' }
    if (@('ignore', 'deny', 'errored') -contains $a.Op) { return 'blocked' }
    if (-not $a.Granted) { return 'revoked' }
    return 'on'
}

function Get-MicStatusText([string]$s) {
    switch ($s) {
        'on'       { return (T 'mic.on') }
        'disabled' { return (T 'mic.off.disabled') }
        'blocked'  { return (T 'mic.off.blocked') }
        default    { return (T 'mic.off.revoked') }
    }
}

function Get-MicName([string]$p) {
    if ($Script:MicInfo.ContainsKey($p)) { return (($Script:MicInfo[$p] -split '\|', 2)[0]) }
    $k = Get-KnownInfo $p
    if ($k.Name) { return $k.Name }
    return ''
}

function Get-MicDesc([string]$p) {
    if ($Script:MicInfo.ContainsKey($p)) { return (($Script:MicInfo[$p] -split '\|', 2)[1]) }
    return (Get-KnownInfo $p).Desc
}

# Re-read one app after a change
function Update-MicApp($a) {
    # only the section of this package counts ("dumpsys package android" also prints other packages)
    $g = Sh ("dumpsys package " + $a.Pkg + " | grep -E '^  Package \[|^    User [0-9]+:|android.permission.RECORD_AUDIO: granted'") 30
    $a.Granted = $false; $user = $null; $mine = $false
    foreach ($l in (Split-Lines $g)) {
        if ($l -match '^\s{2}Package \[([^\]]+)\]') { $mine = ($Matches[1] -eq $a.Pkg); $user = $null; continue }
        if (-not $mine) { continue }
        if ($l -match '^\s{4}User (\d+):') { $user = $Matches[1]; continue }
        if ($l -match 'granted=true' -and ($user -eq $null -or $user -eq '0')) { $a.Granted = $true }
    }
    $o = Sh ('appops get ' + $a.Pkg + ' RECORD_AUDIO') 20
    $a.Op = 'default'
    if ($o -match 'RECORD_AUDIO: (\w+)') { $a.Op = $Matches[1] }
    $st = Get-PackageStates
    $a.State = Get-State $st $a.Pkg
}

function Set-MicAccess($a, [bool]$allow, [bool]$enableApp = $true) {
    $pkg = $a.Pkg
    $old = 'grant=' + ($(if ($a.Granted) { 'true' } else { 'false' })) + ';op=' + $a.Op
    if ($allow) {
        if ($a.State -eq 'disabled' -and $enableApp) { [void](Enable-App $pkg) }
        [void](Sh "pm grant $pkg android.permission.RECORD_AUDIO")
        [void](Sh "appops set $pkg RECORD_AUDIO default")
    } else {
        [void](Sh "appops set $pkg RECORD_AUDIO ignore")
        [void](Sh "pm revoke $pkg android.permission.RECORD_AUDIO")
        [void](Sh "am force-stop $pkg")
    }
    Update-MicApp $a
    $s = Get-MicStatus $a
    $new = 'grant=' + ($(if ($a.Granted) { 'true' } else { 'false' })) + ';op=' + $a.Op
    $ok = $false
    if ($allow) { $ok = ($a.Granted -and @('ignore', 'deny', 'errored') -notcontains $a.Op) }
    else { $ok = ($s -ne 'on') }
    if ($ok) {
        if ($old -ne $new) { Log-Change 'mic' $pkg $old $new 'ok' }
        if ($allow) { Ok (T 'mic.allowed' @($pkg)) } else { Ok (T 'mic.blocked' @($pkg)) }
    } else {
        Err (T 'mic.failed' @($pkg))
    }
    return $ok
}

# Android 12+ system-wide microphone switch (sensor privacy). $null = unknown / not available
function Get-MicSensorBlock {
    if ((ConvertTo-Num $Script:Sdk) -lt 31) { return $null }
    $lines = Split-Lines (Sh 'dumpsys sensor_privacy' 30)
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -notmatch '(?i)microphone') { continue }
        for ($j = $i; $j -lt [math]::Min($i + 4, $lines.Count); $j++) {
            if ($lines[$j] -match '(?i)enabled\W{1,3}(true|false)') { return ($Matches[1] -eq 'true') }
        }
    }
    return $null
}

function Set-MicSensorBlock([bool]$block, $old) {
    if ($block) { [void](Sh 'cmd sensor_privacy enable 0 microphone') } else { [void](Sh 'cmd sensor_privacy disable 0 microphone') }
    $now = Get-MicSensorBlock
    if ($now -eq $block) {
        Log-Change 'micsys' 'microphone' ([string]$old).ToLower() ([string]$block).ToLower() 'ok'
        Ok (T 'cec.done')
    } else {
        Err (T 'mic.sys.failed')
    }
}

function Show-MicApp($a) {
    while ($true) {
        Write-Host ''
        Write-Host ('  ' + ('-' * 70)) -ForegroundColor DarkGray
        $name = Get-MicName $a.Pkg
        $s = Get-MicStatus $a
        $c = 'Green'; if ($s -ne 'on') { $c = 'Yellow' }
        if ($name) { Say ('  ' + $name) 'White' }
        Say ('  ' + (T 'lbl.package') + ': ' + $a.Pkg) 'Cyan'
        $d = Get-MicDesc $a.Pkg
        if ($d) { Write-Wrapped $d 'Gray' 4 } else { Write-Wrapped (T 'list.nodesc') 'DarkGray' 4 }
        Say ('  ' + (T 'lbl.state') + ': ' + (Get-MicStatusText $s)) $c
        $perm = T 'mic.notgranted'; if ($a.Granted) { $perm = T 'mic.granted' }
        Say ('    ' + (T 'mic.perm' @($perm)) + '    ' + (T 'mic.op' @($a.Op)) + '    ' + (Get-StateText $a.State)) 'Gray'
        if ($a.Running) { Say ('    ' + (T 'mic.inuse')) 'Red' }
        elseif ($a.Ago -ge 0) { Say ('    ' + (T 'mic.lastused' @((Format-Ago $a.Ago)))) 'Gray' }
        if (Test-MicEssential $a.Pkg) { Warn (T 'mic.essential') }
        Write-Host ''
        Say ('   [1] ' + (T 'mic.allow')) 'White'
        Say ('   [2] ' + (T 'mic.block')) 'White'
        $valid = @('1', '2', 'B')
        if ($a.State -eq 'enabled') { Say ('   [3] ' + (T 'act.disable')) 'White'; $valid += '3' }
        else { Say ('   [3] ' + (T 'act.enable')) 'White'; $valid += '3' }
        Say ('   [B] ' + (T 'back')) 'White'
        $k = Ask-Key (T 'choice') $valid 'B'
        switch ($k) {
            '1' { [void](Set-MicAccess $a $true) }
            '2' {
                if ((Test-MicEssential $a.Pkg) -and -not (Ask-YesNo (T 'continue.anyway') $false)) { break }
                [void](Set-MicAccess $a $false)
            }
            '3' {
                if ($a.State -eq 'enabled') { [void](Disable-App $a.Pkg $true) } else { [void](Enable-App $a.Pkg) }
                Update-MicApp $a
            }
            'B' { return }
        }
    }
}

# Which app turns speech into text for other apps (SmartTube etc.)
function Get-Recognizers {
    $out = Sh 'cmd package query-services -a android.speech.RecognitionService' 30
    $list = @()
    # only the service itself (the "applicationInfo" block also has name= / packageName= lines)
    foreach ($m in [regex]::Matches($out, 'ServiceInfo:\s+name=(\S+)\s+packageName=(\S+)')) {
        $cls = $m.Groups[1].Value; $pkg = $m.Groups[2].Value
        if ($cls -match '(?i)dummy') { continue }   # placeholder services that don't recognise speech
        $comp = $pkg + '/' + $cls
        if ($list -notcontains $comp) { $list += $comp }
    }
    return $list
}

function Invoke-RecognizerPick {
    Head (T 'mic.rec.title')
    Write-Wrapped (T 'mic.rec.explain') 'Gray' 2
    $cur = (Sh 'settings get secure voice_recognition_service' 15).Trim()
    Say ('  ' + (T 'mic.rec.current' @($cur))) 'Cyan'
    $recs = @(Get-Recognizers)
    if ($recs.Count -eq 0) { Info (T 'mic.rec.none'); Pause-Here; return }
    Write-Host ''
    for ($i = 0; $i -lt $recs.Count; $i++) {
        $mark = ''; $c = 'White'
        if ($recs[$i] -eq $cur -or ($cur -and $recs[$i] -like ($cur.Split('/')[0] + '/*') -and $cur.EndsWith($recs[$i].Split('/')[1]))) { $mark = '  *'; $c = 'Green' }
        $lbl = Get-MicName ($recs[$i].Split('/')[0])
        Say ('   [{0}] {1}{2}' -f ($i + 1), $recs[$i], $mark) $c
        if ($lbl) { Say ('       ' + $lbl) 'DarkGray' }
    }
    Say ('   [B] ' + (T 'back')) 'White'
    $v = @('B'); for ($i = 1; $i -le $recs.Count; $i++) { $v += [string]$i }
    $k = Ask-Key (T 'choice') $v 'B'
    if ($k -eq 'B') { return }
    $comp = $recs[[int]$k - 1]
    if (Set-AndroidSetting 'secure' 'voice_recognition_service' $comp) { Ok (T 'mic.rec.done' @($comp)) } else { Err (T 'mic.failed' @($comp)) }
    Pause-Here
}

function Invoke-Microphone {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'mic.title')
        Write-Wrapped (T 'mic.explain') 'Gray' 2
        if (Is-TvType) { Write-Wrapped (T 'mic.tvnote') 'Gray' 2 }
        Info (T 'mic.reading')
        $apps = @(Get-MicApps)
        $sys = Get-MicSensorBlock
        Write-Host ''
        if ($sys -eq $true) { Say ('  ' + (T 'mic.sys.off')) 'Yellow' }
        elseif ($sys -eq $false) { Say ('  ' + (T 'mic.sys.on')) 'Green' }
        if ($apps.Count -eq 0) { Info (T 'mic.none') }
        $on = @($apps | Where-Object { (Get-MicStatus $_) -eq 'on' }).Count
        if ($apps.Count -gt 0) { Say ('  ' + (T 'mic.summary' @($on, ($apps.Count - $on)))) 'Cyan' }
        Write-Host ''
        for ($i = 0; $i -lt $apps.Count; $i++) {
            $a = $apps[$i]
            $s = Get-MicStatus $a
            $c = 'Green'; if ($s -ne 'on') { $c = 'DarkGray' }
            if ($a.Running) { $c = 'Red' }
            $name = Get-MicName $a.Pkg
            $line = '   [{0,2}] {1,-26} {2}' -f ($i + 1), (Get-MicStatusText $s), $a.Pkg
            Say $line $c
            $extra = @()
            if ($name) { $extra += $name }
            if ($a.Main) { $extra += ('* ' + (T 'mic.main')) }
            if ($a.Running) { $extra += (T 'mic.inuse') } elseif ($a.Ago -ge 0) { $extra += (T 'mic.lastused' @((Format-Ago $a.Ago))) }
            if ($extra.Count -gt 0) { Say ('         ' + ($extra -join '  |  ')) 'Gray' }
        }
        Write-Host ''
        $valid = @('A', 'X', 'V', 'R', 'B')
        Say ('   [V] ' + (T 'mic.rec')) 'White'
        if ($sys -eq $true) { Say ('   [S] ' + (T 'mic.sys.turnon')) 'White'; $valid += 'S' }
        elseif ($sys -eq $false) { Say ('   [S] ' + (T 'mic.sys.turnoff')) 'White'; $valid += 'S' }
        Say ('   [A] ' + (T 'mic.allon')) 'White'
        Say ('   [X] ' + (T 'mic.alloff')) 'White'
        Say ('   [R] ' + (T 'list.refresh') + '    [B] ' + (T 'back')) 'White'
        for ($i = 1; $i -le $apps.Count; $i++) { $valid += [string]$i }
        $k = Ask-Key (T 'mic.prompt') $valid 'B'
        switch ($k) {
            'B' { return }
            'R' { continue }
            'V' { Invoke-RecognizerPick }
            'S' { Set-MicSensorBlock (-not $sys) $sys; Pause-Here }
            'A' {
                $n = 0
                foreach ($a in $apps) {
                    $s = Get-MicStatus $a
                    if ($s -eq 'on') { continue }
                    if ($s -eq 'disabled') {
                        if (-not $a.Main) { continue }
                        if (Set-MicAccess $a $true $true) { $n++ }
                    } elseif (Set-MicAccess $a $true $false) { $n++ }
                }
                if ($sys -eq $true) { Set-MicSensorBlock $false $true }
                Ok (T 'mic.done' @($n)); Pause-Here
            }
            'X' {
                if (-not (Ask-YesNo (T 'mic.alloff') $false)) { break }
                $n = 0
                foreach ($a in $apps) {
                    if ((Get-MicStatus $a) -ne 'on') { continue }
                    if (Test-MicEssential $a.Pkg) { Info ($a.Pkg + ': ' + (T 'mic.essential')); continue }
                    if (Set-MicAccess $a $false) { $n++ }
                }
                Ok (T 'mic.done' @($n)); Pause-Here
            }
            default { Show-MicApp $apps[[int]$k - 1] }
        }
    }
}

# ---------------------------------------------------------------------------
#  Shared helpers
# ---------------------------------------------------------------------------
# Packages in a given app-ops mode for one operation (pkg -> mode)
function Get-OpModes([string]$op, [string[]]$modes = @('ignore', 'deny', 'errored')) {
    $h = @{}
    foreach ($m in $modes) {
        $o = Sh ("appops query-op $op $m") 30
        if ($o -match '(?i)unknown|exception|usage:') { continue }
        foreach ($l in (Split-Lines $o)) {
            $p = $l.Trim()
            if ((Is-PackageName $p) -and -not $h.ContainsKey($p)) { $h[$p] = $m }
        }
    }
    return $h
}

function Format-Bytes([double]$b) {
    if ($b -ge 1GB) { return ('{0:N2} GB' -f ($b / 1GB)) }
    if ($b -ge 1MB) { return ('{0:N1} MB' -f ($b / 1MB)) }
    if ($b -ge 1KB) { return ('{0:N0} KB' -f ($b / 1KB)) }
    return ('{0} B' -f [int64]$b)
}

# Flagged by ATools / community list / name -> worth a closer look
function Test-Flagged([string]$p) {
    if ($Script:Catalog | Where-Object { $_.Pkg -eq $p -and (Match-Dev $_.Dev) }) { return $true }
    if (Match-Family $p) { return $true }
    $u = Get-UadInfo $p
    if ($u -and @('Recommended', 'Advanced') -contains $u.Removal -and -not (Skip-UadSuggestion $p)) { return $true }
    return ($p -match $Script:SuspiciousRegex)
}

function Get-AppLabel([string]$p) {
    if ($Script:MicInfo.ContainsKey($p)) { return (($Script:MicInfo[$p] -split '\|', 2)[0]) }
    return (Get-KnownInfo $p).Name
}

# ===========================================================================
#  1. Wake-up check: why did the TV turn on?
# ===========================================================================
function Get-CecDeviceText([int]$a) {
    if (@(4, 8, 11) -contains $a) { return (T 'wake.dev.play') }
    if (@(1, 2, 9) -contains $a) { return (T 'wake.dev.rec') }
    if (@(3, 6, 7, 10) -contains $a) { return (T 'wake.dev.tuner') }
    if ($a -eq 5) { return (T 'wake.dev.audio') }
    return (T 'wake.dev.other')
}

function Invoke-WakeCheck {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'wake.title')
        Info (T 'wake.reading')
        Write-Host ''

        # Start-up time and reason (a night-time restart looks like "turning on")
        $up = Sh 'cat /proc/uptime' 15
        $upSec = 0
        if ($up -match '^\s*(\d+)') { $upSec = [int]$Matches[1] }
        $why = (Sh 'getprop sys.boot.reason' 15).Trim()
        if (-not $why) { $why = (Sh 'getprop ro.boot.bootreason' 15).Trim() }
        if (-not $why) { $why = '?' }
        Say ('  ' + (T 'wake.uptime' @((Format-Ago $upSec), $why))) 'Gray'
        if ($upSec -gt 0 -and $upSec -lt 86400) { Warn (T 'wake.recentboot' @((Format-Ago $upSec))) }

        # Power service: last wake reason
        $pw = @(Split-Lines (Sh "dumpsys power | grep -iE 'last.?wake|wake.?reason|last.?sleep|sleep.?reason|mWakefulness='" 30) |
                Where-Object { $_.Trim() } | Select-Object -First 8)
        if ($pw.Count -gt 0) {
            Write-Host ''
            Say ('  ' + (T 'wake.power')) 'Cyan'
            foreach ($l in $pw) { Say ('    ' + $l.Trim()) 'Gray' }
            $all = ($pw -join ' ')
            if ($all -match '(?i)hdmi|cec') { Warn (T 'wake.reason.hdmi') }
            elseif ($all -match '(?i)power_?button|wake_?key|WAKE_REASON_(POWER|KEY)') { Info (T 'wake.reason.button') }
            elseif ($all -match '(?i)application|WAKE_REASON_APP|cast|dream') { Warn (T 'wake.reason.app') }
        }

        # HDMI-CEC: <Image View On> (04) / <Text View On> (0D) received from other devices
        $cec = Split-Lines (Sh 'dumpsys hdmi_control' 60)
        $hits = New-Object System.Collections.ArrayList
        $from = @{}
        foreach ($l in $cec) {
            $src = -1
            $isOn = $false
            if ($l -match '(?i)image.?view.?on|text.?view.?on') { $isOn = $true }
            if ($l -match '\b([0-9a-fA-F])([0-9a-fA-F]):(04|0[dD])\b') { $isOn = $true; $src = [Convert]::ToInt32($Matches[1], 16) }
            if (-not $isOn) { continue }
            if ($l -match '(?i)\[S\]|send|sent|outgoing') { continue }   # messages the TV sent itself
            if ($src -lt 0 -and $l -match '(?i)src[^\d]{0,20}(\d{1,2})') { $src = [int]$Matches[1] }
            if ($src -eq 0) { continue }
            [void]$hits.Add($l.Trim())
            $name = T 'wake.dev.other'
            if ($src -gt 0) { $name = ('{0} [{1}]' -f (Get-CecDeviceText $src), $src) }
            if ($from.ContainsKey($name)) { $from[$name]++ } else { $from[$name] = 1 }
        }
        Write-Host ''
        Say ('  ' + (T 'wake.cec')) 'Cyan'
        if ($hits.Count -eq 0) { Info (T 'wake.cec.none') }
        else {
            foreach ($k in $from.Keys) { Warn (T 'wake.cec.from' @($from[$k], $k)) }
            foreach ($l in @($hits | Select-Object -Last 6)) {
                $s = $l; if ($s.Length -gt 140) { $s = $s.Substring(0, 140) }
                Say ('    ' + $s) 'DarkGray'
            }
        }

        # Screen on / off events (event log keeps the last hours)
        $ev = @(Split-Lines (Sh "logcat -b events -d -v time 2>/dev/null | grep -E 'screen_toggled|power_screen_state'" 30) |
                Where-Object { $_.Trim() } | Select-Object -Last 8)
        Write-Host ''
        Say ('  ' + (T 'wake.screen')) 'Cyan'
        if ($ev.Count -eq 0) { Info (T 'wake.screen.none') }
        foreach ($l in $ev) { Say ('    ' + $l.Trim()) 'Gray' }

        # Apps that wake the processor most often
        $al = Split-Lines (Sh "dumpsys alarm | grep -E '^  [^ ].*wakeups'" 60)
        $wk = @{}
        foreach ($l in $al) {
            if ($l -match '^\s{2}\S*?:?([a-zA-Z][\w]*(?:\.[\w]+)+)\b.*?(\d+) wakeups') {
                $p = $Matches[1]; $n = [int]$Matches[2]
                if ($wk.ContainsKey($p)) { $wk[$p] += $n } else { $wk[$p] = $n }
            }
        }
        $top = @($wk.GetEnumerator() | Where-Object { $_.Value -gt 0 } | Sort-Object Value -Descending | Select-Object -First 8)
        if ($top.Count -gt 0) {
            Write-Host ''
            Say ('  ' + (T 'wake.alarms')) 'Cyan'
            foreach ($e in $top) {
                $lbl = Get-AppLabel $e.Key
                $c = 'Gray'; if (Test-Flagged $e.Key) { $c = 'Yellow' }
                Say ('    {0,6}  {1}  {2}' -f $e.Value, $e.Key, $lbl) $c
            }
        }

        Write-Host ''
        Write-Wrapped (T 'wake.tips') 'Gray' 2
        Write-Host ''
        Say ('   [1] ' + (T 'wake.opt.cec')) 'White'
        Say ('   [2] ' + (T 'wake.opt.bg')) 'White'
        Say ('   [R] ' + (T 'list.refresh') + '    [B] ' + (T 'back')) 'White'
        $k = Ask-Key (T 'choice') @('1', '2', 'R', 'B') 'B'
        switch ($k) {
            '1' { Invoke-CecTweak; Pause-Here }
            '2' { Invoke-Background }
            'B' { return }
        }
    }
}

# ===========================================================================
#  3. Remote control and typing from the PC keyboard
# ===========================================================================
function Send-TvText([string]$text) {
    $clean = ($text.ToCharArray() | Where-Object { [int]$_ -ge 32 -and [int]$_ -le 126 }) -join ''
    if ($clean.Length -lt $text.Length) { Warn (T 'remote.ascii') }
    if (-not $clean) { return }
    # "input text": %s = space; everything else is passed through a quoted shell word
    $chunk = 200
    for ($i = 0; $i -lt $clean.Length; $i += $chunk) {
        $part = $clean.Substring($i, [math]::Min($chunk, $clean.Length - $i)) -replace ' ', '%s'
        [void](Sh ('input text ' + (ConvertTo-ShellQuoted $part)) 30)
    }
    Ok (T 'remote.sent' @($clean.Length))
}

function Invoke-Remote {
    if (-not (Ensure-Connected)) { return }
    Head (T 'remote.title')
    Write-Wrapped (T 'remote.help') 'Gray' 2
    Write-Host ''
    $byKey = @{
        'UpArrow' = 19; 'DownArrow' = 20; 'LeftArrow' = 21; 'RightArrow' = 22; 'Enter' = 23
        'Escape' = 4; 'Backspace' = 4; 'Home' = 3; 'Delete' = 67; 'Spacebar' = 85
        'PageUp' = 166; 'PageDown' = 167; 'MediaPlay' = 85; 'VolumeUp' = 24; 'VolumeDown' = 25; 'VolumeMute' = 164
    }
    $byChar = @{ '+' = 24; '=' = 24; '-' = 25; 'm' = 164; 'h' = 3; 'b' = 4; 'i' = 165; 's' = 176; 'p' = 85 }
    while ($true) {
        $k = [Console]::ReadKey($true)
        $name = [string]$k.Key
        $ch = ([string]$k.KeyChar).ToLower()
        if ($ch -and $Script:RuLayout.ContainsKey($ch)) { $ch = $Script:RuLayout[$ch] }
        if ($ch -eq 'q' -or $name -eq 'F10') { Write-Host ''; return }
        if ($ch -eq 't') {
            Write-Host ''
            $txt = Read-Host ('  ' + (T 'remote.typeprompt'))
            if ($txt) { Send-TvText $txt }
            continue
        }
        $code = $null
        if ($byKey.ContainsKey($name)) { $code = $byKey[$name] }
        elseif ($ch -and $byChar.ContainsKey($ch)) { $code = $byChar[$ch] }
        if ($code -ne $null) {
            Write-Host -NoNewline ('[' + $name + '] ') -ForegroundColor DarkGray
            [void](Sh ('input keyevent ' + $code) 15)
        }
    }
}

# ===========================================================================
#  4. Internet use per app
# ===========================================================================
function Get-UidPackages {
    $h = @{}
    foreach ($l in (Split-Lines (Sh 'pm list packages -U' 60))) {
        if ($l -match '^package:(\S+)\s+uid:([\d,]+)') {
            $p = $Matches[1]
            foreach ($u in ($Matches[2] -split ',')) {
                if ($h.ContainsKey($u)) { $h[$u] += @($p) } else { $h[$u] = @($p) }
            }
        }
    }
    return $h
}

function Invoke-NetUsage {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'net.title')
        Info (T 'net.reading')
        [void](Load-Uad)
        $out = Split-Lines (Sh "dumpsys netstats --full --uid | grep -E 'stats:|uid=-?[0-9]+ set=|st=[0-9]+ rb='" 180)
        $rx = @{}; $tx = @{}
        $inUid = $false; $uid = $null; $minSt = [int64]0
        foreach ($l in $out) {
            if ($l -match 'UID stats:') { $inUid = $true; $uid = $null; continue }
            if ($l -match 'stats:') { $inUid = $false; $uid = $null; continue }
            if (-not $inUid) { continue }
            if ($l -match 'uid=(-?\d+) set=\S+ tag=0x0\b') { $uid = $Matches[1]; continue }
            if ($l -match 'uid=') { $uid = $null; continue }
            if ($uid -ne $null -and $l -match 'st=(\d+) rb=(\d+) rp=\d+ tb=(\d+)') {
                $st = [int64]$Matches[1]
                if ($minSt -eq 0 -or $st -lt $minSt) { $minSt = $st }
                $rx[$uid] = [double]$rx[$uid] + [double]$Matches[2]
                $tx[$uid] = [double]$tx[$uid] + [double]$Matches[3]
            }
        }
        if ($rx.Count -eq 0) { Warn (T 'net.none'); Pause-Here; return }
        $map = Get-UidPackages
        $rows = New-Object System.Collections.ArrayList
        foreach ($u in $rx.Keys) {
            $pk = @()
            if ($map.ContainsKey($u)) { $pk = @($map[$u]) }
            $label = ''
            if ($pk.Count -gt 0) { $label = Get-AppLabel $pk[0] }
            $flag = $false
            foreach ($p in $pk) { if (Test-Flagged $p) { $flag = $true } }
            [void]$rows.Add([pscustomobject]@{ Uid = $u; Pkgs = $pk; Rx = $rx[$u]; Tx = $tx[$u]; Label = $label; Flag = $flag })
        }
        $rows = @($rows | Sort-Object { $_.Rx + $_.Tx } -Descending | Select-Object -First 30)
        $since = '?'
        if ($minSt -gt 0) { $since = ([DateTimeOffset]::FromUnixTimeSeconds($minSt)).LocalDateTime.ToString('yyyy-MM-dd') }
        $sumRx = ($rx.Values | Measure-Object -Sum).Sum; $sumTx = ($tx.Values | Measure-Object -Sum).Sum
        Write-Host ''
        Say ('  ' + (T 'net.since' @($since))) 'Cyan'
        Say ('  ' + (T 'net.total' @((Format-Bytes $sumRx), (Format-Bytes $sumTx)))) 'Cyan'
        Write-Wrapped (T 'net.explain') 'Gray' 2
        Write-Host ''
        for ($i = 0; $i -lt $rows.Count; $i++) {
            $r = $rows[$i]
            $who = ($r.Pkgs | Select-Object -First 2) -join ', '
            if (-not $who) { $who = T 'net.uid' @($r.Uid) }
            if ($r.Pkgs.Count -gt 2) { $who += ' +' + ($r.Pkgs.Count - 2) }
            $c = 'Gray'; if ($r.Flag) { $c = 'Yellow' }
            Say ('   [{0,2}] v {1,10}  ^ {2,10}  {3}' -f ($i + 1), (Format-Bytes $r.Rx), (Format-Bytes $r.Tx), $who) $c
            if ($r.Label) { Say ('                                   ' + $r.Label) 'DarkGray' }
        }
        Write-Host ''
        Say ('   [R] ' + (T 'list.refresh') + '    [B] ' + (T 'back')) 'White'
        $valid = @('R', 'B'); for ($i = 1; $i -le $rows.Count; $i++) { $valid += [string]$i }
        $k = Ask-Key (T 'net.prompt') $valid 'B'
        if ($k -eq 'B') { return }
        if ($k -eq 'R') { continue }
        $r = $rows[[int]$k - 1]
        if ($r.Pkgs.Count -eq 0) { Warn (T 'list.essential'); Pause-Here; continue }
        $pkg = $r.Pkgs[0]
        if ($r.Pkgs.Count -gt 1) {
            for ($j = 0; $j -lt $r.Pkgs.Count; $j++) { Say ('   [{0}] {1}' -f ($j + 1), $r.Pkgs[$j]) 'White' }
            $v = @(); for ($j = 1; $j -le $r.Pkgs.Count; $j++) { $v += [string]$j }
            $pkg = $r.Pkgs[[int](Ask-Key (T 'choice') $v '1') - 1]
        }
        Show-NetApp $pkg
    }
}

function Show-NetApp([string]$pkg) {
    Write-Host ''
    Write-Host ('  ' + ('-' * 70)) -ForegroundColor DarkGray
    $ki = Get-KnownInfo $pkg
    if ($ki.Name) { Say ('  ' + $ki.Name) 'White' }
    Say ('  ' + (T 'lbl.package') + ': ' + $pkg) 'Cyan'
    if ($ki.Desc) { Write-Wrapped $ki.Desc 'Gray' 4 } else { Write-Wrapped (T 'list.nodesc') 'DarkGray' 4 }
    Say ('   [1] ' + (T 'main.bg')) 'White'
    Say ('   [2] ' + (T 'act.disable')) 'White'
    Say ('   [B] ' + (T 'back')) 'White'
    $k = Ask-Key (T 'choice') @('1', '2', 'B') 'B'
    if ($k -eq '1') {
        $b = @(Get-BgInfo @($pkg))
        [void](Set-BgRestrict $b[0] $true)
        Pause-Here
    } elseif ($k -eq '2') {
        $st = Get-PackageStates
        [void](Disable-App $pkg ($st.System.Contains($pkg)))
        Pause-Here
    }
}

# ===========================================================================
#  5. Background activity
# ===========================================================================
$Script:BucketNames = @{ 5 = 'exempt'; 10 = 'active'; 20 = 'working_set'; 30 = 'frequent'; 40 = 'rare'; 45 = 'restricted'; 50 = 'never' }

function Get-StandbyBuckets {
    $h = @{}
    foreach ($l in (Split-Lines (Sh 'am get-standby-bucket' 60))) {
        if ($l -match '^\s*([a-zA-Z][\w\.]+):\s*(\d+)') { $h[$Matches[1]] = [int]$Matches[2] }
    }
    return $h
}

# Apps that must keep running in the background
$Script:BgHomePkg = $null
$Script:BgIme = ''
function Test-BgExempt([string]$p) {
    if (Is-Protected $p) { return $true }
    if ($Script:MicMain -contains $p) { return $true }
    if ($Script:BgHomePkg -eq $null) {
        $Script:BgHomePkg = [string](Get-HomePackage)
        $Script:BgIme = (Sh 'settings get secure default_input_method' 15).Trim()
    }
    if ($p -eq $Script:BgHomePkg) { return $true }
    if ($Script:BgIme -and $Script:BgIme.StartsWith($p + '/')) { return $true }
    if ($Script:InstallCatalog | Where-Object { $_.Pkg -eq $p -or $_.Alt -contains $p }) { return $true }
    return $false
}

function Get-BgInfo([string[]]$pkgs) {
    $rab = Get-OpModes 'RUN_ANY_IN_BACKGROUND'
    $rib = Get-OpModes 'RUN_IN_BACKGROUND'
    $bk = Get-StandbyBuckets
    $list = @()
    foreach ($p in $pkgs) {
        $b = -1; if ($bk.ContainsKey($p)) { $b = $bk[$p] }
        $m1 = 'default'; if ($rab.ContainsKey($p)) { $m1 = $rab[$p] }
        $m2 = 'default'; if ($rib.ContainsKey($p)) { $m2 = $rib[$p] }
        $list += [pscustomobject]@{ Pkg = $p; Rab = $m1; Rib = $m2; Bucket = $b; Restricted = ($m1 -eq 'ignore' -or $m1 -eq 'deny') }
    }
    return $list   # emitted one by one: callers use @(Get-BgInfo ...)
}

function Set-BgRestrict($a, [bool]$restrict, [bool]$quiet = $false) {
    $p = $a.Pkg
    $old = 'rab=' + $a.Rab + ';rib=' + $a.Rib + ';bucket=' + $a.Bucket
    if ($restrict) {
        [void](Sh "cmd appops set $p RUN_ANY_IN_BACKGROUND ignore")
        [void](Sh "cmd appops set $p RUN_IN_BACKGROUND ignore")
        $bucket = 'rare'; if ((ConvertTo-Num $Script:Sdk) -ge 31) { $bucket = 'restricted' }
        [void](Sh "am set-standby-bucket $p $bucket")
        [void](Sh "am force-stop $p")
    } else {
        [void](Sh "cmd appops set $p RUN_ANY_IN_BACKGROUND allow")
        [void](Sh "cmd appops set $p RUN_IN_BACKGROUND allow")
        if ($a.Bucket -ge 40) { [void](Sh "am set-standby-bucket $p active") }
    }
    $now = (Sh "appops get $p RUN_ANY_IN_BACKGROUND" 20)
    $ok = $false
    if ($restrict) { $ok = ($now -match 'RUN_ANY_IN_BACKGROUND: (ignore|deny)') }
    else { $ok = ($now -notmatch 'RUN_ANY_IN_BACKGROUND: (ignore|deny)') }
    if ($ok) {
        Log-Change 'bg' $p $old ($(if ($restrict) { 'restricted' } else { 'allowed' })) 'ok'
        $a.Restricted = $restrict
        if ($restrict) { $a.Rab = 'ignore' } else { $a.Rab = 'allow' }
        if (-not $quiet) { if ($restrict) { Ok (T 'bg.done.on' @($p)) } else { Ok (T 'bg.done.off' @($p)) } }
    } else {
        Err (T 'bg.failed' @($p))
    }
    return $ok
}

function Invoke-Background {
    if (-not (Ensure-Connected)) { return }
    $extra = New-Object System.Collections.ArrayList
    while ($true) {
        Head (T 'bg.title')
        Write-Wrapped (T 'bg.explain') 'Gray' 2
        Info (T 'bg.reading')
        $Script:BgHomePkg = $null
        [void](Load-Uad)
        $st = Get-PackageStates
        $rabNow = Get-OpModes 'RUN_ANY_IN_BACKGROUND'
        $cand = New-Object System.Collections.ArrayList
        foreach ($p in ($st.Installed | Sort-Object)) {
            if ($st.Disabled.Contains($p)) { continue }
            if ((Test-Flagged $p) -or $rabNow.ContainsKey($p) -or $extra -contains $p) { [void]$cand.Add($p) }
        }
        $apps = @(Get-BgInfo @($cand))
        Write-Host ''
        if ($apps.Count -eq 0) { Info (T 'bg.none') }
        for ($i = 0; $i -lt $apps.Count; $i++) {
            $a = $apps[$i]
            $s = T 'bg.normal'; $c = 'Gray'
            if ($a.Restricted) { $s = T 'bg.restricted'; $c = 'Green' }
            $bn = ''; if ($Script:BucketNames.ContainsKey($a.Bucket)) { $bn = $Script:BucketNames[$a.Bucket] }
            Say ('   [{0,2}] {1,-12} {2,-12} {3}' -f ($i + 1), $s, $bn, $a.Pkg) $c
            $lbl = Get-AppLabel $a.Pkg
            if ($lbl) { Say ('                                  ' + $lbl) 'DarkGray' }
        }
        Write-Host ''
        Say ('   [A] ' + (T 'bg.restrictall')) 'White'
        Say ('   [U] ' + (T 'bg.unrestrictall')) 'White'
        Say ('   [S] ' + (T 'bg.search')) 'White'
        Say ('   [R] ' + (T 'list.refresh') + '    [B] ' + (T 'back')) 'White'
        $valid = @('A', 'U', 'S', 'R', 'B'); for ($i = 1; $i -le $apps.Count; $i++) { $valid += [string]$i }
        $k = Ask-Key (T 'list.prompt') $valid 'B'
        switch ($k) {
            'B' { return }
            'R' { }
            'A' {
                if (-not (Ask-YesNo (T 'bg.restrictall') $true)) { break }
                $n = 0
                foreach ($a in $apps) {
                    if ($a.Restricted) { continue }
                    if (Test-BgExempt $a.Pkg) { Info (T 'bg.skip' @($a.Pkg)); continue }
                    if (Set-BgRestrict $a $true $true) { $n++ }
                }
                Ok (T 'bg.count' @($n)); Pause-Here
            }
            'U' {
                if (-not (Ask-YesNo (T 'bg.unrestrictall') $false)) { break }
                $n = 0
                foreach ($a in $apps) { if ($a.Restricted -and (Set-BgRestrict $a $false $true)) { $n++ } }
                Ok (T 'bg.count' @($n)); Pause-Here
            }
            'S' {
                $q = Read-Host ('  ' + (T 'bg.searchprompt'))
                if (-not $q) { break }
                $m = @($st.Installed | Where-Object { $_ -like ('*' + $q.Trim() + '*') } | Sort-Object | Select-Object -First 20)
                if ($m.Count -eq 0) { Warn (T 'bg.nomatch'); Pause-Here; break }
                for ($j = 0; $j -lt $m.Count; $j++) { Say ('   [{0,2}] {1}' -f ($j + 1), $m[$j]) 'White' }
                $v = @('B'); for ($j = 1; $j -le $m.Count; $j++) { $v += [string]$j }
                $c = Ask-Key (T 'choice') $v 'B'
                if ($c -ne 'B') {
                    $p = $m[[int]$c - 1]
                    if ($extra -notcontains $p) { [void]$extra.Add($p) }
                    $a = @(Get-BgInfo @($p))[0]
                    if ((Test-BgExempt $p) -and -not (Ask-YesNo ((T 'bg.skip' @($p)) + ' ' + (T 'continue.anyway')) $false)) { break }
                    [void](Set-BgRestrict $a (-not $a.Restricted))
                    Pause-Here
                }
            }
            default {
                $a = $apps[[int]$k - 1]
                if (-not $a.Restricted -and (Test-BgExempt $a.Pkg) -and -not (Ask-YesNo ((T 'bg.skip' @($a.Pkg)) + ' ' + (T 'continue.anyway')) $false)) { break }
                [void](Set-BgRestrict $a (-not $a.Restricted))
                Pause-Here
            }
        }
    }
}

# ===========================================================================
#  6. Permissions
# ===========================================================================
$Script:PermGroups = @(
    [pscustomobject]@{ Key = 'camera';   Perms = @('android.permission.CAMERA'); Ops = @('CAMERA'); Special = $false; Phone = $false }
    [pscustomobject]@{ Key = 'location'; Perms = @('android.permission.ACCESS_FINE_LOCATION', 'android.permission.ACCESS_COARSE_LOCATION', 'android.permission.ACCESS_BACKGROUND_LOCATION'); Ops = @('FINE_LOCATION', 'COARSE_LOCATION'); Special = $false; Phone = $false }
    [pscustomobject]@{ Key = 'contacts'; Perms = @('android.permission.READ_CONTACTS', 'android.permission.WRITE_CONTACTS'); Ops = @('READ_CONTACTS', 'WRITE_CONTACTS'); Special = $false; Phone = $false }
    [pscustomobject]@{ Key = 'files';    Perms = @('android.permission.READ_EXTERNAL_STORAGE', 'android.permission.WRITE_EXTERNAL_STORAGE', 'android.permission.READ_MEDIA_IMAGES', 'android.permission.READ_MEDIA_VIDEO', 'android.permission.READ_MEDIA_AUDIO'); Ops = @('READ_EXTERNAL_STORAGE', 'WRITE_EXTERNAL_STORAGE'); Special = $false; Phone = $false }
    [pscustomobject]@{ Key = 'overlay';  Perms = @('android.permission.SYSTEM_ALERT_WINDOW'); Ops = @('SYSTEM_ALERT_WINDOW'); Special = $true; Phone = $false }
    [pscustomobject]@{ Key = 'install';  Perms = @('android.permission.REQUEST_INSTALL_PACKAGES'); Ops = @('REQUEST_INSTALL_PACKAGES'); Special = $true; Phone = $false }
    [pscustomobject]@{ Key = 'sms';      Perms = @('android.permission.READ_SMS', 'android.permission.RECEIVE_SMS', 'android.permission.SEND_SMS'); Ops = @('READ_SMS', 'RECEIVE_SMS', 'SEND_SMS'); Special = $false; Phone = $true }
    [pscustomobject]@{ Key = 'calls';    Perms = @('android.permission.READ_CALL_LOG', 'android.permission.WRITE_CALL_LOG'); Ops = @('READ_CALL_LOG', 'WRITE_CALL_LOG'); Special = $false; Phone = $true }
    [pscustomobject]@{ Key = 'phone';    Perms = @('android.permission.READ_PHONE_STATE'); Ops = @('READ_PHONE_STATE'); Special = $false; Phone = $true }
)

# pkg -> @{ perm -> $true/$false } for every permission of every group (user 0)
function Get-PermGrants {
    $names = @()
    foreach ($g in $Script:PermGroups) { $names += $g.Perms }
    $rx = ($names | ForEach-Object { [regex]::Escape($_) }) -join '|'
    $out = Sh ("dumpsys package packages | grep -E '^  Package \[|^    User [0-9]+:|" + ($names -join '|') + "'") 180
    $res = @{}
    $cur = $null; $user = $null
    foreach ($l in (Split-Lines $out)) {
        if ($l -match '^\s{2}Package \[([^\]]+)\]') { $cur = $Matches[1]; $user = $null; continue }
        if ($l -match '^\s{4}User (\d+):') { $user = $Matches[1]; continue }
        if (-not $cur -or $cur -eq 'android' -or $l -notmatch "($rx)") { continue }
        $perm = $Matches[1]
        if (-not $res.ContainsKey($cur)) { $res[$cur] = @{} }
        $h = $res[$cur]
        if (-not $h.ContainsKey($perm)) { $h[$perm] = $false }
        if ($l -match 'granted=true' -and ($user -eq $null -or $user -eq '0')) { $h[$perm] = $true }
    }
    return $res
}

function Get-PermRows($g, $grants, $states) {
    $modes = @{}
    $wanted = @('ignore', 'deny', 'errored')
    if ($g.Special) { $wanted += 'allow' }
    foreach ($op in $g.Ops) { $modes[$op] = Get-OpModes $op $wanted }
    $rows = @()
    foreach ($p in $grants.Keys) {
        $h = $grants[$p]
        $req = $false; $granted = $false
        foreach ($perm in $g.Perms) { if ($h.ContainsKey($perm)) { $req = $true; if ($h[$perm]) { $granted = $true } } }
        if (-not $req) { continue }
        $s = Get-State $states $p
        if ($s -ne 'enabled' -and $s -ne 'disabled') { continue }
        $opm = @{}
        $blocked = $false
        foreach ($op in $g.Ops) {
            $m = 'default'; if ($modes[$op].ContainsKey($p)) { $m = $modes[$op][$p] }
            $opm[$op] = $m
            if (@('ignore', 'deny', 'errored') -contains $m) { $blocked = $true }
        }
        $access = $false
        if ($g.Special) { $access = (-not $blocked) -and (($opm[$g.Ops[0]] -eq 'allow') -or ($opm[$g.Ops[0]] -eq 'default' -and $granted)) }
        else { $access = $granted -and -not $blocked }
        if ($s -eq 'disabled') { $access = $false }
        $rows += [pscustomobject]@{ Pkg = $p; Granted = $h; Ops = $opm; Access = $access; State = $s }
    }
    return @($rows | Sort-Object @{ Expression = { -not $_.Access } }, Pkg)   # callers use @(Get-PermRows ...)
}

function Set-PermAccess($g, $r, [bool]$allow, [bool]$quiet = $false) {
    $p = $r.Pkg
    $oldG = ($g.Perms | Where-Object { $r.Granted.ContainsKey($_) } | ForEach-Object { $_ + ':' + ([string]$r.Granted[$_]).ToLower() }) -join ','
    $oldO = ($g.Ops | ForEach-Object { $_ + ':' + $r.Ops[$_] }) -join ','
    foreach ($perm in $g.Perms) {
        if (-not $r.Granted.ContainsKey($perm)) { continue }
        if ($g.Special) { continue }
        if ($allow) { [void](Sh "pm grant $p $perm") } else { [void](Sh "pm revoke $p $perm") }
    }
    foreach ($op in $g.Ops) {
        if ($allow) {
            $mode = 'default'; if ($g.Special) { $mode = 'allow' }
            [void](Sh "appops set $p $op $mode")
        } else { [void](Sh "appops set $p $op ignore") }
    }
    if (-not $allow) { [void](Sh "am force-stop $p") }
    $chk = Sh ("appops get $p " + $g.Ops[0]) 20
    $ok = $false
    if ($allow) { $ok = ($chk -notmatch ': (ignore|deny|errored)') } else { $ok = ($chk -match ': (ignore|deny|errored)') }
    if ($ok) {
        Log-Change 'perm' ($p + '|' + $g.Key) ('g=' + $oldG + ';o=' + $oldO) ($(if ($allow) { 'allowed' } else { 'blocked' })) 'ok'
        $r.Access = $allow
        if (-not $quiet) { if ($allow) { Ok (T 'perm.allowed' @($p)) } else { Ok (T 'perm.blockdone' @($p)) } }
    } else { Err (T 'mic.failed' @($p)) }
    return $ok
}

function Undo-PermEntry($e) {
    $pkg, $gk = $e.Target -split '\|', 2
    $parts = @{}
    foreach ($kv in ($e.Old -split ';')) { $x = $kv -split '=', 2; if ($x.Count -eq 2) { $parts[$x[0]] = $x[1] } }
    foreach ($pv in ($parts['g'] -split ',')) {
        if (-not $pv) { continue }
        $perm, $v = $pv -split ':', 2
        if ($v -eq 'true') { [void](Sh "pm grant $pkg $perm") } else { [void](Sh "pm revoke $pkg $perm") }
    }
    foreach ($ov in ($parts['o'] -split ',')) {
        if (-not $ov) { continue }
        $op, $m = $ov -split ':', 2
        if (-not $m) { $m = 'default' }
        [void](Sh "appops set $pkg $op $m")
    }
    return $true
}

function Invoke-Permissions {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'perm.title')
        Write-Wrapped (T 'perm.explain') 'Gray' 2
        Info (T 'perm.reading')
        $grants = Get-PermGrants
        $states = Get-PackageStates
        $groups = @($Script:PermGroups | Where-Object { -not $_.Phone -or $Script:DevType -eq 'phone' })
        Write-Host ''
        $rowsBy = @{}
        for ($i = 0; $i -lt $groups.Count; $i++) {
            $g = $groups[$i]
            $rows = @(Get-PermRows $g $grants $states)
            $rowsBy[$g.Key] = $rows
            $acc = @($rows | Where-Object { $_.Access }).Count
            Say ('   [{0}] {1,-34} {2}' -f ($i + 1), (T ('perm.g.' + $g.Key)), (T 'perm.count' @($acc, ($rows.Count - $acc)))) 'White'
        }
        Say ('   [M] ' + (T 'perm.g.mic')) 'White'
        Say ('   [B] ' + (T 'back')) 'White'
        $valid = @('M', 'B'); for ($i = 1; $i -le $groups.Count; $i++) { $valid += [string]$i }
        $k = Ask-Key (T 'choice') $valid 'B'
        if ($k -eq 'B') { return }
        if ($k -eq 'M') { Invoke-Microphone; continue }
        $g = $groups[[int]$k - 1]
        Show-PermGroup $g $rowsBy[$g.Key]
    }
}

function Show-PermGroup($g, $rows) {
    while ($true) {
        Head (T ('perm.g.' + $g.Key))
        if ($rows.Count -eq 0) { Info (T 'perm.none'); Pause-Here; return }
        for ($i = 0; $i -lt $rows.Count; $i++) {
            $r = $rows[$i]
            $s = T 'perm.blocked'; $c = 'DarkGray'
            if ($r.Access) { $s = T 'perm.access'; $c = 'Yellow' }
            if ($r.State -eq 'disabled') { $s = T 'state.disabled' }
            if ($r.Access -and -not (Test-Flagged $r.Pkg)) { $c = 'Gray' }
            Say ('   [{0,2}] {1,-14} {2}' -f ($i + 1), $s, $r.Pkg) $c
            $lbl = Get-AppLabel $r.Pkg
            if ($lbl) { Say ('                       ' + $lbl) 'DarkGray' }
        }
        Write-Host ''
        Say ('   [X] ' + (T 'perm.blockall')) 'White'
        Say ('   [B] ' + (T 'back')) 'White'
        $valid = @('X', 'B'); for ($i = 1; $i -le $rows.Count; $i++) { $valid += [string]$i }
        $k = Ask-Key (T 'list.prompt') $valid 'B'
        if ($k -eq 'B') { return }
        if ($k -eq 'X') {
            if (-not (Ask-YesNo (T 'perm.blockall') $false)) { continue }
            $n = 0
            foreach ($r in $rows) {
                if (-not $r.Access) { continue }
                if (Test-MicEssential $r.Pkg) { Info ($r.Pkg + ': ' + (T 'mic.essential')); continue }
                if (Set-PermAccess $g $r $false $true) { $n++ }
            }
            Ok (T 'mic.done' @($n)); Pause-Here
            continue
        }
        $r = $rows[[int]$k - 1]
        Write-Host ''
        $ki = Get-KnownInfo $r.Pkg
        if ($ki.Desc) { Write-Wrapped $ki.Desc 'Gray' 4 }
        Say ('   [1] ' + (T 'perm.allow') + '    [2] ' + (T 'perm.block') + '    [B] ' + (T 'back')) 'White'
        $a = Ask-Key (T 'choice') @('1', '2', 'B') 'B'
        if ($a -eq '1') { [void](Set-PermAccess $g $r $true) }
        elseif ($a -eq '2') {
            if ((Test-MicEssential $r.Pkg) -and -not (Ask-YesNo ((T 'mic.essential') + ' ' + (T 'continue.anyway')) $false)) { continue }
            [void](Set-PermAccess $g $r $false)
        }
    }
}

# ===========================================================================
#  Open any app on the device
# ===========================================================================
function Get-LaunchableApps {
    $set = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($cat in @('android.intent.category.LEANBACK_LAUNCHER', 'android.intent.category.LAUNCHER')) {
        $o = Sh ('cmd package query-activities --brief -a android.intent.action.MAIN -c ' + $cat) 60
        foreach ($l in (Split-Lines $o)) {
            if ($l -match '^\s*([a-zA-Z][\w\.]*)/\S+\s*$') { [void]$set.Add($Matches[1]) }
        }
    }
    if ($set.Count -eq 0) {
        # older Android without query-activities: every enabled app (Start-TvApp says if one can't be opened)
        $st = Get-PackageStates
        foreach ($p in $st.Installed) { if (-not $st.Disabled.Contains($p)) { [void]$set.Add($p) } }
    }
    return @($set)
}

function Invoke-OpenApp {
    if (-not (Ensure-Connected)) { return }
    Head (T 'open.title')
    Info (T 'list.reading')
    $all = @(Get-LaunchableApps | ForEach-Object {
        $lbl = Get-AppLabel $_
        $sort = $_; if ($lbl) { $sort = $lbl }
        [pscustomobject]@{ Pkg = $_; Label = $lbl; Sort = $sort }
    } | Sort-Object Sort)
    $filter = ''
    while ($true) {
        $rows = $all
        if ($filter) { $rows = @($all | Where-Object { $_.Pkg -like ('*' + $filter + '*') -or ($_.Label -and $_.Label -like ('*' + $filter + '*')) }) }
        Head (T 'open.title')
        if ($filter) { Say ('  ' + (T 'open.filter' @($filter, $rows.Count))) 'Cyan' }
        if ($rows.Count -eq 0) { Warn (T 'open.none') }
        for ($i = 0; $i -lt $rows.Count; $i++) {
            $r = $rows[$i]
            if ($r.Label) { Say ('   [{0,3}] {1,-36} {2}' -f ($i + 1), $r.Label, $r.Pkg) 'White' }
            else { Say ('   [{0,3}] {1}' -f ($i + 1), $r.Pkg) 'Gray' }
        }
        Write-Host ''
        $a = Read-Host ('  ' + (T 'open.prompt'))
        if ([string]::IsNullOrWhiteSpace($a)) {
            if ($filter) { $filter = ''; continue }
            return
        }
        $a = $a.Trim()
        $n = 0
        if ([int]::TryParse($a, [ref]$n)) {
            if ($n -ge 1 -and $n -le $rows.Count) { Start-TvApp $rows[$n - 1].Pkg; Start-Sleep -Milliseconds 800 }
            else { Warn (T 'invalid.number'); Start-Sleep -Milliseconds 800 }
            continue
        }
        $filter = $a
    }
}


# ---------------------------------------------------------------------------
#  Settings helpers (logged, so they can be undone)
# ---------------------------------------------------------------------------
function Set-AndroidSetting([string]$ns, [string]$key, [string]$val) {
    $old = (Sh "settings get $ns $key").Trim()
    [void](Sh "settings put $ns $key '$val'")
    $new = (Sh "settings get $ns $key").Trim()
    $res = 'failed'
    if ($new -eq $val) { $res = 'ok' }
    Log-Change 'setting' ('{0}:{1}' -f $ns, $key) $old $val $res
    return ($res -eq 'ok')
}

function Get-CecSetting([string]$name) {
    $o = (Sh "cmd hdmi_control cec_setting get $name").Trim()
    if ($o -match '(?i)error|unknown|exception|usage|not found|invalid') { return $null }
    if ($o -match ([regex]::Escape($name) + '\s*[=:]\s*(\S+)')) { return $Matches[1] }
    if ($o -match '^\s*(\S+)\s*$') { return $Matches[1] }
    return $null
}

function Set-CecSetting([string]$name, [string]$val) {
    $old = Get-CecSetting $name
    if ($old -eq $null) { return $false }
    [void](Sh "cmd hdmi_control cec_setting set $name $val")
    $res = 'failed'
    if ((Get-CecSetting $name) -eq $val) { $res = 'ok' }
    Log-Change 'cec' $name $old $val $res
    return ($res -eq 'ok')
}

# ---------------------------------------------------------------------------
#  Tweaks
# ---------------------------------------------------------------------------
function Invoke-PrivateDns {
    if ($Script:Sdk -lt 28) { Warn (T 'dns.old'); return }
    $mode = (Sh 'settings get global private_dns_mode').Trim()
    $spec = (Sh 'settings get global private_dns_specifier').Trim()
    Info (T 'dns.current' @($mode, $spec))
    Write-Wrapped (T 'dns.explain')
    if (Is-TvType) { Write-Wrapped (T 'dns.tvnote') 'Yellow' }
    Say ('   [1] AdGuard DNS  (dns.adguard-dns.com) - ' + (T 'dns.adguard')) 'White'
    Say ('   [2] Mullvad DNS  (adblock.dns.mullvad.net) - ' + (T 'dns.mullvad')) 'White'
    Say ('   [3] ' + (T 'dns.custom')) 'White'
    Say ('   [4] ' + (T 'dns.off')) 'White'
    Say ('   [B] ' + (T 'back')) 'White'
    $k = Ask-Key (T 'choice') @('1', '2', '3', '4', 'B') 'B'
    $host_ = ''
    switch ($k) {
        '1' { $host_ = 'dns.adguard-dns.com' }
        '2' { $host_ = 'adblock.dns.mullvad.net' }
        '3' { $host_ = (Read-Host ('  ' + (T 'dns.hostprompt'))).Trim() }
        '4' {
            if (Set-AndroidSetting 'global' 'private_dns_mode' 'opportunistic') { Ok (T 'dns.offok') }
            return
        }
        'B' { return }
    }
    if ($host_ -notmatch '^[a-zA-Z0-9\.\-]+\.[a-zA-Z]{2,}$') { Warn (T 'dns.badhost'); return }
    $a = Set-AndroidSetting 'global' 'private_dns_specifier' $host_
    $b = Set-AndroidSetting 'global' 'private_dns_mode' 'hostname'
    if ($a -and $b) { Ok (T 'dns.ok' @($host_)) } else { Warn (T 'dns.fail') }
}

function Invoke-CecTweak {
    $cecOn = Get-CecSetting 'hdmi_cec_enabled'
    $wake = Get-CecSetting 'tv_wake_on_one_touch_play'
    $gCec = (Sh 'settings get global hdmi_control_enabled').Trim()
    $gWake = (Sh 'settings get global hdmi_control_auto_wakeup_enabled').Trim()
    Info (T 'cec.state' @([string]$cecOn, [string]$wake, $gCec, $gWake))
    Write-Wrapped (T 'cec.explain')
    Say ('   [1] ' + (T 'cec.nowake')) 'White'
    Say ('   [2] ' + (T 'cec.off')) 'White'
    Say ('   [3] ' + (T 'cec.on')) 'White'
    Say ('   [B] ' + (T 'back')) 'White'
    $k = Ask-Key (T 'choice') @('1', '2', '3', 'B') 'B'
    switch ($k) {
        '1' {
            $a = Set-CecSetting 'tv_wake_on_one_touch_play' '0'
            $b = Set-AndroidSetting 'global' 'hdmi_control_auto_wakeup_enabled' '0'
            if ($a -or $b) { Ok (T 'cec.done') } else { Warn (T 'cec.fail') }
        }
        '2' {
            $a = Set-CecSetting 'hdmi_cec_enabled' '0'
            $b = Set-AndroidSetting 'global' 'hdmi_control_enabled' '0'
            if ($a -or $b) { Ok (T 'cec.done') } else { Warn (T 'cec.fail') }
        }
        '3' {
            $a = Set-CecSetting 'hdmi_cec_enabled' '1'
            $b = Set-AndroidSetting 'global' 'hdmi_control_enabled' '1'
            [void](Set-CecSetting 'tv_wake_on_one_touch_play' '1')
            [void](Set-AndroidSetting 'global' 'hdmi_control_auto_wakeup_enabled' '1')
            if ($a -or $b) { Ok (T 'cec.done') } else { Warn (T 'cec.fail') }
        }
    }
}

function Invoke-Tweaks {
    if (-not (Ensure-Connected)) { return }
    while ($true) {
        Head (T 'tw.title')
        $valid = @('1', '3', '4', '5', 'B')
        Say ('   [1] ' + (T 'tw.dns')) 'White'
        if (Is-TvType) { Say ('   [2] ' + (T 'tw.cec')) 'White'; $valid += '2' }
        Say ('   [3] ' + (T 'tw.anim')) 'White'
        Say ('   [4] ' + (T 'tw.cache')) 'White'
        Say ('   [5] ' + (T 'tw.privacy')) 'White'
        Say ('   [B] ' + (T 'back')) 'White'
        $k = Ask-Key (T 'choice') $valid 'B'
        switch ($k) {
            '1' { Invoke-PrivateDns }
            '2' { Invoke-CecTweak }
            '3' {
                Say ('   [1] 0.5x   [2] ' + (T 'tw.anim.off') + '   [3] ' + (T 'tw.anim.normal')) 'White'
                $v = Ask-Key (T 'choice') @('1', '2', '3') '1'
                $val = '0.5'
                if ($v -eq '2') { $val = '0' } elseif ($v -eq '3') { $val = '1' }
                $n = 0
                foreach ($s in @('window_animation_scale', 'transition_animation_scale', 'animator_duration_scale')) { if (Set-AndroidSetting 'global' $s $val) { $n++ } }
                Ok (T 'tw.anim.done' @($n))
            }
            '4' {
                $o = Sh 'pm trim-caches 999G' 300
                Ok (T 'tw.cache.done')
            }
            '5' { Show-PrivacyChecklist }
            'B' { return }
        }
    }
}

# ---------------------------------------------------------------------------
#  Undo / restore
# ---------------------------------------------------------------------------
function Restore-ApkBackup([string]$pkg) {
    if (-not (Test-Path $Script:BackupRoot)) { return $false }
    # APK copies from this device's backups first (newest first), then from any other backup
    $devDir = Join-Path $Script:BackupRoot (Get-DeviceFolderName)
    $found = @(Get-ChildItem -Path $Script:BackupRoot -Recurse -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq $pkg -and $_.Parent.Name -eq 'apks' })
    $dirs = @(@($found | Where-Object { $_.FullName -like ($devDir + '*') } | Sort-Object FullName -Descending) +
              @($found | Where-Object { $_.FullName -notlike ($devDir + '*') } | Sort-Object CreationTime -Descending))
    foreach ($d in $dirs) {
        $files = @(Get-ChildItem -Path $d.FullName -Filter *.apk | ForEach-Object { $_.FullName })
        if ($files.Count -gt 0 -and (Install-ApkFiles $files $pkg)) { return $true }
    }
    return $false
}

function Undo-Entry($e) {
    $ok = $false
    $t = $e.Target
    switch ($e.Type) {
        'disable' {
            $o = Sh "pm enable --user 0 $t"
            if ($o -notmatch 'enabled') { $o = Sh "pm enable $t" }
            $ok = ($o -match 'new state: enabled|new state: default')
        }
        'enable' {
            $o = Sh "pm disable-user --user 0 $t"
            $ok = ($o -match 'disabled-user')
        }
        'remove' {
            $o = Sh "cmd package install-existing --user 0 $t"
            if ($o -notmatch '(?i)installed for user|success') { $o = Sh "pm install-existing $t" }
            $ok = ($o -match '(?i)installed for user|success')
            if (-not $ok) { $ok = Restore-ApkBackup $t }
            if (-not $ok) { Warn (T 'undo.noapk' @($t)) }
        }
        'restore' {
            $o = Sh "pm uninstall -k --user 0 $t"
            $ok = ($o -match 'Success')
        }
        'install' {
            $r = Adb @('uninstall', $t) 120
            $ok = ($r.Out -match 'Success')
        }
        'setting' {
            $parts = $t -split ':', 2
            if ($e.Old -eq 'null' -or $e.Old -eq '') { [void](Sh ('settings delete {0} {1}' -f $parts[0], $parts[1])) }
            else { [void](Sh ("settings put {0} {1} '{2}'" -f $parts[0], $parts[1], $e.Old)) }
            $ok = $true
        }
        'cec' {
            [void](Sh ('cmd hdmi_control cec_setting set {0} {1}' -f $t, $e.Old))
            $ok = ((Get-CecSetting $t) -eq $e.Old)
        }
        'mic' {
            $m = @{}
            foreach ($kv in ($e.Old -split ';')) { $pp = $kv -split '=', 2; if ($pp.Count -eq 2) { $m[$pp[0]] = $pp[1] } }
            $op = $m['op']; if (-not $op) { $op = 'default' }
            [void](Sh "appops set $t RECORD_AUDIO $op")
            if ($m['grant'] -eq 'true') { [void](Sh "pm grant $t android.permission.RECORD_AUDIO") }
            else { [void](Sh "pm revoke $t android.permission.RECORD_AUDIO") }
            $ok = $true
        }
        'bg' {
            $m = @{}
            foreach ($kv in ($e.Old -split ';')) { $pp = $kv -split '=', 2; if ($pp.Count -eq 2) { $m[$pp[0]] = $pp[1] } }
            $r1 = $m['rab']; if (-not $r1) { $r1 = 'default' }
            $r2 = $m['rib']; if (-not $r2) { $r2 = 'default' }
            [void](Sh "cmd appops set $t RUN_ANY_IN_BACKGROUND $r1")
            [void](Sh "cmd appops set $t RUN_IN_BACKGROUND $r2")
            if ((ConvertTo-Num $m['bucket']) -gt 0) { [void](Sh ('am set-standby-bucket ' + $t + ' ' + $m['bucket'])) }
            $ok = $true
        }
        'perm' { $ok = Undo-PermEntry $e }
        'micsys' {
            if ($e.Old -eq 'true') { [void](Sh 'cmd sensor_privacy enable 0 microphone') }
            else { [void](Sh 'cmd sensor_privacy disable 0 microphone') }
            $ok = $true
        }
        'home' {
            $back = $e.Old
            if (-not $back -or $back -eq $t -or $back -eq 'android') { $back = $Script:GoogleHome }
            $ok = Set-HomeApp $back $false
        }
    }
    if ($ok) {
        Ok (T 'undo.done' @($e.Type, $t))
        Log-Change 'undo' $e.Id '' '' 'ok'
    } else {
        Err (T 'undo.fail' @($e.Type, $t))
    }
}

function Invoke-Undo {
    if (-not (Ensure-Connected)) { return }
    Head (T 'undo.title')
    if (-not (Test-Path $Script:LogFile)) { Info (T 'undo.none'); return }
    $rows = @(Import-Csv -Path $Script:LogFile)
    $undone = @($rows | Where-Object { $_.Type -eq 'undo' } | ForEach-Object { $_.Target })
    $todo = @($rows | Where-Object { $_.Type -ne 'undo' -and $_.Result -eq 'ok' -and $_.Device -eq $Script:DeviceId -and ($undone -notcontains $_.Id) })
    if ($todo.Count -eq 0) { Info (T 'undo.none'); return }
    [array]::Reverse($todo)
    for ($i = 0; $i -lt $todo.Count; $i++) {
        Say ('    {0,3}) {1}  {2,-8} {3}' -f ($i + 1), $todo[$i].Time, $todo[$i].Type, $todo[$i].Target) 'Gray'
    }
    $k = Ask-Key ('[A] ' + (T 'undo.all') + '   [O] ' + (T 'undo.one') + '   [N] ' + (T 'undo.pick') + '   [B] ' + (T 'back')) @('A', 'O', 'N', 'B') 'B'
    if ($k -eq 'B') { return }
    if ($k -eq 'N') {
        $pick = Read-Host ('  ' + (T 'undo.pickprompt'))
        foreach ($tok in ($pick -split '[,\s]+')) {
            $n = 0
            if ([int]::TryParse($tok, [ref]$n) -and $n -ge 1 -and $n -le $todo.Count) { Undo-Entry $todo[$n - 1] }
        }
        return
    }
    foreach ($e in $todo) {
        if ($k -eq 'O' -and -not (Ask-YesNo (T 'undo.ask' @($e.Type, $e.Target)) $true)) { continue }
        Undo-Entry $e
    }
    Info (T 'undo.restartnote')
}

function Invoke-RestoreFromBackup {
    if (-not (Ensure-Connected)) { return }
    Head (T 'restore.title')
    $all = Get-BackupList
    if ($all.Count -eq 0) { Info (T 'restore.none'); return }
    $mine = @($all | Where-Object { $_.Mine })
    $showAll = $false
    if ($mine.Count -eq 0) { Warn (T 'restore.nonefordev'); $showAll = $true }
    $d = $null
    while (-not $d) {
        $list = $mine
        if ($showAll) { $list = $all }
        for ($i = 0; $i -lt $list.Count; $i++) {
            $tag = ''
            if ($list[$i].Mine) { $tag = '  [' + (T 'restore.thisdev') + ']' }
            Say ('    {0,2}) {1}   {2}{3}' -f ($i + 1), $list[$i].Created.ToString('yyyy-MM-dd HH:mm:ss'), $list[$i].Model, $tag) 'White'
        }
        if (-not $showAll -and $all.Count -gt $mine.Count) { Say ('   [A] ' + (T 'restore.showall')) 'White' }
        $pick = Read-Host ('  ' + (T 'restore.pick'))
        if (-not $showAll -and (Normalize-Key $pick) -eq 'A') { $showAll = $true; continue }
        $n = 0
        if (-not ([int]::TryParse($pick, [ref]$n)) -or $n -lt 1 -or $n -gt $list.Count) { return }
        $d = $list[$n - 1].Path
    }
    Info $d
    $wanted = @(Get-Content (Join-Path $d 'packages-enabled.txt') | ForEach-Object { $_.Trim() } | Where-Object { $_ -like 'package:*' } | ForEach-Object { $_.Substring(8) })
    $st = Get-PackageStates
    $fix = @()
    foreach ($p in $wanted) {
        $s = Get-State $st $p
        if ($s -eq 'disabled' -or $s -eq 'removed') { $fix += [pscustomobject]@{ Pkg = $p; State = $s } }
    }
    if ($fix.Count -eq 0) { Ok (T 'restore.nothing'); return }
    Info (T 'restore.count' @($fix.Count))
    $fix | ForEach-Object { Say ('    {0}  ({1})' -f $_.Pkg, (Get-StateText $_.State)) 'Gray' }
    if (-not (Ask-YesNo (T 'restore.confirm') $true)) { return }
    foreach ($f in $fix) {
        if ($f.State -eq 'disabled') {
            $o = Sh "pm enable --user 0 $($f.Pkg)"
            if ($o -notmatch 'enabled') { $o = Sh "pm enable $($f.Pkg)" }
        } else {
            $o = Sh "cmd package install-existing --user 0 $($f.Pkg)"
            if ($o -notmatch '(?i)installed for user|success') { $o = Sh "pm install-existing $($f.Pkg)" }
        }
        if ($o -match '(?i)enabled|installed for user|success') { Ok $f.Pkg } else { Err ('{0}: {1}' -f $f.Pkg, $o.Trim()) }
    }
    Info (T 'undo.restartnote')
}

# ---------------------------------------------------------------------------
#  ADB command console
# ---------------------------------------------------------------------------
$Script:AdbVerbs = @('shell', 'install', 'install-multiple', 'uninstall', 'push', 'pull', 'logcat', 'reboot', 'devices', 'connect', 'disconnect',
    'get-state', 'get-serialno', 'tcpip', 'usb', 'root', 'unroot', 'remount', 'sideload', 'bugreport', 'forward', 'reverse', 'pair', 'mdns', 'version', 'help', 'kill-server', 'start-server', 'backup', 'restore', 'jdwp', 'wait-for-device')
$Script:DangerRegex = '(?i)\b(uninstall|disable|disable-user|hide|suspend|clear|rm|rmdir|wipe|format|reboot|recovery|bootloader|fastboot|dd|mkfs|kill|killall|setprop|set-home-activity|revoke|install-existing|remount|root|tcpip|usb)\b|settings\s+(put|delete|reset)|role\s+(add|remove|clear|set)|appops\s+set|svc\s+|am\s+force-stop'

function Invoke-AdbStream([string]$argLine) {
    try { $p = Start-AdbProcess $argLine $true } catch { Err $_.Exception.Message; return }
    $oldTc = [Console]::TreatControlCAsInput
    [Console]::TreatControlCAsInput = $true
    try {
    $ot = $p.StandardOutput.ReadLineAsync()
    $et = $p.StandardError.ReadLineAsync()
    while ($true) {
        $did = $false
        if ($ot -ne $null -and $ot.IsCompleted) {
            $l = $ot.Result
            if ($l -eq $null) { $ot = $null } else { Write-Host $l; $ot = $p.StandardOutput.ReadLineAsync() }
            $did = $true
        }
        if ($et -ne $null -and $et.IsCompleted) {
            $l = $et.Result
            if ($l -eq $null) { $et = $null } else { Write-Host $l -ForegroundColor Yellow; $et = $p.StandardError.ReadLineAsync() }
            $did = $true
        }
        if ($ot -eq $null -and $et -eq $null) { break }
        if (-not $did) { Start-Sleep -Milliseconds 25 }
        try {
            if ([Console]::KeyAvailable) {
                $key = [Console]::ReadKey($true)
                if ($key.Key -eq 'Escape' -or (($key.Modifiers -band [ConsoleModifiers]::Control) -and $key.Key -eq 'C')) { try { $p.Kill() } catch { }; Warn (T 'con.stopped'); break }
            }
        } catch { }
    }
    [void]$p.WaitForExit(3000)
    } finally { [Console]::TreatControlCAsInput = $oldTc }
}

# Line input for the console. Ctrl+C or Esc on an empty line = leave the console (returns $null),
# Esc with text = clear the line, Up / Down = command history
function Read-ConsoleLine([string]$prompt, [System.Collections.ArrayList]$history) {
    Write-Host -NoNewline $prompt
    $buf = New-Object System.Text.StringBuilder
    $hi = $history.Count
    $oldTc = [Console]::TreatControlCAsInput
    [Console]::TreatControlCAsInput = $true
    try {
        while ($true) {
            $k = [Console]::ReadKey($true)
            if (($k.Modifiers -band [ConsoleModifiers]::Control) -and $k.Key -eq 'C') { Write-Host ''; return $null }
            switch ($k.Key) {
                'Enter' { Write-Host ''; return $buf.ToString() }
                'Escape' {
                    if ($buf.Length -eq 0) { Write-Host ''; return $null }
                    Write-Host -NoNewline (("`b" * $buf.Length) + (' ' * $buf.Length) + ("`b" * $buf.Length))
                    [void]$buf.Clear()
                }
                'Backspace' { if ($buf.Length -gt 0) { [void]$buf.Remove($buf.Length - 1, 1); Write-Host -NoNewline "`b `b" } }
                { $_ -eq 'UpArrow' -or $_ -eq 'DownArrow' } {
                    if ($history.Count -eq 0) { break }
                    if ($k.Key -eq 'UpArrow') { $hi = [Math]::Max(0, $hi - 1) } else { $hi = [Math]::Min($history.Count, $hi + 1) }
                    $new = ''; if ($hi -lt $history.Count) { $new = [string]$history[$hi] }
                    Write-Host -NoNewline (("`b" * $buf.Length) + (' ' * $buf.Length) + ("`b" * $buf.Length) + $new)
                    [void]$buf.Clear(); [void]$buf.Append($new)
                }
                default {
                    if ($k.KeyChar -and [int]$k.KeyChar -ge 32) { [void]$buf.Append($k.KeyChar); Write-Host -NoNewline $k.KeyChar }
                }
            }
        }
    } finally { [Console]::TreatControlCAsInput = $oldTc }
}

function Invoke-Console {
    if (-not (Ensure-Connected)) { return }
    Head (T 'con.title')
    Write-Wrapped (T 'con.warn') 'Yellow'
    Write-Wrapped (T 'con.help') 'Gray'
    if (-not (Ask-YesNo (T 'con.accept') $false)) { return }
    Say ('  ' + (T 'con.exit')) 'DarkGray'
    $hist = New-Object System.Collections.ArrayList
    while ($true) {
        $line = Read-ConsoleLine ('  adb ' + $Script:Serial + ' > ') $hist
        if ($line -eq $null) { return }
        $line = $line.Trim()
        if ($line -eq '') { continue }
        if ($hist.Count -eq 0 -or $hist[$hist.Count - 1] -ne $line) { [void]$hist.Add($line) }
        if (@('exit', 'quit', 'q', 'back', 'b') -contains $line.ToLower()) { return }
        if ($line -match '^(?i)adb\s+') { $line = $line -replace '^(?i)adb\s+', '' }
        $first = ($line -split '\s+')[0].ToLower()
        if ($first -eq 'shell' -and $line -match '^(?i)shell\s*$') { Warn (T 'con.nointeractive'); continue }
        if ($line -match '(?i)^-s\s') { Warn (T 'con.nos'); continue }
        if ($line -match $Script:DangerRegex) {
            Warn (T 'con.danger')
            if (-not (Ask-YesNo (T 'con.runanyway') $false)) { continue }
        }
        try { Add-Content -Path $Script:HistoryFile -Value ('{0}  {1}  {2}' -f (Get-Date -Format 's'), $Script:Serial, $line) -Encoding UTF8 } catch { }
        if ($Script:AdbVerbs -contains $first) {
            $argLine = '-s ' + (ConvertTo-ArgString @($Script:Serial)) + ' ' + $line
        } else {
            $argLine = '-s ' + (ConvertTo-ArgString @($Script:Serial)) + ' shell ' + (ConvertTo-ArgString @($line))
        }
        Invoke-AdbStream $argLine
    }
}

# ---------------------------------------------------------------------------
#  Main menu
# ---------------------------------------------------------------------------
$Script:Languages = @(
    @('en', 'English'),
    @('zh', '中文（简体） (Chinese)'),
    @('hi', 'हिन्दी (Hindi)'),
    @('es', 'Español'),
    @('fr', 'Français'),
    @('bn', 'বাংলা (Bengali)'),
    @('pt', 'Português'),
    @('ru', 'Русский'),
    @('id', 'Bahasa Indonesia'),
    @('de', 'Deutsch'),
    @('ja', '日本語 (Japanese)'),
    @('tr', 'Türkçe'),
    @('vi', 'Tiếng Việt'),
    @('ko', '한국어 (Korean)'),
    @('it', 'Italiano'),
    @('pl', 'Polski'),
    @('uk', 'Українська'),
    @('th', 'ไทย (Thai)')
)

function Select-Language {
    $cfg = Load-Config
    $def = $cfg.Lang
    if (-not $def) { $def = 'en' }
    Write-Host ''
    Say '  Language / Idioma / Langue / Sprache / Язык / 语言' 'Cyan'
    $defIdx = 1
    for ($i = 0; $i -lt $Script:Languages.Count; $i++) {
        $mark = ''
        if ($Script:Languages[$i][0] -eq $def) { $mark = '  *'; $defIdx = $i + 1 }
        Say ('   [{0,2}] {1}{2}' -f ($i + 1), $Script:Languages[$i][1], $mark) 'White'
    }
    if (-not $env:WT_SESSION) { Say '  Hindi / Bengali / Thai: use "Start-ATools (Windows Terminal).cmd" if letters show as boxes.' 'DarkGray' }
    $a = Read-Host ('  1-{0} (Enter = {1})' -f $Script:Languages.Count, $defIdx)
    $n = $defIdx
    if (-not [string]::IsNullOrWhiteSpace($a)) { [void][int]::TryParse($a.Trim(), [ref]$n) }
    if ($n -lt 1 -or $n -gt $Script:Languages.Count) { $n = $defIdx }
    $Script:Lang = $Script:Languages[$n - 1][0]
    $cfg.Lang = $Script:Lang
    Save-Config $cfg
}

function Show-MainMenu {
    while ($true) {
        Head (T 'app.title')
        Say ('  ' + (T 'main.devtype' @((T ('dev.' + $Script:DevType + '.short'))))) 'Cyan'
        if ($Script:Serial -and (Test-Connected)) {
            Say ('  ' + (T 'main.connected' @($Script:Model, $Script:Serial, $Script:AndroidVer))) 'Green'
        } else {
            Say ('  ' + (T 'main.notconnected')) 'Yellow'
        }
        Write-Host ''
        Say ('   [1] ' + (T 'main.connect')) 'White'
        Say ('   [2] ' + (T 'main.scan')) 'White'
        Say ('   [3] ' + (T 'main.list')) 'White'
        Say ('   [4] ' + (T 'main.install')) 'White'
        Say ('   [5] ' + (T 'main.apk')) 'White'
        Say ('   [F] ' + (T 'main.files')) 'White'
        if (Is-TvType) { Say ('   [6] ' + (T 'main.home')) 'White' }
        Say ('   [7] ' + (T 'main.tweaks')) 'White'
        Say ('   [M] ' + (T 'main.mic')) 'White'
        Say ('   [P] ' + (T 'main.perms')) 'White'
        Say ('   [G] ' + (T 'main.bg')) 'White'
        Say ('   [N] ' + (T 'main.net')) 'White'
        if (Is-TvType) { Say ('   [W] ' + (T 'main.wake')) 'White' }
        Say ('   [K] ' + (T 'main.remote')) 'White'
        Say ('   [O] ' + (T 'main.open')) 'White'
        Say ('   [8] ' + (T 'main.backup')) 'White'
        Say ('   [9] ' + (T 'main.undo')) 'White'
        Say ('   [0] ' + (T 'main.restore')) 'White'
        Say ('   [C] ' + (T 'main.console')) 'White'
        Say ('   [E] ' + (T 'main.emergency')) 'Yellow'
        Say ('   [R] ' + (T 'main.reboot')) 'White'
        Say ('   [D] ' + (T 'main.changedev')) 'White'
        Say ('   [L] ' + (T 'main.lang')) 'White'
        Say ('   [Q] ' + (T 'main.quit')) 'White'
        $valid = @('1', '2', '3', '4', '5', 'F', '7', 'M', 'P', 'G', 'N', 'K', 'O', '8', '9', '0', 'C', 'E', 'R', 'D', 'L', 'Q')
        if (Is-TvType) { $valid += '6'; $valid += 'W' }
        $k = Ask-Key (T 'choice') $valid ''
        switch ($k) {
            '1' { [void](Connect-TV) }
            '2' { Invoke-AppScan; Pause-Here }
            '3' { Invoke-AppList }
            '4' { Invoke-Installer }
            '5' { Invoke-ApkInstall; Pause-Here }
            'F' { Invoke-SendFiles; Pause-Here }
            '6' { Invoke-Launcher }
            '7' { Invoke-Tweaks }
            'M' { Invoke-Microphone }
            'P' { Invoke-Permissions }
            'G' { Invoke-Background }
            'N' { Invoke-NetUsage }
            'W' { Invoke-WakeCheck }
            'K' { Invoke-Remote }
            'O' { Invoke-OpenApp }
            '8' { Invoke-Backup; Pause-Here }
            '9' { Invoke-Undo; Pause-Here }
            '0' { Invoke-RestoreFromBackup; Pause-Here }
            'C' { Invoke-Console }
            'E' { Invoke-Emergency }
            'R' { Invoke-Restart }
            'D' { Select-DevType }
            'L' { Select-Language }
            'Q' { return }
        }
    }
}

# ---------------------------------------------------------------------------
#  Device type, other TV systems, privacy checklists, restart
# ---------------------------------------------------------------------------
$Script:DevMenu = @('tv', 'yaos', 'salute', 'fire', 'phone', 'other')

function Select-DevType {
    $cfg = Load-Config
    $def = $cfg.DevType
    if (-not $def) { $def = 'tv' }
    $prev = $Script:DevType
    $Script:DevType = 'tv'    # texts about TVs must not be rewritten for phones here
    while ($true) {
        Head (T 'dev.title')
        $defIdx = [array]::IndexOf($Script:DevMenu, $def) + 1
        if ($defIdx -lt 1) { $defIdx = 1 }
        for ($i = 0; $i -lt $Script:DevMenu.Count; $i++) {
            $mark = ''
            if ($i + 1 -eq $defIdx) { $mark = '  *' }
            Say ('   [{0}] {1}{2}' -f ($i + 1), (T ('dev.' + $Script:DevMenu[$i])), $mark) 'White'
        }
        $a = Read-Host ('  1-{0} (Enter = {1})' -f $Script:DevMenu.Count, $defIdx)
        $n = $defIdx
        if (-not [string]::IsNullOrWhiteSpace($a)) { if (-not [int]::TryParse($a.Trim(), [ref]$n)) { $n = $defIdx } }
        if ($n -lt 1 -or $n -gt $Script:DevMenu.Count) { $n = $defIdx }
        $sel = $Script:DevMenu[$n - 1]
        if ($sel -eq 'other') { Show-OtherOs; continue }
        Set-DevType $sel
        return
    }
}

function Show-OtherOs {
    Head (T 'other.title')
    Write-Wrapped (T 'other.why')
    Write-Host ''
    foreach ($k in @('other.tizen', 'other.webos', 'other.roku', 'other.vidaa')) { Write-Wrapped (T $k) 'White'; Write-Host '' }
    Write-Wrapped (T 'other.router') 'Green'
    Write-Wrapped (T 'other.android') 'Cyan'
    Pause-Here
}

function Show-PrivacyChecklist {
    Head (T 'tw.privacy')
    if ($Script:DevType -ne 'phone') {
        foreach ($i in 1..6) { Write-Wrapped (T ('priv.' + $i)) }
        return
    }
    $b = ([string]$Script:Brand).ToLower()
    $keys = @()
    if ($b -match 'samsung') { $keys += 'privp.samsung' }
    if ($b -match 'xiaomi|redmi|poco') { $keys += 'privp.xiaomi' }
    if ($b -match 'oppo|realme|oneplus') { $keys += 'privp.oppo' }
    if ($b -match 'vivo|iqoo') { $keys += 'privp.vivo' }
    if ($b -match 'tecno|infinix|itel|transsion') { $keys += 'privp.transsion' }
    if ($keys.Count -eq 0) { $keys = @('privp.samsung', 'privp.xiaomi', 'privp.oppo', 'privp.vivo', 'privp.transsion') }
    foreach ($k in $keys) { Write-Wrapped (T $k) 'White'; Write-Host '' }
    Write-Wrapped (T 'privp.general') 'Green'
}

# Android writes disabled-app settings to storage with a delay: restarting too early loses them
function Invoke-Restart {
    if (-not (Ensure-Connected)) { return }
    if (-not (Ask-YesNo (T 'reboot.confirm') $true)) { return }
    [void](Sh 'sync' 30)
    if ($Script:ChangedThisSession) {
        Info (T 'reboot.sync')
        for ($i = 15; $i -gt 0; $i--) { Write-Host ("`r  $i  ") -NoNewline; Start-Sleep -Seconds 1 }
        Write-Host ''
        [void](Sh 'sync' 30)
    }
    [void](Adb @('reboot') 20)
    Info (T 'reboot.done')
}

# ---------------------------------------------------------------------------
#  Start
# ---------------------------------------------------------------------------
Set-WindowIcon
Ensure-Shortcut
Select-Language
Select-DevType
# Quietly reconnect (no questions) if ADB is already here: last network device of this type, or a USB device
$cfg0 = Load-Config
if ((Test-Path (Join-Path $Script:ToolsDir 'adb.exe')) -or (Get-Command adb.exe -ErrorAction SilentlyContinue)) {
    if (Initialize-Adb) {
        if ($cfg0.LastTarget -and (-not $cfg0.LastTargetType -or $cfg0.LastTargetType -eq $Script:DevType)) {
            Info (T 'start.reconnect' @($cfg0.LastTarget))
            [void](Try-Connect $cfg0.LastTarget $true)
        }
        if (-not (Test-Connected)) {
            $usb = @(Split-Lines (Invoke-AdbRaw @('devices') 10).Out | Where-Object { $_ -match '^(\S+)\s+device$' -and $_ -notmatch ':\d+\s' } | ForEach-Object { ($_ -split '\s+')[0] })
            if ($usb.Count -gt 0) { $Script:Serial = $usb[0]; Get-DeviceInfo; After-Connect }
        }
    }
}
Show-MainMenu
if ($Script:Adb) {
    if ($Script:Serial -match ':\d+$') { [void](Invoke-AdbRaw @('disconnect', $Script:Serial) 10) }
    [void](Invoke-AdbRaw @('kill-server') 10)
    try { [void][AToolsExit]::Cleanup() } catch { }
}
Write-Wrapped (T 'bye') 'Yellow' 2
Pause-Here
