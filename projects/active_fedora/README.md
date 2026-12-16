 # WVU ActiveFedora Fork Maintenance

## Purpose

Maintain and evaluate the WVU Libraries ActiveFedora fork so WVU applications that still use Fedora and ActiveFedora can receive appropriate upstream fixes and improvements without losing application compatibility.

This project owns the fork's upstream relationship, divergence analysis, synchronization strategy, and fork-level maintenance decisions. Consuming application projects remain responsible for application-specific integration, dependency coordination, and regression validation.

## Repositories

- **WVU fork:** https://github.com/wvulibraries/active_fedora
- **Upstream:** https://github.com/samvera/active_fedora

The WVU repository is a GitHub fork of `samvera/active_fedora`. Its default branch is `main`. At project creation (2026-12-16), the observed WVU `main` head was `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`; upstream `main` was `8ef178a82290f3885790a76745e484522dd4cc25`. These are dated observations, not permanent pins; recheck refs before every investigation or implementation.

A previously recorded WVU fork reference is `9b5352009407a6254b9e3db408d2c9554efeaf55`. Treat it as a historical lead until its role is verified against current repository history.

## Scope

This project covers:

- The WVU fork's history, purpose, and divergence from upstream.
- Reconstructing the compatibility failure that originally led WVU to use the fork.
- Compatibility testing of upstream `main` and relevant releases against current consuming applications.
- Evaluation of upstream fixes that could be merged, cherry-picked, or backported.
- Maintenance of WVU-specific changes that remain necessary.
- Potential upstream contributions where appropriate.
- A documented long-term strategy: upstream adoption, selective synchronization, or continued fork maintenance.

This project does **not** own every consuming application's upgrade or modernization. Application-specific work remains with the relevant application or WVU Hydra Head maintenance project.

## Relationship to WVU Hydra Head Maintenance

The planned WVU Hydra Head maintenance work should inventory which applications currently consume ActiveFedora, record their actual dependency and runtime baselines, and validate the impact of proposed fork changes.

The ActiveFedora project is the authoritative place for fork-level upstream comparisons and synchronization decisions. Avoid duplicating the same fork investigation in individual application tasks; link to this project instead.

The relevant maintenance cohort is the legacy application architecture that remains on Rails 7 and uses Fedora and ActiveFedora. When an application's main/default branch moves to Rails 8, removes Fedora and ActiveFedora, and becomes a standalone Blacklight application, reassess whether it remains in this cohort. Do not use an intended migration branch as proof that the default branch has already transitioned.

Applications may share many gems without being identical. ACDA, for example, has application-specific dependencies and integration history (including Bulkrax) and must not be treated as a clone of the other Hydra Heads. Its current default-branch dependency state and any modernization work must be verified separately.

## Working Principles

1. Do not replace the fork merely because upstream has newer releases.
2. Do not assume the fork must remain permanently.
3. Reconstruct and understand the incompatibility that originally led to the fork before deciding on a path.
4. Compare actual code and dependency constraints, not version labels alone.
5. Prefer upstream adoption when it is demonstrably compatible with the relevant applications.
6. If full adoption is not viable, evaluate targeted cherry-picks or backports from upstream `main`.
7. Preserve the rationale and tests for every WVU-specific divergence.
8. Validate changes against each relevant consuming application; success in one application does not establish compatibility in all.
9. Keep fork maintenance separate from Rails 8 / Fedora removal / architectural modernization.
10. Do not modify the fork's default branch directly. Follow the task's exact base-branch and feature-branch instructions for any future code work.

## Initial Work

The first task is an inventory and compatibility assessment. It should establish the fork's current state and history, compare it with upstream, recover the original compatibility failure, identify current consumers, and determine whether full upstream adoption or selective synchronization is viable.

No update, rebase, cherry-pick, backport, or replacement is authorized merely by creating this project.
