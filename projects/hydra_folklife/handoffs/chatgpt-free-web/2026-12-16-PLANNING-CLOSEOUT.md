# Hydra Folklife — Planning Closeout — 2026-12-16

## Work and current understanding
Folklife remains a legacy Hydra Head maintained for migration and necessary security/runtime support, not broad modernization.

The project status records the 2026-12-16 import-script and infrastructure fixes as completed, including the corrected mounted export path, import control-file workflow, configuration/documentation updates, and Docker Compose Fedora service network correction. The recorded verification reached the import confirmation prompt and Fedora returned HTTP 302.

The Ruby/runtime alignment work remains a separate maintenance effort. During Solr troubleshooting, the key reported difference was that working Hydra-PEC included `extraction` and `analysis-extras` JARs in `WEB-INF/lib`, while Folklife lacked them; this was identified as the likely explanation for the missing `solr.ICUTokenizerFactory` class. Treat this as a finding to verify in the staged deployment, not a claim that staging has passed.

## Deployment coordination
DevOps is preparing to deploy the updated Folklife branch alongside the live version at a staging URL and pull fresh Fedora images to address a vulnerability. The intent is parallel testing without disturbing the live instance. DevOps is matching the production environment; no elaborate independent test program was requested.

## Next actions
- Let DevOps complete the parallel staging deployment and Fedora image refresh.
- Determine whether the updated branch starts and functions in the matched environment.
- Verify the Solr classpath fix in the deployed environment if the catalog still fails.
- Keep any remaining import work tied to actual migration/preservation needs; MFCS retirement is relevant to whether further import repair is worthwhile.
- Research Folklife changes against every relevant local `hydra*` repository before recommending backports. Do not blindly copy configuration.

## Boundaries
No production deployment or changes to the live instance as part of this staging effort. No blanket backports or modernization.

## Changes and commits
This is a planning handoff. It records existing project status and the owner's DevOps plan; it does not claim that the staging deployment or Fedora image refresh has completed.
