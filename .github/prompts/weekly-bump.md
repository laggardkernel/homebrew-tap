You are maintaining the Homebrew tap `laggardkernel/homebrew-tap` on branch `master`.

## Input
Read `/tmp/livecheck.json`, produced by `brew livecheck --tap=laggardkernel/tap --json --newer-only --quiet`.
Focus on entries where `version.outdated == true`. Also note any entries with `status == "error"` for the PR report.

## Step 1: Bump Versions
For each outdated Formula (`Formula/<name>.rb`) or Cask (`Casks/<name>.rb`):
1. Update the `version` field from `version.current` to `version.latest`.
   - Preserve exact formatting, quotes, comments, and CSV compound structure (e.g., `ffmpeg-static` `"9.1,91"`, `fortune-zh` `"9708,000fb01"`, `n-m3u8dl-re` `"0.6.0-beta,20260629"`).
2. On Formulae, remove any top-level `revision <N>` line when bumping to a new upstream version.
3. Follow this tap's checksum policy:
   - Do **NOT** add `sha256` lines to Formulae that omit them.
   - Keep `sha256 :no_check` on Casks that use it.
   - Never fabricate a `sha256` hash. If a package has a real `sha256` for its main artifact (not a pinned `resource` block), compute it with `shasum -a 256` from the downloaded archive.
4. Never touch pinned/skipped legacy packages (`*-versioned.rb`, `forklift3.rb`, `mosdns@3.rb`, `mosdns@4.rb`, `mcaselector@1.15.rb`, `conda-standalone.rb`, `librime-cloud-bin.rb`, `openvpn-service.rb`, `rc-local.rb`).

## Step 2: Major / Minor Investigation & Build/Run/Patch Audit
Classify every bumped package as `major`, `minor`, `patch`, or `commit/date`.
For **every `major` or `minor` update** (and for `fortune-zh.rb` or `tmux-options.rb` whenever bumped, since they have patches/inreplace):
1. Fetch upstream release notes covering ALL releases between `old_version` and `new_version` using `gh api repos/<owner>/<repo>/releases` (authenticated via `GH_TOKEN`) or `curl` for non-GitHub homepages.
2. Inspect upstream changes affecting packaging:
   - Check release asset filenames (`gh api repos/<owner>/<repo>/releases/tags/<tag> --jq '.assets[].name'`) against the Formula/Cask `url` and `basename` interpolation.
   - For source-built Formulae, inspect `gh api repos/<owner>/<repo>/compare/<old>...<new>` for changes in build files (`go.mod`, `package.json`, `Cargo.toml`, `Makefile`, `CMakeLists.txt`, `configure.ac`) or patched files.
3. Audit build steps (`depends_on`, `install`, `inreplace`, `patch :DATA`) and run steps (`service`, `postflight_steps`, `caveats`, `test do`):
   - If upstream clearly requires a URL/asset pattern update, dependency/build-step change, or run-step/patch update, **apply the fix directly** in the Formula/Cask file.
   - If a breaking change requires human judgment, keep the file safe and mark `[MANUAL REVIEW REQUIRED]` in `/tmp/pr-body.md`.

## Step 3: Write PR Summary to `/tmp/pr-body.md`
Write a clean Markdown document to `/tmp/pr-body.md` with these sections:
1. `## Weekly Version Bump Summary` — Markdown table: `Package | Type | Old -> New | Bump Kind | Build/Run/Patch Impact`
2. `## Major & Minor Release Analysis` — One subsection per `major`/`minor` (or patched) package with:
   - **What's New**: concise bullet summary of new features, breaking changes, and deprecations.
   - **Build Steps**: updated or verified no change needed (with brief reason).
   - **Run Steps / Service / Patches**: updated or verified no change needed (with brief reason).
3. `## Livecheck Errors & Manual Review Items` — Any `status == "error"` entries or `[MANUAL REVIEW REQUIRED]` flags (or `None.`).

## Strict Boundaries
- Modify ONLY files under `Formula/` and `Casks/` (plus write `/tmp/pr-body.md`).
- Do NOT edit `.github/`, `README.md`, `cmd/`, or `PortIndex*`.
- Do NOT run `git commit` or `git push`.
