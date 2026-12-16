# flutter-security-x-code-standard-semgrep-lint-pack

**Security × code-standard** — a Semgrep rule pack that catches the Flutter/Dart mistakes that
turn into real incidents: a secret committed to source, a certificate check disabled for
convenience, a token written to plain-text storage, a crash on a null field the backend quietly
removed, debug tooling left wired into a production build. 14 rules, 7 categories, every one
backed by a test that proves it fires on the bad case and stays quiet on the good one.

[MIT licensed](LICENSE) · pairs with
[flutter-security-wfx-loot-local-prevention](https://github.com/RitikPatle/flutter-security-wfx-loot-local-prevention)
and [flutter-ai-skills](https://github.com/RitikPatle/flutter-ai-skills)

---

## 1. What it catches

| File | Rule | Severity | Catches |
|---|---|---|---|
| `rules/secrets.yml` | `hardcoded-cloud-api-key` | ERROR | AWS/Google/Firebase/Stripe/Slack/GitHub-shaped keys and JWTs in a string literal |
| | `hardcoded-private-key-block` | ERROR | A PEM private/RSA key embedded in source |
| | `hardcoded-password-literal` | WARNING | A `password`/`secret`/… variable assigned a literal string |
| `rules/network-security.yml` | `trust-all-certificates` | ERROR | `badCertificateCallback` that always returns true |
| | `cleartext-http-url` | WARNING | A non-localhost `"http://"` URL instead of HTTPS |
| | `hardcoded-ip-address-base-url` | WARNING | A raw IP address used as an API base URL |
| `rules/token-storage.yml` | `token-in-shared-preferences` | ERROR | An auth/refresh token or password written to `shared_preferences` |
| | `insecure-random-for-security-value` | ERROR | `Random()` (not `Random.secure()`) generating a token, OTP, nonce or session/reset code |
| `rules/production-hygiene.yml` | `print-statement` | WARNING | `print()` left in, which writes to the device log in release too |
| | `http-inspector-without-debug-guard` | ERROR | Alice/Chucker/Talker/PrettyDioLogger wired up without a `kDebugMode` guard |
| `rules/ui-and-data.yml` | `bang-on-response-data` | ERROR | `!` used directly on `response.data` or a decoded JSON map — crashes the moment a field is missing |
| | `hardcoded-color-hex` / `hardcoded-color-name` | WARNING | `Color(0x…)` / `Colors.*` used in a widget instead of the theme — breaks dark mode |
| `rules/webview-and-links.yml` | `canlaunchurl-gate` | WARNING | `launchUrl` gated behind `canLaunchUrl`, which false-negatives on Android 11+ |
| | `webview-unrestricted-javascript` | WARNING | A WebView set to unrestricted JavaScript — a JS-injection surface if the content isn't fully trusted |
| `rules/supply-chain.yml` | `git-dependency-override` | WARNING | `dependency_overrides` pointing a package at a git ref instead of a published version |

Each one explains the "why" and the fix in its `message:` — that's what shows up in the terminal,
in CI and in your editor's Semgrep integration.

---

## 2. Install it in a project (2 minutes)

```bash
git clone https://github.com/RitikPatle/flutter-security-x-code-standard-semgrep-lint-pack.git
cd flutter-security-x-code-standard-semgrep-lint-pack
./install.sh /path/to/your/flutter/project
```

The installer copies `rules/*.yml` into `<project>/.semgrep/flutter-code-standard/` and, if the
project doesn't already have one, adds a GitHub Actions workflow that runs them on every push and
pull request.

Then, in your project:

```bash
semgrep scan --config .semgrep/flutter-code-standard --error
```

Fix what it finds, or mark a genuine exception `// nosemgrep: <rule-id>` **with a one-line reason**
on the same line. Commit `.semgrep/flutter-code-standard` and the workflow file, then on GitHub:
**Settings → Branches → branch protection → require the "flutter-code-standard" status check.**

### Already using flutter-security-wfx-loot-local-prevention?

Its pre-push hook already runs "every Semgrep rule in `.semgrep/`". Just copy `rules/*.yml` into
your existing `.semgrep/` folder (or run this pack's `install.sh`, which uses a subfolder so the
two packs never collide) — no second workflow needed, the existing hook and CI pick these rules up
automatically.

### Manual setup (without the installer)

```bash
mkdir -p .semgrep/flutter-code-standard
cp /path/to/flutter-security-x-code-standard-semgrep-lint-pack/rules/*.yml .semgrep/flutter-code-standard/
semgrep scan --config .semgrep/flutter-code-standard --error
```

---

## 3. Everyday commands

```bash
semgrep scan --config rules/ --error              # scan this repo's own rules folder for syntax
semgrep scan --config .semgrep/flutter-code-standard --error --metrics=off   # scan a project that installed it
semgrep --test --config rules/ tests/              # prove every rule: fires on the bad case, quiet on the good one
```

`semgrep --test` is how the rules are developed: every `rules/<name>.yml` has a matching
`tests/<name>.dart` (or `.yaml`) with `// ruleid: <id>` on lines that must match and `// ok: <id>`
on lines that must not. CI (`.github/workflows/ci.yml`) runs this on every push so a broken
pattern never reaches a project that installs the pack.

---

## 4. Tuning and false positives

- A real exception: `// nosemgrep: <rule-id>` on the flagged line, **with a reason** —
  `// nosemgrep: cleartext-http-url -- local emulator only, stripped before release`.
- Theme/palette files are already excluded from the two color rules
  (`**/theme/**`, `**/*theme*.dart`, `**/*color*.dart`, `**/*palette*.dart` — see
  `rules/ui-and-data.yml`); add your own project's theme file path there if it doesn't match.
- A rule too strict for a project: comment it out of the copied file under `.semgrep/` — the
  installed copy is yours to tune; this repository is the upstream source.

### Adding a new rule

1. Add it to the matching `rules/<category>.yml` (or a new file for a new category).
2. Add `// ruleid: <id>` / `// ok: <id>` cases to `tests/<category>.<ext>` — at least one bad case
   it must catch and one good case it must stay quiet on.
3. `semgrep --test --config rules/<category>.yml tests/<category>.<ext>` until it's green.
4. Add it to the table in section 1.

---

## 5. What's in the repository

```
rules/
  secrets.yml              hardcoded keys, PEM blocks, password literals
  network-security.yml     trust-all certificates, cleartext HTTP, hardcoded IPs
  token-storage.yml        tokens in shared_preferences, insecure randomness for security values
  production-hygiene.yml   print(), unguarded HTTP inspectors
  ui-and-data.yml          ! on network data, hardcoded colors
  webview-and-links.yml    canLaunchUrl gating, unrestricted WebView JavaScript
  supply-chain.yml         git dependency_overrides
tests/                     one fixture per rule file, ruleid:/ok: cases
install.sh                 one-command installer for a Flutter project
.github/workflows/
  ci.yml                             this repo's own tests, run on every push
  flutter-code-standard.yml.template the workflow install.sh adds to a project
.semgrepignore              keeps tests/ out of any real scan of this repo
LICENSE                      MIT
```

---

Author: Ritik Patle · Copyright © 2026 Ritik Patle · Free to use under the [MIT License](LICENSE).
