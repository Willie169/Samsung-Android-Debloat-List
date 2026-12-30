# Samsung Android Debloat List

This repo contains the list of apps I uninstalled on my Samsung Galaxy S24+ (SM-S9260) Android 16 One UI 8 device, and other settings, useful commands, etc. Even if you are not using Samsung phone, many parts of this repo still apply. For network connection configurations, which is also important for privacy, refer to my [**android-privacy-network-connection-configurations**](https://github.com/Willie169/android-privacy-network-connection-configurations) repo.

## Table of Contents

* [Usage](#usage)
* [App Managers](#app-managers)
* [Browsers](#browsers)
* [Disabled/Uninstalled](#disableduninstalled)
* [Not Disabled/Uninstalled](#not-disableduninstalled)
* [Non-ADB Settings](#non-adb-settings)
* [ADB Settings](#adb-settings)
* [Useful ADB Commands](#useful-adb-commands)
* [My Current Status](#my-current-status)
* [Credits](#credits)

## Usage

**Use at your own risk. I, as well as all projects mentioned or used in this guide, am not responsible for any data loss, boot loop, bricking, or any other damage caused by following this guide or doing other operations due to or related to the guide. This project is licensed under GPL 3.0. See [LICENSE.txt](LICENSE.txt) for the legal code.**

You can use ADB, on phone via [Shizuku](https://github.com/thedjchi/Shizuku) or adb pair on Termux or from a computer via [Android SDK Platform Tools](https://developer.android.com/tools/releases/platform-tools), or root, or other apps utilizing them, such as a terminal app with `rish` and `rish_shizuku.dex` provided by Shizuku, [Hail](https://github.com/aistra0528/Hail) with Shizuku, or [Canta](https://github.com/samolego/Canta) with Shizuku, on phone, or [Universal Android Debloater Next Generation](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) from a computer, to disable (`pm disable --user 0 <package_name>`), enable (`pm enable --user 0 <package_name>`), uninstall (`pm uninstall --user 0 <package_name>`), and reinstall (for system apps) (`pm install-existing --user 0 <package_name>`) apps.

Shizuku is an Android app that allows other apps to use system-level APIs that require ADB/root privileges. I recommend using [thedjchi's fork](https://github.com/thedjchi/Shizuku) fork and manage its installation using [Obtainium](https://github.com/ImranR98/Obtainium). Please visit the [official wiki](https://github.com/thedjchi/Shizuku/wiki) and [thedjchi's repo](https://github.com/thedjchi/Shizuku) for setup, info, troubleshooting steps, etc.

My debloat list and settings recommendations aim to
- increase system performance,
- decrease battery drain,
- enhance privacy,
- enhance security, and
- save space
without breaking the user experience.

The list is provided in five formats:
- Raw list: [raw.txt](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/raw.txt)
- ADB disable command: [disable.sh](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/disable.sh)
- ADB uninstall command: [uninstall.sh](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/uninstall.sh)
- Hail: [hail.txt](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/hail.txt)
- Canta: [canta.json](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/canta.json)

ADB disable and uninstall commands can be used directly in ADB shell. For example,
```
cat disable.sh | adb shell
cat disable.sh | rish
cat uninstall.sh | adb shell
cat uninstall.sh | rish
```
They will disable/uninstall for all users. Work profile is typically user 10 or 11. Make changes if you want. 

Hail format can be used in [Hail](https://github.com/aistra0528/Hail) (`com.aistra.hail`) from [GitHub release](https://github.com/aistra0528/Hail) or [F-Droid](https://f-droid.org/packages/com.aistra.hail) to disable apps. The steps are as follows:
1. Start Shizuku.
2. Copy the content of [hail.txt](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/hail.txt).
2. Make changes if you want.
2. Open Hail, go to `Settings > Work mode` and select `Shizuku - Disable`.
2. Click `Allow all the time` in `Allow Hail to access Shizuku` pop-up.
2. Go to `Home`, click three dots at the top right corner, click `Import app > Import from Clipboard`.

Canta format can be used in [Canta](https://github.com/samolego/Canta) (`io.github.samolego.canta`) from [GitHub release](https://github.com/samolego/Canta) or [F-Droid](https://f-droid.org/packages/io.github.samolego.canta) to uninstall apps. The steps are as follows:
1. Start Shizuku.
2. Copy the content of [canta.json](https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/canta.json).
2. Make changes if you want.
2. Open Canta, go to `3 dots > Presets > Import preset > Import from Clipboard`.
2. Click `Apply Preset` under `Samsung Android Debloat List`.
2. Pull down to reload.
2. Expand `Selected apps` menu on the top.
2. Click the trash bin icon at the bottom-right corner.
2. Click `Grant permission to Canta in Shizuku`.
2. Click `Allow all the time` in `Allow Canta to access Shizuku` pop-up.
2. Click `Ok`.

Reboot your phone after execution. If any app you disabled/uninstalled is back automatically, disable/uninstall them and reboot again. If they persist, it's probably for a reason and I suggest to leave them there.

User apps are typically not listed here since it can be disabled/uninstalled normally.

Go to [App Managers](#app-managers) for recommended app managers to install and automatically update apps and [Browsers](#browsers) for recommend browsers.

Go to [Disabled/Uninstalled](#disableduninstalled) for a non-exhaustive list of apps disabled/uninstalled in the list, some of which with my recommended alternatives.

Go to [Not Disabled/Uninstalled](#not-disableduninstalled) for a non-exhaustive list of apps not disabled/uninstalled in the list, some of which with my recommended alternatives and/or reasons.

Samsung text-to-speech engine (`com.samsung.SMT`), SamsungTTS US English Voice 1 (`com.samsung.SMT.lang_en_us_l03`), SamsungTTS 简体中文 语音 1 (`com.samsung.SMT.lang_zh_cn_l02`), SamsungTTS Cantonese Voice 1 (`com.samsung.SMT.lang_zh_hk_f00`), and SamsungTTS Taiwanese Mandarin Voice 1 (`com.samsung.SMT.lang_zh_tw_f00`) are disabled/uninstalled in the list. I recommend using [SherpaTTS](https://github.com/woheller69/ttsEngine) (`org.woheller69.ttsengine`) from [GitHub release](https://github.com/woheller69/ttsEngine) or [F-Droid](https://f-droid.org/packages/org.woheller69.ttsengine) or [Translator / Offline Translator](https://github.com/DavidVentura/offline-translator) (`dev.davidv.translator`) from [GitHub release](https://github.com/DavidVentura/offline-translator) or [F-Droid](https://f-droid.org/packages/dev.davidv.translator), which can be set in Accessibility > TalkBack > Settings > Text-to-speech > Preferred engine,  because they don't collect your data and use Piper or Coqui voices, which I think is of better quality than Speech Recognition and Synthesis from Google (`com.google.android.tts`) and Samsung text-to-speech engine (`com.samsung.SMT`). However, pre-installed voices differ across regions. Since they all start with `com.samsung.SMT.lang_`, you can disable them with the ADB command:
```
for pkg in $(pm list packages --user 0 | grep 'package:com.samsung.SMT.lang_' | sed 's/^package://'); do
pm disable --user 0 $pkg
done
```
and uninstall them with the ADB command:
```
for pkg in $(pm list packages --user 0 | grep 'package:com.samsung.SMT.lang_' | sed 's/^package://'); do
pm uninstall --user 0 $pkg
done
```

Go to [Non-ADB Settings](#non-adb-settings) and [ADB Settings](#adb-settings) section for some recommended settings.

Go to my [Android-Non-Root](https://github.com/Willie169/Android-Non-Root) for more Android guides.

## App Managers

I recommend the following app managers to install and automatically update apps:
- [Obtainium](https://github.com/ImranR98/Obtainium) (`dev.imranr.obtainium`) from [GitHub release](https://github.com/ImranR98/Obtainium) for almost all apps. It supports various sources such as GitHub, GitLab, and Codeberg releases, [APKPure](https://apkpure.com), [Uptodown](https://en.uptodown.com), F-Droid official and third-party repos, [Tencent App Store](https://sj.qq.com), direct links, etc. with many useful features such as filtering APKs by Regex. Some crowdsourced app configurations are available in [official site](https://apps.obtainium.imranr.dev)
- [Droid-fy](https://github.com/Droid-ify/client) (`com.looker.droidify`) from [GitHub release](https://github.com/Droid-ify/client) or [F-Droid](https://f-droid.org/packages/com.looker.droidify) for apps from F-Droid official and third-party repos.
- [FFUpdater](https://github.com/Tobi823/ffupdater) from [GitHub release](https://github.com/Tobi823/ffupdater) for some browsers, Thunderbird, and Orbot
- [Aurora Store](https://gitlab.com/AuroraOSS/AuroraStore) (`com.aurora.store`) from [GitLab release](https://gitlab.com/AuroraOSS/AuroraStore) or [F-Droid](https://f-droid.org/packages/com.aurora.store) for apps from Google Play Store.
- Google Play Store, which requires a Google account, for apps from it, for people who agree the compromises come with it.

F-Droid official and third-party repos are hereafter referred to as F-Droid, and apps from F-Droid third-party repos are provided with Droid-fy deeplinks of the form
```
https://droidify.app/app/?id=<pkg_name>&repo_address=<repo>
```
To use it at other F-Droid client, add `<repo>` and find the app with package name `<pkg_name>`. To use it at Obtainium, paste `<repo>` in App source URL, select F-Droid third-party repo in Override source, and `<pkg_name>` in App ID or name *.

## Browsers

- [IronFox](https://gitlab.com/ironfox-oss/IronFox) from [GitLab release](https://gitlab.com/ironfox-oss/IronFox) (recommended) or [F-Droid](https://droidify.app/app/?id=org.ironfoxoss.ironfox&repo_address=https://fdroid.ironfoxoss.org/fdroid/repo)
- [Fennec F-Droid](https://gitlab.com/relan/fennecbuild) from [F-Droid](https://f-droid.org/packages/org.mozilla.Fennec_fdroid)
- [Firefox](https://github.com/mozilla-mobile/firefox-android) (`org.mozilla.firefox`) from [Obtainium](https://apps.obtainium.imranr.dev/apps?category=browser) (recommended), FFUpdater, or [Google Play Store](https://play.google.com/store/apps/details?id=org.mozilla.firefox)
- [Tor Browser](https://gitlab.torproject.org/tpo/applications/tor-browser) from [F-Droid](https://droidify.app/app/?id=org.torproject.torbrowser&repo_address=https://guardianproject.info/fdroid/archive) (recommended), FFUpdater, or [Google Play Store](https://play.google.com/store/apps/details?id=org.torproject.torbrowser)
- [Cromite](https://github.com/uazo/cromite) (`org.cromite.cromite`) from [GitHub release](https://github.com/uazo/cromite) (recommended), FFUpdater, or [F-Droid](https://droidify.app/app/?id=org.cromite.cromite&repo_address=https://www.cromite.org/fdroid/repo)
- [Brave](https://github.com/brave/brave-browser) (`com.brave.browser`) from [Obtainium](https://apps.obtainium.imranr.dev/apps?category=browser) (recommended), FFUpdater, [F-Droid](https://droidify.app/app/?id=com.brave.browser&repo_address=https://brave-browser-apk-release.s3.brave.com/fdroid/repo), or [Google Play Store](https://play.google.com/store/apps/details?id=com.brave.browser)
- [Titanium Browser for Android](https://github.com/jqssun/android-titanium-browser) from [GitHub release](https://github.com/jqssun/android-titanium-browser) (recommended) or [Google Play Store](https://play.google.com/store/apps/details?id=io.github.jqssun.helium)

Refer to my [combinedfox](https://github.com/Willie169/combinedfox) repo for more information.

## Disabled/Uninstalled

This is a non-exhaustive list of apps disabled/uninstalled in the list, some of which with my recommended alternatives.

- Android Switch (`com.google.android.apps.restore`)
- Android System Intelligence (`com.google.android.as`)
- AudioMirroring (`com.samsung.android.audiomirroring`)
- Bixby (`com.samsung.android.bixby.agent`), Bixby Vision (`com.samsung.android.visionintelligence`), BixbyVision Framework (`com.samsung.android.bixbyvision.framework`), and Voice wake-up (`com.samsung.android.bixby.wakeup`)
- Camera (`com.sec.android.app.camera`), Filter Provider (`com.samsung.android.provider.filterprovider`), and SmartFaceService (`com.samsung.android.smartface`): [Open Camera](https://sourceforge.net/p/opencamera/code) (`net.sourceforge.opencamera`) from [SourceForge](https://sourceforge.net/projects/opencamera/files) or [F-Droid](https://f-droid.org/packages/net.sourceforge.opencamera), [QR Scanner (PFA)](https://github.com/SecUSo/privacy-friendly-qr-scanner) from [GitHub release](https://github.com/SecUSo/privacy-friendly-qr-scanner) or [F-Droid](https://f-droid.org/packages/com.secuso.privacyFriendlyCodeScanner), [CircleToSearch](https://github.com/AKS-Labs/CircleToSearch) (`com.akslabs.circletosearch`) from [GitHub release](https://github.com/AKS-Labs/CircleToSearch) or [F-Droid](https://f-droid.org/packages/com.akslabs.circletosearch). Note that if you disable/uninstall Filter Provider (`com.samsung.android.provider.filterprovider`) but still use Camera (`com.sec.android.app.camera`), Camera (`com.sec.android.app.camera`) may crash.
- Chrome (`com.android.chrome`): See [Browsers](#browsers).
- Clipboard edge (`com.samsung.android.app.clipboardedge`): [SmartEdge](https://github.com/Imtiaz-Official/Smart-Edge) (`com.imi.smartedge.sidebar.panel`) from [GitHub release](https://github.com/Imtiaz-Official/Smart-Edge) or [F-Droid](https://f-droid.org/packages/com.imi.smartedge.sidebar.panel).
- Digital Wellbeing (`com.samsung.android.forest`): [Mindful](https://github.com/akaMrNagar/Mindful) (`com.mindful.android`).
- Drawing assist (`com.samsung.android.app.sketchbook`)
- Dynamic System Updates (`com.android.dynsystem`): It's not usable on this device after all.
- Galaxy Store (`com.sec.android.app.samsungapps`): It requires a Samsung account. You can retrieve some of its apps from [APKPure](https://apkpure.com), [Uptodown](https://en.uptodown.com), [APKMirror](https://www.apkmirror.com), etc. and manage or track them with [Obtainium](https://github.com/ImranR98/Obtainium).
- Galaxy Themes (`com.samsung.android.themestore`)
- Gallery (`com.sec.android.gallery3d`), Gallery (`com.samsung.android.widget.pictureframe`), Gallery stories (`com.samsung.storyservice`), CMHProvider (`com.samsung.cmh`), FaceService (`com.samsung.faceservice`), Editor Lite (`com.samsung.app.newtrim`), Galaxy editing service (`com.samsung.android.globalpostprocmgr`), and Photo Editor (`com.sec.android.mimage.photoretouching`): [Fossify Gallery](https://github.com/FossifyOrg/Gallery) (`org.fossify.gallery`) from [GitHub release](https://github.com/FossifyOrg/Gallery) or [F-Droid](https://f-droid.org/packages/org.fossify.gallery), [Image Toolbox](https://github.com/T8RIN/ImageToolbox) (`ru.tech.imageresizershrinker`) from [GitHub release](https://github.com/T8RIN/ImageToolbox) or [F-Droid](https://apt.izzysoft.de/fdroid/index/apk/ru.tech.imageresizershrinker). Note that disabling or uninstalling them will make you unable to preview photos in Camera (`com.sec.android.app.camera`).
- Game Booster (`com.samsung.android.game.gametools`)
- Gemini (`com.google.android.apps.bard`): [Gemini website](https://gemini.google.com/app) with browser's "Add to Home screen".
- Gmail (`com.google.android.gm`): [Thunderbird](https://github.com/thunderbird/thunderbird-android) (`net.thunderbird.android`) from [GitHub release](https://github.com/thunderbird/thunderbird-android), FFUpdater, or [F-Droid](https://f-droid.org/packages/net.thunderbird.android), [Proton Mail](https://github.com/ProtonMail/android-mail) (`ch.protonmail.android`) from [GitHub release](https://github.com/ProtonMail/android-mail) or [Google Play Store](https://play.google.com/store/apps/details?id=ch.protonmail.android), [Tuta Mail](https://github.com/tutao/tutanota) (`de.tutao.tutanota`) from [GitHub release](https://github.com/tutao/tutanota), [F-Droid](https://f-droid.org/packages/de.tutao.tutanota), or [Google Play Store](https://play.google.com/store/apps/details?id=de.tutao.tutanota).
- Google (`com.google.android.googlequicksearchbox`): [CircleToSearch](https://github.com/AKS-Labs/CircleToSearch) (`com.akslabs.circletosearch`) from [GitHub release](https://github.com/AKS-Labs/CircleToSearch) or [F-Droid](https://f-droid.org/packages/com.akslabs.circletosearch), and see [Browsers](#browsers).
- Google Location History (`com.google.android.gms.location.history`)
- Google Messages (`com.google.android.apps.messaging`), ContactKeys Storage (`com.android.providers.contactkeys`), Contacts (`com.samsung.android.app.contacts`), Choose a picture (`com.android.avatarpicker`), and Phone (`com.samsung.android.dialer`): [Fossify Messages](https://github.com/FossifyOrg/Messages) (`org.fossify.messages`) from [GitHub release](https://github.com/FossifyOrg/Messages) or [F-Droid](https://f-droid.org/packages/org.fossify.messages), [Fossify Contacts](https://github.com/FossifyOrg/Contacts) (`org.fossify.contacts`) from [GitHub release](https://github.com/FossifyOrg/Contacts) or [F-Droid](https://f-droid.org/packages/org.fossify.contacts), [Fossify Phone](https://github.com/FossifyOrg/Phone) (`org.fossify.phone`) from [GitHub release](https://github.com/FossifyOrg/Phone) or [F-Droid](https://f-droid.org/packages/org.fossify.phone).
- Hey Google Hotword (`com.android.hotwordenrollment.xgoogle`) and OK Google Hotword (`com.android.hotwordenrollment.okgoogle`)
- Interpreter (`com.samsung.android.app.interpreter`)
- Link to Windows (`com.microsoft.appmanager`) and Link to Windows Service (`com.samsung.android.mdx`): [RustDesk](https://github.com/rustdesk/rustdesk) (`com.carriez.flutter_hbb`) from [GitHub release](https://github.com/rustdesk/rustdesk) or [F-Droid](https://f-droid.org/packages/com.carriez.flutter_hbb).
- Live Transcribe & Sound Notifications (`com.google.audio.hearing.visualization.accessibility.scribe`): This is not done on-device for non-Pixel Android devices according to [THE NEW OIL's Mobile Devices: Settings](https://thenewoil.org/en/guides/most-important/mobile-settings).
- Meet (`com.google.android.apps.tachyon`)
- Meta App Installer (`com.facebook.system`), Meta App Manager (`com.facebook.appmanager`), and Meta Services (`com.facebook.services`): Disabling them won't affect Facebook (`com.facebook.katana`), Messenger (`com.facebook.orca`), or any other app.
- Microsoft SwiftKey Keyboard (`com.touchtype.swiftkey`) and Microsoft SwiftKey Factory Settings (`com.swiftkey.swiftkeyconfigurator`): Gboard (`com.google.android.inputmethod.latin`) from [Google Play Store](https://play.google.com/store/apps/details?id=com.google.android.inputmethod.latin) patched with [Morphe](https://github.com/MorpheApp/morphe-manager) (`app.morphe.manager`) from [GitHub release](https://github.com/MorpheApp/morphe-manager). Refer to my [morphe-patch-selections](https://github.com/Willie169/morphe-patch-selections) repo for my Morphe patch selections.
- Modes and Routines (`com.samsung.android.app.routines`)
- NFC (`com.samsung.android.nfc`)
- Neayby Service (`com.samsung.android.allshare.service.mediashare`), Nearby devices (`com.samsung.android.mydevice`), Nearby device scanning (`com.samsung.android.easysetup`), Nearby device scanning agent (`com.samsung.android.beaconmanager`)
- OneDrive (`com.microsoft.skydrive`)
- PrintSpooler (`com.android.printspooler`)
- ProxyHandler (`com.android.proxyhandler`)
- Quick Share (`com.samsung.android.app.sharelive`), Quick Share Agent (`com.samsung.android.aware.service`), Quick Share Connectivity (`com.samsung.android.mdx.kit`): [LocalSend](https://github.com/localsend/localsend) (`org.localsend.localsend_app`) from [GitHub release](https://github.com/localsend/localsend) or [F-Droid](https://f-droid.org/packages/org.localsend.localsend_app) and AlterSend (`com.altersend.mobile`) from [GitHub release](https://github.com/denislupookov/altersend).
- Samsung Cloud (`com.samsung.android.scloud`)
- Samsung Cloud Assistant (`com.samsung.android.scpm`): Disabling or uninstalling it may cause Sound quality and effects (`com.sec.android.app.soundalive`) to crash. Both are disabled/uninstalled in the list. If you use Sound quality and effects, enable both of them.
- Samsung DeX Home (`com.sec.android.app.desktoplauncher`) and Samsung DeX (`com.sec.android.desktopmode.uiservice`)
- Samsung Messages (`com.samsung.android.messaging`): It has been discontinued.
- Samsung Pass (`com.samsung.android.samsungpass`) and Autofill with Samsung Pass (`com.samsung.android.samsungpassautofill`): [Bitwarden](https://github.com/bitwarden/android) (`com.x8bit.bitwarden`) from [GitHub release](https://github.com/bitwarden/android) or [F-Droid](https://droidify.app/app/?id=com.x8bit.bitwarden&repo_address=https://mobileapp.bitwarden.com/fdroid/repo).
- Samsung PaymentFramework (`com.samsung.android.spayfw`), `com.samsung.android.knox.mpos`
- Samsung text-to-speech engine (`com.samsung.SMT`), SamsungTTS US English Voice 1 (`com.samsung.SMT.lang_en_us_l03`), SamsungTTS 简体中文 语音 1 (`com.samsung.SMT.lang_zh_cn_l02`), SamsungTTS Cantonese Voice 1 (`com.samsung.SMT.lang_zh_hk_f00`), and SamsungTTS Taiwanese Mandarin Voice 1 (`com.samsung.SMT.lang_zh_tw_f00`): [SherpaTTS](https://github.com/woheller69/ttsEngine) (`org.woheller69.ttsengine`) from [GitHub release](https://github.com/woheller69/ttsEngine) or [F-Droid](https://f-droid.org/packages/org.woheller69.ttsengine), [Translator / Offline Translator](https://github.com/DavidVentura/offline-translator) (`dev.davidv.translator`) from [GitHub release](https://github.com/DavidVentura/offline-translator) or [F-Droid](https://f-droid.org/packages/dev.davidv.translator).
- Secure Folder (`com.samsung.knox.securefolder`): It requires a Samsung account.
- Smart Call (`com.samsung.android.smartcallprovider`) and Hiya Service (`com.hiya.star`)
- Smart Switch (`com.sec.android.easyMover`), and Smart Switch Agent (`com.sec.android.easyMover.Agent`)
- SmartThings Companion (`com.samsung.android.service.stplatform`)
- Sound quality and effects (`com.sec.android.app.soundalive`): [RootlessJamesDSP](https://github.com/timschneeb/RootlessJamesDSP) from [GitHub release](https://github.com/timschneeb/RootlessJamesDSP) or [F-Droid](https://f-droid.org/packages/me.timschneeberger.rootlessjamesdsp).
- Speech Recognition and Synthesis from Google (`com.google.android.tts`): [SherpaTTS](https://github.com/woheller69/ttsEngine) (`org.woheller69.ttsengine`) from [GitHub release](https://github.com/woheller69/ttsEngine) or [F-Droid](https://f-droid.org/packages/org.woheller69.ttsengine) or [Translator / Offline Translator](https://github.com/DavidVentura/offline-translator) (`dev.davidv.translator`) from [GitHub release](https://github.com/DavidVentura/offline-translator) or [F-Droid](https://f-droid.org/packages/dev.davidv.translator). 
- Studio (`com.sec.android.app.vepreload`): [Miniter](https://github.com/mlm-games/Miniter) (`org.mlm.miniter`) from [GitHub release](https://github.com/mlm-games/Miniter) or [F-Droid](https://f-droid.org/packages/org.mlm.miniter).
- Tags (`com.android.apps.tag`)
- Tasks (`com.samsung.android.app.taskedge`) and People (`com.samsung.android.service.peoplestripe`) of Edge panels
- Terminal (`com.android.virtualization.terminal`): It's not usable on this device after all.
- Tools (`com.sec.android.app.quicktool`): [MA Measure](https://github.com/vayun-mathur/Modern-Apps) (`com.vayunmathur.measure`) from [GitHub release](https://github.com/vayun-mathur/Modern-Apps) or [F-Droid](https://droidify.app/app/?id=com.vayunmathur.measure&repo_address=https://ma.vayunmathur.com/fdroid/repo).
- Video Player (`com.samsung.android.video`): [VLC](https://code.videolan.org/videolan/vlc-android) (`org.videolan.vlc`) from [official site](https://get.videolan.org/vlc-android) or [F-Droid](https://f-droid.org/packages/org.videolan.vlc).
- Voice Access (`com.google.android.apps.accessibility.voiceaccess`)
- Wallpaper and style (`com.samsung.android.app.dressroom`): Removing this app will prevent you to set a new wallpaper on OneUI Home on Android 10+. It's recommended to use an open source launcher such as [Lawnchair](https://github.com/LawnchairLauncher/lawnchair) from [GitHub release](https://github.com/LawnchairLauncher/lawnchair) or [F-Droid](https://apt.izzysoft.de/fdroid/index/apk/app.lawnchair).
- Weather (`com.sec.android.daemonapp`): [Weather](https://github.com/breezy-weather/breezy-weather) (`org.breezyweather`) from [GitHub release](https://github.com/breezy-weather/breezy-weather) or [F-Droid](https://f-droid.org/packages/org.breezyweather).
- WiFi Calling (`com.sec.unifiedwfc`)
- YouTube (`com.google.android.youtube`): [PipePipe](https://github.com/InfinityLoop1308/PipePipe) (`InfinityLoop1309.NewPipeEnhanced`) from [GitHub release](https://github.com/InfinityLoop1308/PipePipe) (recommended due to frequent updates) or [F-Droid](https://f-droid.org/packages/InfinityLoop1309.NewPipeEnhanced), YouTube patched with [Morphe](https://github.com/MorpheApp/morphe-manager) (`app.morphe.manager`) from [GitHub release](https://github.com/MorpheApp/morphe-manager) with [MicroG-RE](https://github.com/MorpheApp/MicroG-RE) (`app.revanced.android.gms`) from [GitHub release](https://github.com/MorpheApp/MicroG-RE). Refer to my [morphe-patch-selections](https://github.com/Willie169/morphe-patch-selections) repo for my Morphe patch selections.

## Not Disabled/Uninstalled

This is a non-exhaustive list of apps not disabled/uninstalled in the list, some of which with reasons and/or my recommended alternatives.

- 3 Button Navigation Bar (`com.android.internal.systemui.navbar.threebutton`): It is needed for 3 Button Navigation Bar.
- Adapt sound (`com.sec.hearingadjust`)
- Basic Daydreams (`com.android.dreams.basic`): This is not Google Daydream VR but an interactive screen saver mode according to Universal Android Debloater Next Generation.
- CameraExtensionsProxy (`com.android.cameraextensions`): It is needed for some third-party camera apps or their functionalities.
- DiagMonAgent (`com.sec.android.diagmonagent`): Disabling or uninstalling it may cause crashes.
- Eye comfort shield (`com.samsung.android.bluelightfilter`)
- Find My Mobile (`com.samsung.android.fmm`): Disabling or uninstalling it may cause crashes.
- Gestural Navigation Bar (`com.samsung.internal.systemui.navbar.gestural`), Gestural Navigation Bar (`com.samsung.internal.systemui.navbar.sec_gestural_no_hint`), Gestural Navigation Bar (`com.samsung.internal.systemui.navbar.sec_gestural`), Gestural Navigation Bar (`com.samsung.internal.systemui.navbar.sec_gestural_no_hint`): It is needed for Gestural Navigation Bar, also known as swipe gestures.
- Google Play Store (`com.android.vending`): Disabling or uninstalling in one profile will cause other profiles to not be able to install apps from it, and some apps and functionalities of apps require it, notably including Play Integrity API. [Aurora Store](https://gitlab.com/AuroraOSS/AuroraStore) (`com.aurora.store`) from [GitLab release](https://gitlab.com/AuroraOSS/AuroraStore) or [F-Droid](https://f-droid.org/packages/com.aurora.store). You can retrieve some of its apps from [APKPure](https://apkpure.com), [Uptodown](https://en.uptodown.com), [APKMirror](https://www.apkmirror.com), etc. and manage or track them with [Obtainium](https://github.com/ImranR98/Obtainium).
- Maps (`com.google.android.apps.maps`): [OsmAnd~ / OsmAnd+](https://github.com/osmandapp/OsmAnd) (`net.osmand.plus`) from [GitHub release](https://github.com/osmandapp/OsmAnd) or [F-Droid](https://droidify.app/app/?id=net.osmand.plus&repo_address=https://guardianproject-wind.s3.amazonaws.com/fdroid/repo), [Google Maps website](https://www.google.com/maps) with browser's "Add to Home screen", [GMaps WV](https://github.com/woheller69/maps) (`us.spotco.maps`) from [F-Droid](https://f-droid.org/packages/us.spotco.maps>), [osm2gmaps](https://codeberg.org/retiolus/osm2gmaps) (`net.retiolus.osm2gmaps`) from [F-Droid](https://f-droid.org/packages/net.retiolus.osm2gmaps), [Google Maps Unshortener website](https://mapu.retiolus.net).
- My Files (`com.sec.android.app.myfiles`): Disabling or uninstalling it may cause Settings (`com.android.settings`) to crash. [Amaze File Manager](https://github.com/TeamAmaze/AmazeFileManager) from [GitHub release](https://github.com/TeamAmaze/AmazeFileManager) or [F-Droid](https://f-droid.org/packages/com.amaze.filemanager), [Material Files](https://github.com/zhanghai/MaterialFiles) from [GitHub release](https://github.com/zhanghai/MaterialFiles) or [F-Droid](https://f-droid.org/packages/me.zhanghai.android.files).
- NFC Service (`com.android.nfc`): Disabling or uninstalling it may cause crashes.
- One UI Home (`com.sec.android.app.launcher`): It is needed for various functionalities such as recent apps, multitasking Navigation, and screen mirroring, and disabling or uninstalling may cause crashes
- Print Spooler (`com.android.printspooler`): It is needed for Save as PDF in Print.
- Samsung Account (`com.osp.app.signin`): Disabling or uninstalling it may cause crashes.
- Samsung Keyboard (`com.samsung.android.honeyboard`): Disabling or uninstalling it may causes other apps to crash. Clipboard edge (`com.samsung.android.app.clipboardedge`), which is disabled/uninstalled in this list, depends on it. For Samsung devices, do NOT disable if you don't have another keyboard with direct boot mode support, or you'll be stuck at boot (no keyboard to unlock the phone). Gboard (`com.google.android.inputmethod.latin`) from [Google Play Store](https://play.google.com/store/apps/details?id=com.google.android.inputmethod.latin) patched with [Morphe](https://github.com/MorpheApp/morphe-manager) (`app.morphe.manager`) from [GitHub release](https://github.com/MorpheApp/morphe-manager). Refer to my [morphe-patch-selections](https://github.com/Willie169/morphe-patch-selections) repo for my Morphe patch selections.
- Samsung Location SDK (`com.sec.location.nsflp2`): Disabling or uninstalling it may cause GPS location not be able to be received.
- Samsung Wallet Digital Key (`com.samsung.android.dkey`): Disabling or uninstalling it may cause increase in background resources usage.
- Smart View (`com.samsung.android.smartmirroring`): Disabling or uninstalling it may cause crashes One UI Home (`com.sec.android.app.launcher`) and/or Video Player (`com.samsung.android.video`) to crash.
- Samsung capture (`com.samsung.android.app.smartcapture`): It is needed for some screenshot  and screen recording functionalities such as screenshot Show toolbar after capturing (Show additional options after you take a screenshot with Scroll to capture more of the screen, Crop or draw on the screenshot, Share the screenshot, Use Al select to create clips and perform actions), and screen mirroring such as that One UI Home (`com.sec.android.app.launcher`) will crash when using [scrcpy](https://github.com/Genymobile/scrcpy) if it is disabled/uninstalled.
- TalkBack (`com.samsung.android.accessibility.talkback`): It is needed for Text-to-speech settings.
- Work Setup (`com.android.managedprovisioning`): It is needed for work profile managing apps such as [Insular](https://gitlab.com/secure-system/Insular) (`com.oasisfeng.island.fdroid`) from [F-Droid](https://f-droid.org/packages/com.oasisfeng.island.fdroid) and [Shelter](https://gitea.angry.im/PeterCxy/Shelter) (`net.typeblog.shelter`) from [F-Droid](https://droidify.app/app/?id=net.typeblog.shelter&repo_address=https://fdroid.typeblog.net).
- `com.android.backupconfirm`: It is needed for ADB backup.
- `com.samsung.android.wifi.softap.resources`: Disabling or uninstalling it may cause mobile data and/or mobile hotspot to fail.

## Non-ADB Settings

Set the following items in settings. Note that some of them need to be set for work profile separately if you have work profile, such as those under Google.
- Do not login to Samsung account if you don't need.
- Do not login to Google account if you don't need.
- Connections > Wi-Fi > Advanced settings > Manage networks: Remove old networks you no longer use.
- Connections > Wi-Fi > Advanced settings > Allow WEP networks: Disable
- Connections > Bluetooth: Disable when not in use
- Connections > NFC and contactless payments: Disable when not in use
- Connections > Ultra-wideband (UWB): Disable when not in use
- Connections > More connection settings > Private DNS > Private DNS provider hostname: A trusted DNS provider, such as `security.cloudflare-dns.com`. If you are using DNS proxy, VPN, or other approaches to manage DNS resolving, ignore this. Note that setting this will interfere some VPN apps, and this settings is for the whole device instead of one profile. For my setup, refer to my [**android-privacy-network-connection-configurations**](https://github.com/Willie169/android-privacy-network-connection-configurations) repo.
- Connected devices > Quick Share > Who can share with you: Off, Your devices, or Contacts
- Connected devices > Music Share: Disabled when not in use
- Galaxy AI: Disable
- Notifications > App notifications: Disable on apps you don't need real-time notifications from.
- Notifications > Lock screen: Disable
- Notifications > Advanced settings > Notification history: Disable. If you want notification history, I recommend [NotificationLog](https://codeberg.org/jonas-l/notificationlog-android) (`de.jl.notificationlog`) from [F-Droid](https://f-droid.org/packages/de.jl.notificationlog).
- Display > Screen saver: Do not set to picture that may reveal something about you.
- Wallpaper and style: Do not set your lock screen to picture that may reveal something about you.
- Lock screen & AOD > Screen lock and biometrics: Set a strong password and/or use fingerprint depending on your threat model and preference.
- Lock screen & AOD > Now bar: Disable all apps in Live notifications that may reveal something about you.
- Security and privacy > Lost device protection > Theft protection > Theft detection lock: Enabled
- Security and privacy > Lost device protection > Theft protection > Offline device lock: Enabled
- Security and privacy > More security settings > Certificate management app: Should be None.
- Security and privacy > More security settings > Install unknown apps: Only apps you trust.
- Security and privacy > More security settings > Device admin apps: Only apps you trust.
- Security and privacy > More privacy settings > Send diagnostic data: Disable
- Security and privacy > More privacy settings > Android personalization service: Disable
- Security and privacy > More privacy settings > Data sharing updates for location: Revoke unnecessary apps.
- Security and privacy > More privacy settings > Permission manager: Check each permission and revoke all unnecessary permissions. I recommend using [Permission Pilot](https://github.com/d4rken-org/permission-pilot) (`eu.darken.myperm`) from [GitHub release](https://github.com/d4rken-org/permission-pilot) or [F-Droid](https://f-droid.org/packages/eu.darken.myperm) and go to its settings > Permission Watcher > Enable watcher to detect permission changes and notify you.
- Security and privacy > More privacy settings > Android System Intelligence > Keyboard > Show smart text suggestion in the keyboard suggestion strip: Disable. Android System Intelligence is disabled/uninstalled in the list. If you've disabled/uninstalled it, the settings may not show.
- Security and privacy > More privacy settings > Android System Intelligence > Clear data > All time: Clear data. Android System Intelligence is disabled/uninstalled in the list. If you've disabled/uninstalled it, the settings may not show.
- Security and privacy > More privacy settings > Activity controls: Review settings.
- Security and privacy > More privacy settings > Ads > Delete advertising ID
- Security and privacy > More privacy settings > Usage & diagnostics: Disable
- Location > Location services > turn off Google Location Sharing, Location Accuracy, Timeline, Wi-Fi scanning, and Bluetooth scanning: They are battery-consuming and/or may have privacy concerns depending on your threat model. You can enable Location Accuracy, Wi-Fi scanning, and optionally also Bluetooth scanning to improve location accuracy if your threat model is okay with it. If you don't need location, disable Location. If you don't need location in work profile, disable Location for work profile.
- Google > All services > Connected apps: Disconnect what you don't need.
- Google > All services > Ads > Delete advertising ID
- Google > All services > Location Accuracy: Disable
- Google > All services > Personalize using shared data: Disable all
- Google > All services > Quick Share > Who can share with you: Off, Your devices, or Contacts
- Google > All services > System services > Uninstall what you don't need.
- Google > All services > Phone number verification: Disable
- Google > All services > Usage & diagnostics: Disable
- Google > All services > Phone number sharing: Disable
- Google > All services > Verification codes by SMS: Disable all
- Google > All services > Backup: Turn off all unless you need
- Google > All services > Advanced Protection: Disable
- Google > All services > Sensitive content warnings: Disable, and uninstall Android System SafetyCore
- Apps: Uninstall or disable apps you don't need.
- Apps > 3 dots > Special access: Disable permissions you don't need. I recommend using [Permission Pilot](https://github.com/d4rken-org/permission-pilot) (`eu.darken.myperm`) from [GitHub release](https://github.com/d4rken-org/permission-pilot) or [F-Droid](https://f-droid.org/packages/eu.darken.myperm) and go to its settings > Permission Watcher > Enable watcher to detect permission changes and notify you.
- Accessibility > TalkBack > Settings > Text-to-speech > Preferred engine: I recommend using [SherpaTTS](https://github.com/woheller69/ttsEngine) (`org.woheller69.ttsengine`) from [GitHub release](https://github.com/woheller69/ttsEngine) or [F-Droid](https://f-droid.org/packages/org.woheller69.ttsengine) or [Translator / Offline Translator](https://github.com/DavidVentura/offline-translator) (`dev.davidv.translator`) from [GitHub release](https://github.com/DavidVentura/offline-translator) or [F-Droid](https://f-droid.org/packages/dev.davidv.translator) because they don't collect your data and use Piper or Coqui voices, which I think is of better quality than Speech Recognition and Synthesis from Google (`com.google.android.tts`) and Samsung text-to-speech engine (`com.samsung.SMT`).
- Accessibility > Installed apps > Revoke what you don't need.

## ADB Settings

Here's some recommended ADB settings, which can be run in ADB shell.

If Android Setup (`com.google.android.setupwizard`) sends a notification about completing setup, run the following inside ADB shell to turn it off:
```
settings put global setup_wizard_has_run 1
settings put secure user_setup_complete 1
settings put global device_provisioned 1
```
Fix Android VPN leak (need reboot):
```
device_config put tethering close_quic_connection -1
```
Improve touchscreen response behaviors (you may set them to other values):
```
settings put secure long_press_timeout 250
settings put secure multi_press_timeout 250
settings put secure tap_duration_threshold 0.0
settings put secure touch_blocking_period 0.0
```
Enable freeform window (multitasking) support:
```
settings put global enable_freeform_support 1
```
Disable screen share protections for apps and notification (This does not bypass apps that disallow screenshots. For that case, you may use [scrcpy](https://github.com/Genymobile/scrcpy) on [Termux](https://github.com/termux/termux-app) and [termux-x11](https://github.com/termux/termux-x11) to run a display with ADB and view it and screenshot it from Termux:X11. For Samsung user, you may want to use my [scrcpy-6007-workaround-termux](https://github.com/Willie169/scrcpy-6007-workaround-termux).):
```
settings put global disable_screen_share_protections_for_apps_and_notifications 1
```
Disable phantom process killer to resolve `Process completed (signal 9) - press Enter` error: See <https://willie169.github.io/Android-Non-Root/#process-completed-signal-9---press-enter-error> for more information.
```
device_config set_sync_disabled_for_tests persistent
device_config put activity_manager max_phantom_processes 2147483647
settings put global settings_enable_monitor_phantom_procs false
```
Misc:
```
settings put global activity_starts_logging_enabled 0
settings put global bixby_pregranted_permissions 0
settings put secure game_bixby_block 1
settings put secure send_action_app_error 0
settings put system rakuten_denwa 0
settings put system remote_control 0
settings put system send_security_reports 0
```
To apply all of them assuming that interactive ADB shell can be accessed with `rish`. Execute [`adb-settings-rish.sh`](adb-settings-rish.sh) in this repo:
```
wget https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/adb-settings-rish.sh
chmod +x adb-settings-rish.sh
./adb-settings-rish.sh
```
To apply all of them assuming that ADB is connected with `adb shell` available. Execute [`adb-settings-adb.sh`](adb-settings-adb.sh) in this repo:
```
wget https://raw.githubusercontent.com/Willie169/Samsung-Android-Debloat-List/refs/heads/main/adb-settings-adb.sh
chmod +x adb-settings-adb.sh
./adb-settings-adb.sh
```
Arguments passed to it will be passed to ADB.

## Useful ADB Commands

### Run in ADB Shell

List users:
```
pm list user
```
List installed apps of user 0:
```
pm list packages --user 0
```
List installed apps of user 0 and their associated APK files:
```
pm list packages -f --user 0
```
List disabled apps of user 0:
```
pm list packages -d --user 0
```
List enabled apps of user 0:
```
pm list packages -e --user 0
```
List system apps of user 0:
```
pm list packages -s --user 0
```
List user apps of user 0:
```
pm list packages -3 --user 0
```
List installed apps and uninstalled system apps of user 0:
```
pm list packages -u --user 0
```
List installed apps of user 0 and their installers:
```
pm list packages -f --user 0
```
Grant write secure settings permission to an app of user 0:
```
pm grant --user 0 <package_name> android.permission.WRITE_SECURE_SETTINGS
```
Revoke write secure settings permission to an app of user 0:
```
pm revoke --user 0 <package_name> android.permission.WRITE_SECURE_SETTINGS
```
On Android 14+, let persistent notifications posted by an app of user 0 not be dismissible through the UI (i.e. behave as they did prior to Android 14):
```
appops set --user 0 <package_name> SYSTEM_EXEMPT_FROM_DISMISSIBLE_NOTIFICATIONS allow
```
On Android 14+, let persistent notifications posted by an app of user 0 be dismissible through the UI:
```
appops set --user 0 <package_name> SYSTEM_EXEMPT_FROM_DISMISSIBLE_NOTIFICATIONS default
```
On Android 14+, let persistent notifications posted by all apps of user 0 not be dismissible through the UI (i.e. behave as they did prior to Android 14):
```
for pkg in $(pm list packages --user 0 -f | sed "s/.*=//"); do
  appops set --user 0 "$pkg" SYSTEM_EXEMPT_FROM_DISMISSIBLE_NOTIFICATIONS allow
done
```
On Android 14+, let persistent notifications posted by all apps of user 0 be dismissible through the UI:
```
for pkg in $(pm list packages --user 0 -f | sed "s/.*=//"); do
  appops set --user 0 "$pkg" SYSTEM_EXEMPT_FROM_DISMISSIBLE_NOTIFICATIONS default
done
```
Let vibration by an app of user 0 be ignored:
```
appops set --user 0 <package_name> VIBRATE ignore
```
Let vibration by an app of user 0 be allowed:
```
appops set --user 0 <package_name> VIBRATE allow
```
Change locale of an app of user 0 to a locale (e.g., en-US, zh-TW):
```
cmd locale set-app-locales <package_name> --user 0 --locales <locale_name>
```
Get current default launcher:
```
cmd shortcut get-default-launcher
```
Set default launcher:
```
cmd set-home-activity "<your_app>/<your_activity>"
```
Set default launcher to `com.sec.android.app.launcher/com.sec.android.app.launcher.activities.LauncherActivity` and then set it back to current one:
```
old=$(cmd shortcut get-default-launcher | head -n1 | cut -d'{' -f 2 | cut -d'}' -f 1)
cmd package set-home-activity "com.sec.android.app.launcher/com.sec.android.app.launcher.activities.LauncherActivity"
cmd package set-home-activity "$old"
```

### Run outside ADB Shell

List uninstalled system apps of user 0: Run outside ADB shell, assuming that interactive ADB shell can be accessed with `rish`.
```
diff -U 0 <(echo 'pm list packages --user 0 && exit' | rish | sort) <(echo 'pm list packages -u --user 0 && exit' | rish | sort) | sed -E 's/^\+\+\+//' | grep '^+' | sed 's/^\+package://' | sort | uniq
```
Compare uninstalled system apps of user 0 to `raw.txt`: Run outside ADB shell, assuming that interactive ADB shell can be accessed with `rish`.
```
diff -U 0 <(diff -U 0 <(echo 'pm list packages --user 0 && exit' | rish | sort) <(echo 'pm list packages -u --user 0 && exit' | rish | sort) | sed -E 's/^\+\+\+//' | grep '^+' | sed 's/^\+package://' | sort | uniq) raw.txt
```

## My Current Status

My current status is as follows:
- Not rooted.
- [Shizuku](https://github.com/thedjchi/Shizuku) constantly on.
- Uninstalled all apps in the list in this guide.
- Applied [Non-ADB Settings](#non-adb-settings) and [ADB Settings](#adb-settings).
- Uninstalled Chrome (`com.android.chrome`) and Maps (`com.google.android.apps.maps`) in personal profile.
- Don't login to Google account in personal profile and use APKPure with Obtainium and Aurora Store to install apps from Google Play Store in it. See [App Managers](#app-managers).
- Browsers: See [Browsers](#browsers).
- Network: Refer to my [**android-privacy-network-connection-configurations**](https://github.com/Willie169/android-privacy-network-connection-configurations) repo.
- Social media:
  - BiliBili: [PipePipe](https://github.com/InfinityLoop1308/PipePipe) (`InfinityLoop1309.NewPipeEnhanced`) from [GitHub release](https://github.com/InfinityLoop1308/PipePipe) (recommended due to frequent updates) or [F-Droid](https://f-droid.org/packages/InfinityLoop1309.NewPipeEnhanced). And [BiliBili website](https://bilibili.com) with User-Agent spoofed to Linux Firefox. Refer to my [combinedfox](https://github.com/Willie169/combinedfox) repo for more information.
  - Discord: [Discord website](https://discord.com/app) with User-Agent spoofed to Linux Firefox. Refer to my [combinedfox](https://github.com/Willie169/combinedfox) repo for more information.
  - Facebook: Self-hosted [Phice](https://codeberg.org/c4ffe14e/phice) instance in Termux. Refer to my [termux-sh](https://githuh.com/Willie169/termux-sh) repo for the script.
  - Mastodon: [Mastodon](https://github.com/mastodon/mastodon-android) (`org.joinmastodon.android`) from [GitHub release](https://github.com/mastodon/mastodon-android) or [F-Droid](https://apt.izzysoft.de/fdroid/index/apk/org.joinmastodon.android) and [Mastodon Redirect](https://github.com/zacharee/MastodonRedirect) (`dev.zwander.mastodonredirect`) from [GitHub release](https://github.com/zacharee/MastodonRedirect) or [F-Droid](https://apt.izzysoft.de/fdroid/index/apk/dev.zwander.mastodonredirect).
  - Matrix: [Element X](https://github.com/element-hq/element-x-android) (`io.element.android.x`) from [GitHub release](https://github.com/element-hq/element-x-android) or [F-Droid](https://f-droid.org/packages/io.element.android.x).
  - NicoNico: [PipePipe](https://github.com/InfinityLoop1308/PipePipe) (`InfinityLoop1309.NewPipeEnhanced`) from [GitHub release](https://github.com/InfinityLoop1308/PipePipe) (recommended due to frequent updates) or [F-Droid](https://f-droid.org/packages/InfinityLoop1309.NewPipeEnhanced).
  - Reddit: Redirect to [redlib.catsarch.com](https://redlib.catsarch.com). Refer to my [combinedfox](https://github.com/Willie169/combinedfox) repo for more information.
  - Telegram: [Forkgram / Fork Client](https://github.com/forkgram/TelegramAndroid) (`org.forkgram.messenger`) from [GitHub release](https://github.com/forkgram/TelegramAndroid) or [F-Droid](https://f-droid.org/packages/org.forkgram.messenger).
  - X (Twitter): Redirect to [nitter.net](https://nitter.net).  Refer to my [combinedfox](https://github.com/Willie169/combinedfox) repo for more information. And [Nitterium](https://github.com/kaleedtc/Nitterium) (`com.kaleedtc.nitterium`) from [GitHub release](https://github.com/kaleedtc/Nitterium) or [F-Droid](https://apt.izzysoft.de/fdroid/index/apk/com.kaleedtc.nitterium).
  - YouTube: [PipePipe](https://github.com/InfinityLoop1308/PipePipe) (`InfinityLoop1309.NewPipeEnhanced`) from [GitHub release](https://github.com/InfinityLoop1308/PipePipe) (recommended due to frequent updates) or [F-Droid](https://f-droid.org/packages/InfinityLoop1309.NewPipeEnhanced) and YouTube Morphe patched with [Morphe](https://github.com/MorpheApp/morphe-manager) (`app.morphe.manager`) from [GitHub release](https://github.com/MorpheApp/morphe-manager).


## Credits

A special thanks to the following people and projects for their invaluable findings and inspection. Copies of their files are made solely for archiving purposes and are subjected to their own copyright status.
- [Universal Android Debloater Next Generation](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation): [`uad_lists.json`](https://raw.githubusercontent.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/main/resources/assets/uad_lists.json) ([copy](Universal%20Android%20Debloater%20Next%20Generation/uad_lists.json))
- [Universal Android Debloater GUI](https://github.com/0x192/universal-android-debloater): [`uad_lists.json`](https://raw.githubusercontent.com/0x192/universal-android-debloater/refs/heads/main/resources/assets/uad_lists.json) ([copy](Universal%20Android%20Debloater%20GUI/uad_lists.json))
- Ruvomain / [Ruraam (GitHub)](https://github.com/Ruraam) / [Successful-Dance1792 (Reddit)](https://www.reddit.com/user/Successful-Dance1792) / [Ruvyrom (XDA Forums)](https://xdaforums.com/m/ruvyrom.7629260):
  - [Uraam (GitHub)](https://github.com/Ruraam/Uraam): Their latest update is here according to [issue 1](https://github.com/Willie169/Samsung-Android-Debloat-List/issues/1).
  - [RUVOMAIN PROTOCOL - ONE UI 8.5 OPTIMIZATION (pastebin.com)](https://pastebin.com/k5JnfbSW) (<a href="Ruvomain/S24+ OneUI 8.5 Extreme Debloat Guide - Setup & Risk Tiers (Ruvomain Protocol).txt">copy</a>)
  - [Samsung Galaxy S24 Plus OneUI 8.5 Extreme Debloat (321 apps) (pastebin.com)](https://pastebin.com/FdfDYqZt) (<a href="Ruvomain/Samsung Galaxy S24 Plus OneUI 8.5 Extreme Debloat (321 apps).json">copy</a>)
  - <a href="https://www.reddit.com/r/androidroot/s/jV6eWfhU1u">[GUIDE] The "Flat Drain & Performance" Protocol: My Extreme S24+ OneUi 8.5 Debloat Setup (Non-Root) (Reddit)</a>
  - <a href="https://www.reddit.com/r/samsunggalaxy/s/TEfJq4I6fb">Antutu score et battery life of my Galaxy S24+ with Exynos 2400 (Reddit)</a>
  - <a href="https://xdaforums.com/t/guide-no-root-debloating-optimization-11h-sot-exynos-2400-knox-safe-no-pc-need.4789055">[GUIDE] No-Root Debloating & Optimization (11h+ SoT, Exynos 2400, Knox-Safe) [NO PC NEED] (XDA Forums)</a>
- [HonkyHornyGoose (Reddit)](https://www.reddit.com/user/HonkyHornyGoose):
  - <a href="https://www.reddit.com/r/GalaxyS25Ultra/comments/1nahf5n/safely_max_debloat_the_s25_ultra_without">Safely Max Debloat The S25 Ultra Without Bootloops Or Broken Functionality Of Important System Components (Reddit)</a>
  - <a href="https://www.reddit.com/r/S25Ultra/comments/1nanun9/how_to_debloat_and_optimize_the_s25_ultra_for">How To Debloat And Optimize The S25 Ultra For Battery Optimization And Power Users (Reddit)</a>
- [hurricane8485 (Reddit)](https://www.reddit.com/user/hurricane8485): <a href="https://www.reddit.com/r/GalaxyS22/comments/1fugk3f/the_combined_guide_to_debloatspeed_up_and_improve">The combined guide to debloat/speed up and improve S22's and other galaxy devices battery life (Reddit)</a>
- [demonofparadise_213 (Reddit)](https://www.reddit.com/user/demonofparadise_213): <a href="https://www.reddit.com/r/miui/comments/1ij39us/peak_performance_and_save_battery_without_root_no">Peak performance and Save Battery without Root? NO PROBLEM!! (Reddit)</a>
- [THE NEW OIL](https://thenewoil.org/en): [Mobile Devices: Settings](https://thenewoil.org/en/guides/most-important/mobile-settings)
- [Mullvad shares workaround for Android 16 VPN leak that remains unfixed](https://cyberinsider.com/mullvad-shares-workaround-for-android-16-vpn-leak-that-remains-unfixed).
- [GrapheneOS fixes Android VPN leak Google refused to patch](https://cyberinsider.com/grapheneos-fixes-android-vpn-leak-google-refused-to-patch)
