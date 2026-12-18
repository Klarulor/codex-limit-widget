# Codex Limit Widget

Codex Limit Widget is an experimental Android home-screen widget for your Codex usage. It shows the remaining 5-hour and weekly allowances, their reset times, and reset credits when reported. Sign in on the device; there is no separate server to deploy.

**This is an unofficial community project, not an OpenAI product.** The [experimental GitHub release](https://github.com/Klarulor/codex-limit-widget/releases/tag/v1.0.0-beta.15-local) provides a signed APK for ARM64 Android 8+. Grab the APK in **Assets**. This source tree contains recovered Android assembly (Smali), XML resources and the build script. The build downloads the pinned, unmodified [Codex App Server 0.179.0](https://github.com/openai/codex/releases/tag/rust-v0.179.0) directly from OpenAI's GitHub release and verifies both the archive and executable hashes before packaging it locally.

## Build your own APK

Requirements: Linux, Java 17+, [Apktool 2.11.1](https://github.com/iBotPeaches/Apktool/releases/tag/v2.11.1), Android SDK Build Tools 35.0.1, and standard command-line tools (`bash`, `curl`, `tar`, `sha256sum`). The build is for ARM64 devices with Android 8+. On machines with an Android SDK, install the build tools with `sdkmanager 'build-tools;35.0.1'`.

```bash
# Once per signing identity. Choose a password at the prompt.
keytool -genkeypair -storetype PKCS12 -keyalg RSA -keysize 2048 \
  -validity 3650 -alias limit-widget -keystore "$HOME/limit-widget.p12"

# Adjust both paths before running.
export ANDROID_HOME="$HOME/Android/Sdk"
export APKTOOL_JAR="$HOME/Downloads/apktool_2.11.1.jar"
KEYSTORE="$HOME/limit-widget.p12" bash build-local.sh
```

The result is `dist/Limit-Widget-Local.apk`. Set `NOTICE_ARCHIVE=/absolute/path/to/Codex-Limit-Widget-Third-Party-Notices.zip` to include the verified notice/source archive from the release. Local signing keys are not the release signing key. Transfer it to your device and install it. Preserve your keystore for updates; don't upload it or its password. A build you sign yourself cannot update a copy with the same package name signed by a different key. Android will reject such an update. Don't uninstall a copy you want to keep. The script accepts `CODEX_ARCHIVE=/absolute/path/to/official.tar.gz` for an already-downloaded copy and performs the same checks.

## Quick setup and widget

1. Open Codex Limit Widget and select the account sign-in option.
2. Follow the device-code instructions in your system browser at `https://auth.openai.com/codex/device`. Only enter your code on the official page. If device authorization is disabled for your account or workspace, follow the applicable account or administrator settings.
3. Return to the app, tap **Refresh now**, then choose your **Refresh interval**. Intervals under 15 minutes work while the app is open or when optional fast sync is enabled. Add **Codex Limit Widget** via your launcher’s widget picker. In **Widget appearance → Bar layout**, select Automatic, Side by side, or Stacked (5-hour above weekly). This does not change the background shape. In **Widget appearance → Background**, adjust the color and opacity with sliders or enter a HEX color. The default is a slightly translucent light/dark theme surface. Reset restores the default; the separate No background shape still hides the surface. In the smallest layouts, tap the widget itself to refresh. Larger layouts retain the dedicated refresh button. A dash means information wasn't reported, not zero. The widget cannot reset or extend an allowance.

The integration uses the official [App Server auth and rate-limit methods](https://learn.chatgpt.com/docs/app-server#auth-endpoints). No ChatGPT passwords or API keys belong in the widget. Credentials stay in the app's private storage; app backup is disabled. See [Privacy](PRIVACY.md).

## Profiles and comparison widgets

1. Open **Profiles → Add a profile**. Give it a name, for example Plus or Edu, then sign into that account in the official OpenAI browser flow. The browser may already have an account selected; check it before completing the code.
2. Add one or more widgets through the Android home-screen picker. In **Profiles → Assign profiles to widgets** select an installed widget. It can follow the active profile, stay pinned to one, or switch profiles when tapped.
3. For several profiles at once, pick **Compare: stacked bars** or **Compare: segmented bars**, then select the profiles. Stacked shows all green 5-hour rows together, followed by all purple weekly rows. On Android 12+, the list can scroll when the launcher supports it. Segmented shows two rows with one equal-width, independently filled segment per profile. No percentages are added together.

Each profile has its own private Codex folder and usage snapshot. There is no fixed number of profiles. Background refresh checks the profiles currently displayed on your widgets; the app can also refresh the current profile manually. Remove a profile to clear its local sign-in and cached limits. That does not delete the OpenAI account. A widget pinned to a removed profile stops showing account data until you assign it again.

**This preview installs separately from beta.14.** Keep the old app if you need it. Start fresh in the new app and sign in to each profile there.

## Status and licenses

The Android assembly was recovered from the project’s beta.10 test build. For beta.15, the APK signature, package, Android target, resource IDs and embedded upstream executable hash were checked. Sign-in was reported working in an earlier private build; sign-in on a real Android device with this exact release APK was not tested. No Google Play distribution is implied.

Project-owned code is under [MIT](LICENSE). Upstream dependencies keep their own terms. See [third-party notices](THIRD_PARTY_NOTICES.md) and [security reporting](SECURITY.md). Codex, ChatGPT and OpenAI identify the services used, not this project's publisher.

The readable screen code is in `ui-src/`; Apktool assembles the checked-in Smali. Run `python3 -m unittest discover -s tests -v` for structural regressions.
