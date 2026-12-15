# Historical Gem Audit — Needs Verification

**Review status (updated 2026-12-03):** This file is a historical candidate audit, not an approved update list or verified current dependency inventory.

- The audit source records container `directory` and branch `feature/dev-environment-updates`. The current application branch is recorded as `develop`, deployed to `directorydev.lib.wvu.edu`. Do not treat the old branch/source as current without checkout and deployment evidence.
- Version numbers, constraints, "latest" values, security labels, and risk descriptions below must be checked against the current application Gemfile, Gemfile.lock, actual runtime, and vendor advisories.
- Do not execute the old "Do Now" commands. No dependency update is authorized by this audit.
- Project notes conflict on Rails patch version (7.0.8 vs 7.0.10) and Ruby patch version (3.3.2 vs 3.3.5). The baseline task must resolve these against the actual checkout/runtime.
- The local MySQL update was recorded as `8.4.10` → `8.4.13.1`. On 2026-12-03 the owner confirmed DevOps applied the Ruby and MySQL updates to both development and production VMs. Exact live version/build output is not included in this task record; do not describe it as independently verified command output.
- Use the current Rails 7 dependency baseline task and its reviewed report as the source for follow-up decisions. Preserve this file as historical input until the baseline has been reconciled.

---

**Date:** 2026-12-02  
**Source:** `bundle outdated` output from running container (`directory`)  
**Branch:** `feature/dev-environment-updates`

---

## Candidate security-related updates (unverified)

The following security descriptions are historical claims. Confirm a specific vendor advisory/CVE and affected installed version before calling any update a security fix.

| Gem | Current | Latest | Constraint in Gemfile | Risk |
|-----|---------|--------|----------------------|------|
| **nokogiri** | 1.19.4 | **1.19.7** | `>= 1.3.3` | ✅ Safe — same minor, CVE fixes included |
| **sanitize** | 7.0.0 | **7.0.3** | `>= 0` | ✅ Safe — XSS sanitization fixes |
| **ssrf_filter** | 1.5.0 | **1.6.0** | *(none)* | ✅ Safe — SSRF protection fix |
| **websocket-driver** | 0.8.2 | **0.9.2** | *(none)* | ✅ Safe — WebSocket security fix |

---

## Candidate constraint changes (unverified; inspection required)

These gems have newer versions available but the Gemfile constraint blocks them. Updating requires a constraint change + test run.

| Gem | Current | Latest | Constraint in Gemfile | New Constraint | Risk Level |
|-----|---------|--------|----------------------|----------------|------------|
| **puma** | 6.4.3 | **8.1.4** | `~> 6.4.0` | `~> 8.0` | ⚠️ Medium — Puma v7+ changed worker model, config may need review |
| **carrierwave** | 2.2.7 | **3.1.4** | `~> 2.2` | `~> 3.1` | ⚠️ Medium — v3 dropped Ruby < 3.0, upload behavior changes possible |
| **selenium-webdriver** | 4.46.0 | **4.54.0** | `~> 4.4` | `>= 4.4` | 🟢 Low — same major, feature tests needed |
| **coffee-rails** | 4.2.2 | **5.0.0** | `~> 4.2` | `~> 5.0` | 🟡 Medium — check asset pipeline compatibility |
| **font-awesome-sass** | 5.15.1 | **6.7.2** | `< 6.0` | remove upper bound | 🟡 Medium — FA6 has CSS class changes, review UI |
| **spring-watcher-listen** | 2.0.1 | **2.1.0** | `~> 2.0.0` | `~> 2.1` | 🟢 Low — minor patch within same major |

---

## Other candidate maintenance updates (unverified)

These are development or test gems with newer versions available. No production impact.

| Gem | Current | Latest | Constraint in Gemfile |
|-----|---------|--------|----------------------|
| bootsnap | 1.24.6 | 1.26.2 | `>= 1.4.2` |
| bullet | 8.1.3 | 8.3.1 | *(none)* |
| mini_magick | 5.3.2 | 5.4.0 | *(none)* |
| simplecov | 1.0.2 | 1.3.2 | *(none)* |
| faker | — | latest | *(none)* |

---

## Major-version candidates (defer pending dedicated compatibility assessment)

These are major version jumps that should NOT be done without a dedicated migration effort.

| Gem | Current | Latest | Why Defer |
|-----|---------|--------|-----------|
| **rails** | 7.0.10 | **8.1.4.1** | Requires Ruby 3.2+, full config rewrite, all gems must be Rails 8 compatible |
| **rspec-rails** | 7.1.1 | **8.1.0** | Major version — check Rails 7 compat before updating |
| **shoulda-matchers** | 4.5.1 | **8.0.1** | Major version — likely API changes in matchers |
| **elasticsearch-model/rails** | 7.x | **8.0.1** | ES client v8 has breaking API changes, requires index migration |
| **rack** | 2.2.23 | **3.2.9** | Rack 3 has breaking middleware/session API changes |
| **json** | 2.21.1 | **3.2.0** | Major version — check for JSON API usage in codebase |

---

## Transitive Dependencies with Security Relevance

These are not directly in the Gemfile but are pulled in by gems that are:

| Gem | Current | Latest | Pulled By | Notes |
|-----|---------|--------|-----------|-------|
| addressable | 2.9.0 | 2.10.0 | capybara, carrierwave, rack-cas | Update when carrierwave updates |
| public_suffix | 7.0.5 | 7.1.0 | validate_url | Update when carrierwave updates |
| loofah | 2.25.2 | 2.25.3 | rails-html-sanitizer | Update when Rails updates (or bump directly) |
| rubyzip | 3.4.1 | 3.7.1 | selenium-webdriver | Update when selenium updates |
| bigdecimal | 3.3.1 | 4.1.3 | mysql2 | Update when mysql2 updates |

---

## Historical action suggestions — not authorized

The commands and recommendations in the original audit are retained as historical context only. Do not run them. The current baseline and separate assessment tasks must establish which candidates remain applicable, compatible, and justified. Any implementation requires a new, narrowly scoped task and human approval.


---

## Follow-up After Ruby 3.3.14 Local Validation (2026-12-03)

The initial runtime mismatch identified in the historical audit has been resolved in the local development checkout:

- The local Dockerfiles now use `ruby:3.3.14-bookworm`. The unqualified `ruby:3.3.14` image resolved to Debian Trixie and failed because several existing APT package names/dependencies were unavailable there. Pinning Bookworm allowed the existing package installation layer to complete without broad package-list changes.
- The Gemfile Ruby declaration was changed from `3.3.5` to `3.3.14`, after which Bundler completed successfully.
- The application, MySQL, Elasticsearch, and Selenium containers started. Local directory pages rendered successfully with HTTP 200 responses.
- This confirms a basic local runtime/build smoke test only. It does not verify the production VM's runtime, deployment image, or deployed commit.

### Items to verify during the next dependency review

- Inspect the actual application-repository diff for `Gemfile.lock`. Bundler completed, but whether the lockfile changed and what changed in it have not yet been established.
- Remove duplicate `rspec_junit_formatter` and `simplecov` declarations from the Gemfile in a separate cleanup step, after preserving the current successful runtime checkpoint.
- Reconcile all historical gem versions and security claims in this file against the current Gemfile, Gemfile.lock, deployed runtime, and authoritative vendor advisories before proposing updates. The candidate tables above remain historical/unverified and are not an update instruction.
- Keep Rails on the existing 7.0.10 baseline during the immediate Ruby/runtime and targeted dependency-maintenance work. Rails modernization is a separate planning decision.
- Confirm with DevOps the intended deployment/runtime strategy before any changes are promoted to the development VM or production.

**Scope boundary:** No application-code changes, Rails upgrade, broad gem update, remote deployment, or production change was included in the Ruby 3.3.14 local validation checkpoint.


---

## Application Commit Review — 2026-12-03

The Ruby 3.3.14 runtime change has now been committed and pushed to `wvulibraries/library_directory`:

- Branch: `develop`
- Commit: `68dedd3` (`Update Docker runtime to Ruby 3.3.14`)
- Files: `Dockerfile`, `Dockerfile.dev`, `Gemfile`, and `Gemfile.lock`.

The lockfile diff is broader than a Ruby metadata update. It updates a number of resolved gems (including addressable, bootsnap, bullet, crass, date, execjs, factory_bot, faraday, nokogiri, Rack 2, Rails HTML sanitizer, RSpec components, selenium-webdriver, simplecov, sprockets, websocket-driver, and others), and changes the lockfile platform list from both `aarch64-linux` and `x86_64-linux` to only `x86_64-linux`.

### Follow-up checks — do not conflate with the runtime commit

1. **Lockfile/platform portability:** Determine whether the loss of `aarch64-linux` is intentional and whether the lockfile should continue supporting the architectures used by development/CI/deployment. Review the exact dependency changes before describing them as a planned security update.
2. **Rails version declaration:** Both Dockerfiles still contain `ENV RAILS_VERSION=7.0.8`, while `Gemfile.lock` resolves Rails `7.0.10`. Verify whether this environment variable is used by the build and reconcile the discrepancy in a separate, scoped change if necessary.
3. **GitHub security alert:** The push response reported 110 vulnerabilities on the repository's default branch (4 critical, 24 high, 57 moderate, 25 low). This is a default-branch repository alert; it does not establish that every finding affects `develop` or this commit. Review the Dependabot/security details, affected manifests/branches, and patched versions before proposing targeted remediation.

The runtime checkpoint is committed and pushed to `origin/develop`; no remote deployment is confirmed. Keep the duplicate Gemfile declaration cleanup and any security/dependency updates separate from this completed checkpoint.


---

## Planning Review Findings — 2026-12-03

- The application runtime checkpoint is pushed to `develop` as `68dedd3`; local Docker build and basic page smoke testing passed. No directorydev or production deployment is confirmed.
- The user-provided lockfile diff has now been reviewed. It includes numerous resolved gem updates and removes `aarch64-linux` from `PLATFORMS`, leaving only `x86_64-linux`. Verify architecture requirements before relying on the lockfile in local Apple Silicon/Docker, CI, or deployment environments.
- Both Dockerfiles still declare `ENV RAILS_VERSION=7.0.8`, while the lockfile resolves Rails `7.0.10`. Determine whether this variable is used by the build/startup configuration before proposing a correction.
- The lockfile changes should not be described as a deliberate security-remediation batch. Assess the resulting versions against actual advisories and compatibility separately.
- GitHub's push notice reported 110 vulnerabilities on the repository's **default branch** (4 critical, 24 high, 57 moderate, 25 low). This count does not prove that those alerts apply to `develop` or commit `68dedd3`; obtain alert-level evidence and map each finding to the affected branch/manifest/version.
- Duplicate `rspec_junit_formatter` and `simplecov` Gemfile declarations remain a small, separate cleanup item. They do not need a broad Qwen task unless the local edit/test reveals a problem.
- Do not dispatch or execute a development rollout until the owner has discussed the deployment/runtime strategy with DevOps and separately approves a specific change set.
- The owner confirms the project wiki was built on application `main` and pulled to `develop`; the wiki-creation task still in agent-tasks backlog has stale "no wiki exists" context and needs archival/reconciliation, not re-execution.


---

## End-of-Session Handoff — 2026-12-03

**Today's work is complete.** The owner is shifting focus to a different application. No further Library Directory implementation or task dispatch is in progress.

The following items remain open for a future, explicitly resumed review; they are recorded here so they are not lost or mistaken for completed work:

1. **Lockfile/platform portability:** Decide whether aarch64-linux must be retained alongside x86_64-linux for the supported local, CI, or deployment environments. The current pushed lockfile contains only x86_64-linux.
2. **Lockfile dependency review:** Review the full set of resolved gem changes in commit 68dedd3 against the intended Ruby runtime update. Do not assume the incidental version changes constitute a deliberate or complete security-remediation batch.
3. **Rails version declaration:** Determine whether ENV RAILS_VERSION=7.0.8 in either Dockerfile is consumed. The lockfile resolves Rails 7.0.10; reconcile only in a separate scoped change if the variable matters.
4. **Gemfile duplicates:** Remove the duplicate rspec_junit_formatter and simplecov declarations in a separate small cleanup, then run the appropriate local checks.
5. **Security alerts:** Obtain alert-level Dependabot evidence and map each alert to its affected branch, manifest, installed version, and patched version. The 110-alert notice was for the repository's default branch and is not a verified count for develop.
6. **Historical audit:** Treat the candidate gem tables above as historical leads only. Revalidate every version and advisory against the current checkout and authoritative vendor sources before proposing any update.
7. **Wiki task:** The owner confirms the wiki was built on application main and pulled to develop. Reconcile/archive the stale backlog task after checking its acceptance criteria; do not repeat the wiki work.
8. **Deployment strategy:** No deployment to directorydev.lib.wvu.edu or production is confirmed. Resume rollout planning only after the owner has discussed the approach with DevOps and separately approves a specific change set. Production remains separately gated.

**Completed today:** Ruby 3.3.14 Bookworm runtime changes were locally built and smoke-tested, committed, and pushed to application develop as 68dedd3 (Update Docker runtime to Ruby 3.3.14). This is a local validation and source-control checkpoint, not a remote deployment.

**Resume rule:** When this project is picked up again, read the project README.md, status.md, this file, and tasks/drafts/README.md first. Start with the review items above; do not automatically dispatch or execute the draft tasks.


## DevOps rollout update — 2026-12-03

The owner confirms that DevOps has now updated both Library Directory VMs (development and production) with the Ruby and MySQL runtime changes. Record the intended versions from the project work as Ruby `3.3.14` and MySQL `8.4.13.1`. This supersedes earlier notes that remote rollout was unconfirmed. The exact deployed image/build identifiers and runtime command output are not attached here; obtain them only if needed for a later audit.

Remaining review items are not deployment blockers by themselves: inspect lockfile dependency/platform changes, reconcile the Dockerfile `RAILS_VERSION=7.0.8` declaration with Rails 7.0.10 in the lockfile if that variable is used, and map default-branch Dependabot alerts to the actual `develop` dependency set. Do not repeat the completed Ruby/MySQL rollout.
