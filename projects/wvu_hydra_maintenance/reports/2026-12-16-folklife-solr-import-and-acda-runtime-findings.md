# WVU Hydra Maintenance Findings — Folklife Solr and Import Recovery; ACDA Fedora Configuration

**Date:** 2026-12-16  
**Status:** Initial shared report; some deployment details remain unverified  
**Related application workspaces:** `projects/hydra_folklife/`, `projects/hydra_acda_portal_public/`

## Purpose

Capture reusable findings from the recent Hydra Folklife runtime and import troubleshooting, together with the current ACDA Fedora configuration observation. This is a shared maintenance record, not authorization to change other applications. Cross-application comparisons beyond the evidence below are deferred.

## 1. Hydra Folklife — Solr ICU tokenizer failure

### Symptom

The Folklife catalog returned HTTP 500 because Solr could not initialize the `hydra_dev` core. The schema initialization failed while loading `solr.ICUTokenizerFactory`.

### Root cause established by sibling comparison

Folklife and the working `hydra-pec` setup used the same Solr `9.8.0` image, core/configuration approach, schema, and startup script. The material difference was in the Solr container command:

- PEC copied JARs from both `/opt/solr/modules/extraction/lib/*` and `/opt/solr/modules/analysis-extras/lib/*` into `/opt/solr/server/solr-webapp/webapp/WEB-INF/lib/` before running its startup script.
- Folklife did not perform those copies.
- The `analysis-extras` module supplies the ICU tokenizer class required by the schema.

The Folklife development Compose command was updated to match the working PEC classpath setup. Reported verification: Solr container healthy, `hydra_dev` core active, ICU initialization error gone, schema query successful, Solr query returned status 0, and `/catalog?q=*` returned HTTP 200.

### Reusable troubleshooting rule

When a Hydra Head reports a Solr plugin/class loading error, compare it with a working sibling using the same Solr version before changing schema or adding arbitrary configuration. Compare:

1. Actual Solr image and version.
2. Container command and startup scripts.
3. Module JARs and effective webapp classpath.
4. Configset/schema actually loaded by the core.
5. Core creation and initialization sequence.
6. Container environment and mounts.
7. Persistent-volume state.

Do not infer that a plugin is absent from the image until the effective runtime classpath and startup behavior have been compared.

## 2. Hydra Folklife — import/recovery workflow

A subsequent report from the Folklife work described fixes to the MFCS export import path and Fedora interaction:

| Issue | Reported cause | Reported fix |
|---|---|---|
| Export path mismatch | Code expected `/mfcs_export/*`, while the mounted export path was `/mnt/nfs-exports/mfcs-exports/*` | Updated import paths |
| Missing method | `ImportLibrary.prompt` was undefined | Added the method |
| Fedora hostname resolution | `fcrepo` lacked the `hydra` network attachment in Compose | Added `networks: - hydra` to dev and prod Compose files |
| Tombstone deletion | Curl DELETE did not supply Fedora credentials | Added Fedora authentication and retry delays |

### Reported verification

The implementation report stated that:

- Control file `/control/mfcs/1753467912.yaml` was detected.
- Export directory `/export/1753467912/` was found and JSON records were read.
- An existing-record conflict was detected.
- A tombstone was deleted using authenticated Fedora curl.
- The retry succeeded on its first attempt.
- The control file moved to `finished`.
- The import completed, and `status.md` and `needs_review.md` were updated with the reported results.
- The fixes were committed.

### Important evidence limitation

The exact Fedora target used for the tombstone deletion and import test has not yet been confirmed (isolated development Fedora versus production Fedora). Treat the successful run as reported evidence, but do not infer production validation. Authenticated tombstone deletion is destructive; before relying on this procedure against production, confirm the test target and the intended record/deletion scope.

MFCS retirement may mean routine new imports are no longer expected. Saved exports must nevertheless remain importable for controlled testing, restoration, and migration. Therefore, application availability, Fedora connectivity, and successful end-to-end import/recovery are separate capabilities and must be verified separately.

## 3. ACDA — Fedora configuration observation

The public `wvulibraries/hydra_acda_portal_public` repository's current `main` Compose files select:

- `fcrepo/fcrepo:7-tomcat10` in `docker-compose.yml`.
- `fcrepo/fcrepo:7-tomcat10` in `docker-compose.dev.yml`.

However, repository artifacts are inconsistent:

- `Dockerfile.fcrepo` still specifies Fedora `6.5.1` on Tomcat 9.
- The README architecture description still refers to Fedora 6.5.1 / Tomcat 9.

This establishes the Compose configuration in the repository, not the version currently running on the production or development VMs. Runtime/deployment confirmation remains outstanding. The stale Dockerfile and README should be treated as documentation/build-artifact discrepancies to assess, not as proof that deployed ACDA is still on Fedora 6.

ACDA is architecturally distinct from the other Hydra Heads, notably using PostgreSQL. Do not blindly apply another application's database, service, or deployment assumptions to ACDA.

## 4. Shared maintenance lessons to carry forward

- Compare failing services against a working sibling before changing configuration; preserve the exact working differences that explain the failure.
- Validate effective runtime behavior, not just image tags or checked-in configuration.
- Keep Compose development and production service networking consistent where the application depends on service-name resolution; verify both files rather than assuming parity.
- Remove obsolete top-level Compose `version:` declarations when touching Compose files; modern Docker Compose does not require them.
- Treat connectivity checks and end-to-end import/recovery tests as distinct validation levels.
- Record whether tests used isolated development services or production infrastructure, especially before destructive Fedora operations.
- Preserve per-application exceptions and architectural differences in the shared inventory.

## 5. Deferred work

The broader comparison of the other WVU Hydra Head setups is intentionally deferred. This report does not claim that the Folklife/PEC Solr setup or the ACDA Fedora configuration is shared by every application. Establish those facts through a separate, evidence-based inventory effort before proposing cross-site changes.

## Source records

- Folklife project workspace: [`projects/hydra_folklife/`](../hydra_folklife/)
- ACDA project workspace: [`projects/hydra_acda_portal_public/`](../hydra_acda_portal_public/)
- Working sibling reference: `hydra-pec` repository (local application repository; compare against its actual current Compose/startup files when doing the deferred inventory).
