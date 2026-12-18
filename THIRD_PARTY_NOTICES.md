# Third-party notices

The [MIT license](LICENSE) applies to original project files only.

The beta.11 through beta.15 APKs includes the unmodified Codex App Server 0.179.0 for Linux
AArch64 musl. The executable was verified against the [official release](https://github.com/openai/codex/releases/tag/rust-v0.179.0).
See [upstream source](https://github.com/openai/codex/tree/rust-v0.179.0),
[Apache-2.0](android/assets/licenses/Codex-Apache-2.0.txt), and
[upstream NOTICE](android/assets/licenses/Codex-NOTICE.txt).

The [beta.11 release](https://github.com/Klarulor/codex-limit-widget/releases/tag/v1.0.0-beta.11-local)
also provides `Codex-Limit-Widget-Third-Party-Notices.zip`. It includes the
preserved upstream license and copyright notices, a dependency inventory
and exact corresponding MPL-2.0 source archives (`source-form/`). The same
bundle is included in the release APKs at `assets/licenses/Third-Party-Notices.zip`.
The dependency list conservatively includes some platform-specific, test,
build and optional dependencies; it is not an authoritative vendor SBOM.

The APK does not contain a separate Code Mode host, exec-server, voice
runtime or Bubblewrap executable. Apktool and Android SDK build tools are
not distributed with the project.
