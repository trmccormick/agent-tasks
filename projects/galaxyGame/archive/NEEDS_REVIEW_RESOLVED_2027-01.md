# Needs Review — Resolved Archive — 2027-01

Completed, closed, or integrated items retained for historical evidence. Full original queue entries are preserved below.

---

### 2027-01-01 — Atmosphere dust JSON compatibility and legacy-row policy (refreshed)

- **Correction to prior status:** the dust compatibility fix is present in current GalaxyGame `develop`; the earlier cross-check looked only at `AtmosphereConcern` and missed the model-level accessor in `CelestialBodies::Spheres::Atmosphere`. Commit `a5e511e900c39f03af2c8c4c3e7ca3c9b444097d` is an ancestor of current `develop`, and the current `Atmosphere` model file contains the getter/setter and normalization callback. `upgrade/rails-8.2` is 135 commits behind current `develop` with no unique commits relative to it; the fix is no longer an unmerged branch-only change.
- **Verified current behavior:** `Atmosphere#dust` normalizes non-Hash stored values in memory and returns a Hash; `dust=` and `before_validation` normalize into a Hash with string keys. String parsing tries `Psych.safe_load` with permitted classes and aliases disabled, then JSON on Psych exceptions. Blank, malformed, scalar, and non-Hash values become `{}`.
- **Caller behavior:** `AtmosphereConcern#increase_dust` and `#decrease_dust` still use Hash operations; the concrete Atmosphere model now provides the compatibility boundary. The concern itself has no normalizer.
- **Independent spec review:** current specs cover Hash create/reload, synthetic YAML strings, malformed strings, arrays, a simulated stored legacy YAML row, in-place changes, and the Geosphere service caller. The legacy-row spec explicitly proves `read_attribute(:dust)` is a String before the public getter normalizes it in memory. The current tests do not assert that a normalized/saved record has a raw `read_attribute(:dust)` Hash after a fresh reload. No tests were executed in this review.
- **Remaining raw-data gap:** no actual legacy production row was available to validate the permitted-class list or confirm the real stored serialization shape. The YAML strings in specs are synthetic.
- **Owner policy still open:** current code silently maps malformed/non-Hash values to `{}`. That behavior is implemented but is not yet a separately confirmed owner decision. Confirm whether to keep silent `{}`, log a warning, or raise; do not silently elevate the current code choice into design policy.
- **Canonical evidence:** [Celestial Body and Sphere Data Model](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/celestial_body_and_sphere_data_model.md) now records the source recheck. Historical completion record: [Restore Atmosphere dust store](tasks/completed/2026-12/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md).
- **Next disposition:** keep the completed code fix closed and integrated; obtain one raw legacy row or confirm none exist; add a raw persistence assertion if required to prove the stored value after normalization/save; and obtain the owner's malformed-dust policy decision. The older 48/81 report and other broad evidence remain deferred unless these checks show they are necessary. Keep the newer December 28 Dependabot report separate.

- **Archive disposition (2027-01-01):** Compatibility fix is integrated on GalaxyGame develop. Owner closed this item as resolved; optional raw-persistence proof and discovery of an actual legacy row are not active queue requirements.
