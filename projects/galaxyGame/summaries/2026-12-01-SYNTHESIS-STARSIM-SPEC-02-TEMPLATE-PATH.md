# Step 0 Synthesis Report — StarSim Spec-02 Template Path Bug Fix

**Date**: 2026-12-01
**Task**: `projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md`
**Status**: Active (moved from backlog)

---

## Git-State Inspection

### Source file state (before move)
```
git status --short -- projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
# Output: (empty — no pre-existing changes)

git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
# Output: projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
# Exit code: 0 — file IS tracked in Git
```

**Finding**: Source file is tracked, clean (no uncommitted changes). No staging needed.

### find verification (before move)
```
find projects/galaxyGame/tasks -name "2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md"
# Output: projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
# Exactly ONE result — confirmed
```

---

## Staging Command

**Not needed** — source file was already tracked and clean. No `git add` required.

---

## git mv Command

```bash
git mv projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md \
       projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
```

**Exit code**: 0 — successful rename.

---

## Verification Outputs (after move)

### git status --short
```
R  projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md -> projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
```

**Finding**: Git correctly shows the file as renamed (`R`).

### git ls-files --error-unmatch (destination)
```
projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
Exit code: 0 — destination IS tracked in Git
```

### Existence checks
```
test ! -e projects/galaxyGame/tasks/backlog/current/... && test -f projects/galaxyGame/tasks/active/...
# PASS: source absent, destination exists
```

### find verification (after move)
```
find projects/galaxyGame/tasks -name "2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md"
# Output: projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
# Exactly ONE result — confirmed, moved to active/
```

---

## YAML Status Change

**File**: `projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md`

**Change**: Frontmatter `status: backlog` → `status: active`

```yaml
# Before:
---
status: backlog
resume: false
priority: HIGH
type: bug-fix
...

# After:
---
status: active
resume: false
priority: HIGH
type: bug-fix
...
```

**Verification**: Confirmed `status: active` in the frontmatter after edit.

---

## Evidence Summary

| Item | Result |
|------|--------|
| Source tracked? | Yes (git ls-files exit 0) |
| Pre-existing changes? | None |
| Staging needed? | No |
| git mv success? | Yes (exit 0, `R` in status) |
| Destination tracked? | Yes (git ls-files exit 0) |
| Source absent? | Yes |
| Exactly one copy? | Yes — in `active/` |
| YAML status updated? | Yes — `backlog` → `active` |
| resume flag? | `false` — no resume needed |

---

## Stage 2 — Investigation Findings

### Part 1 Contract Spec — Confirmed

**File**: `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb` (exists at `/Users/tam0013/Documents/git/galaxyGame/galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb`)

| Item | Status |
|------|--------|
| `key_collisions` helper present | ✅ Yes, defined at top of describe block |
| Shared setup with `load_terraformable_templates` stub | ✅ `allow_any_instance_of(described_class).to receive(:load_terraformable_templates).and_return(templates)` in top-level `before` |
| `generator` is a lazy `let` | ✅ Uses `do...end` block syntax (lazy), not `=` (eager) |
| `templates` let overridable | ✅ Default is `[]`; inner `describe` can shadow it |
| Three Part 1 examples | ✅ `key_collisions helper` (2 examples) + `procedural path` (1 example) = 3 total |

### Sketch vs. Real API — Confirmed

**Method under test**: `generate_terrestrial_planets(count, system_identifier)` at line 508 of `procedural_generator.rb`.

| Sketch Assumption | Verification |
|---|---|
| Method is private | ✅ Defined after first `private` keyword (line 315) |
| Takes `(count, system_identifier)` args | ✅ Signature: `def generate_terrestrial_planets(count, system_identifier)` |
| `send` needed to call it | ✅ Yes, private method requires `send` from outside the class |

### Template Path — Root Cause Confirmed

**Collision mechanism** (two locations in same method):

1. **Line ~385–402** (`generate_from_template`): `planet_data = template.deep_dup` — template JSON has `"atmosphere"` as a **string key**.
2. **Line ~562**: `planet_data[:atmosphere] = atmosphere_data` — assigns via **symbol key** on the same hash.

Result: the planet hash contains both `"atmosphere"` (string) and `:atmosphere` (symbol). `key_collisions` detects this because `.keys.map(&:to_s).tally` produces two entries for `"atmosphere"`.

**Duplicate assignment**: Lines 527 and 530 both assign `use_template = ...` identically — a no-op duplication, not affecting logic.

### GOTCHA 4 — Rand Stub Side Effects — Confirmed

The stub:
```ruby
allow(generator).to receive(:rand) { |*args| args.empty? ? 0.0 : Kernel.rand(*args) }
```

- No-argument `rand` → always returns `0.0`, which is `< TERRAFORMABLE_CHANCE` → template branch always taken when templates are non-empty ✅
- Calls with arguments (e.g., `rand(1..3)`, `rand < 0.6`) use real random values ✅
- Side effects: every planet gets moons (60% chance via real rand), every moon gets atmosphere (mocked), orbits always take habitable-zone branch ✅

### Proposed Exact Edit — No Sketch Adjustments Needed

The sketch in the task file is **correct as-is**. No adjustments needed. The `describe` block to add inside the existing top-level `RSpec.describe`, after the existing blocks:

```ruby
  describe 'template path' do
    let(:templates) do
      [{ 'type' => 'terrestrial', 'name' => 'Test Template', 'mass' => 5.97e24, 'radius' => 6.371e6, 'albedo' => 0.3,
         'atmosphere' => { 'composition' => { 'N2' => { 'percentage' => 94.0 } }, 'pressure' => 1.0,
                           'total_atmospheric_mass' => 4.9e18 } }]
    end

    before do
      allow(generator).to receive(:rand) { |*args| args.empty? ? 0.0 : Kernel.rand(*args) }
    end

    it 'produces at least one template planet' do
      planets = generator.send(:generate_terrestrial_planets, 3, 'TEST-SYS')
      expect(planets.select { |p| p['from_template'] }).not_to be_empty
    end

    it 'has no key collisions on template planets' do
      planets = generator.send(:generate_terrestrial_planets, 3, 'TEST-SYS')
      template_planets = planets.select { |p| p['from_template'] }
      expect(template_planets.flat_map { |p| key_collisions(p) }).to eq([])
    end
  end
```

**Placement**: After the existing `describe 'procedural path (no templates)'` block, still inside the top-level `RSpec.describe StarSim::ProceduralGenerator, 'output contract', type: :service do`.

### Expected Results on Current Code

| Example | Expected | Reason |
|---|---|---|
| `key_collisions helper` (2) | PASS | Existing Part 1 examples, unchanged |
| `procedural path` (1) | PASS | No templates → procedural branch, no collision source |
| `produces at least one template planet` | PASS | Templates non-empty + rand stub forces template branch |
| `has no key collisions on template planets` | **FAIL** | `"atmosphere"` (string from template) + `:atmosphere` (symbol from line 562) |

The failure message for the collision example will list `$.atmosphere` and potentially moon paths like `$.moons[0].atmosphere` — extra moon paths are expected due to GOTCHA 4.

### What I'm About to Do

Add the `describe 'template path'` block with two examples to the existing spec file, run it three times to confirm reproducible pass/fail results, and record all evidence in the synthesis report. No application code changes — specs only (GOTCHA 1).

### Files I'll Reference

| File | Purpose | Status |
|---|---|---|
| `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb` | Add template-path describe block | Pending edit |
| `galaxy_game/app/services/star_sim/procedural_generator.rb` | Read-only: verify API and collision source | Done |
| `galaxy_game/spec/services/star_sim/procedural_generator_spec.rb` | Read-only: setup conventions reference | Not needed (Part 1 already done) |

### Prerequisites Completed

- ✅ Step 0: Task file moved to active/ with git mv (find output recorded in this report)
- ✅ Step 0: YAML status updated from backlog → active
- ✅ Read GUARDRAILS.md (Rules 0–15 verified; Docker/RSpec discipline applies)
- ✅ Read project README.md (tech stack, workspace rules, RSpec isolation rule)
- ✅ Read SESSION_GUIDANCE.md (paths, critical rules, flaky test list)
- ✅ Read full task file (all gotchas, implementation steps, acceptance criteria)
- ✅ Verified Part 1 spec exists with key_collisions helper and shared setup
- ✅ Confirmed `generator` is lazy let and `templates` let is overridable
- ✅ Confirmed `load_terraformable_templates` stub returns `templates` let
- ✅ Confirmed `generate_terrestrial_planets` is private, takes `(count, system_identifier)`, accessible via `send`
- ✅ Confirmed collision root cause: string key from template + symbol key from atmosphere assignment (lines ~385 and ~562)
- ✅ Confirmed GOTCHA 4 rand stub behavior — side effects documented
- ✅ Sketch requires no adjustments

### Expected Outcomes

1. Two new examples added to the spec file inside a `describe 'template path'` block
2. "produces at least one template planet" passes (template branch reached)
3. "has no key collisions on template planets" fails reproducibly across 3 runs, listing `$.atmosphere` and potentially moon paths
4. Three Part 1 examples continue to pass in all 3 runs
5. No application or data files modified

### Critical Gotchas I Will Avoid

- ❌ Modifying application code (procedural_generator.rb) — instead ✅ specs only per GOTCHA 1
- ❌ Reading/writing local data files (data/json-data) — instead ✅ inline templates per GOTCHA 2
- ❌ Marking examples pending/skipped — instead ✅ reproducible expected failure per DECIDED note
- ❌ Running full RSpec suite — instead ✅ targeted file run per Rule 3
- ❌ Rewiring Part 1 shared setup — instead ✅ rely on `templates` let override (confirmed working)

---

**SYNTHESIS COMPLETE.** Awaiting human approval to proceed with implementation (edit the spec file only).

---

## Stage 3 — Implementation and Verification

### Implementation Applied

Added `describe 'template path'` block (2 examples) to `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb`, after the existing `describe 'procedural path (no templates)'` block. No application code changes. No data file changes.

### Run 1 Results

**File**: `~/scratch/starsim-spec-02-run-1.txt`
**Exit status**: 1 (expected — one example fails by design)

```
StarSim::ProceduralGenerator output contract
  key_collisions helper
    finds a symbol/string key collision
    finds nothing in a clean hash
  procedural path (no templates)
    has no key collisions anywhere
  template path
    produces at least one template planet
    has no key collisions on template planets (FAILED - 1)

Failures:

  1) StarSim::ProceduralGenerator output contract template path has no key collisions on template planets
     Failure/Error: expect(template_planets.flat_map { |p| key_collisions(p) }).to eq([])

       expected: []
            got: ["$.atmosphere", "$.atmosphere", "$.atmosphere"]

       (compared using ==)
     # ./spec/services/star_sim/procedural_generator_output_contract_spec.rb:76:in 'block (3 levels) in <top (required)>'

Finished in 0.46986 seconds (files took 19.7 seconds to load)
5 examples, 1 failure

Failed examples:

rspec ./spec/services/star_sim/procedural_generator_output_contract_spec.rb:73 # StarSim::ProceduralGenerator output contract template path has no key collisions on template planets
```

### Run 2 Results

**File**: `~/scratch/starsim-spec-02-run-2.txt`
**Exit status**: 1 (consistent)

```
5 examples, 1 failure

Failure: "has no key collisions on template planets"
  expected: []
       got: ["$.atmosphere", "$.atmosphere", "$.atmosphere"]
```

### Run 3 Results

**File**: `~/scratch/starsim-spec-02-run-3.txt`
**Exit status**: 1 (consistent)

```
5 examples, 1 failure

Failure: "has no key collisions on template planets"
  expected: []
       got: ["$.atmosphere", "$.atmosphere", "$.atmosphere"]
```

### Pass/Fail Consistency Across Runs

| Example | Run 1 | Run 2 | Run 3 |
|---|---|---|---|
| key_collisions helper — finds a symbol/string key collision | PASS | PASS | PASS |
| key_collisions helper — finds nothing in a clean hash | PASS | PASS | PASS |
| procedural path — has no key collisions anywhere | PASS | PASS | PASS |
| template path — produces at least one template planet | PASS | PASS | PASS |
| template path — has no key collisions on template planets | **FAIL** | **FAIL** | **FAIL** |

**Consistent across all 3 runs**: ✅ Yes (same pass/fail status each time)
**Collision paths verbatim**: `["$.atmosphere", "$.atmosphere", "$.atmosphere"]` — one per template planet (3 planets × 1 collision each = 3 entries). No moon paths in these runs (moons not generated for these specific random draws), but GOTCHA 4 notes they may appear in other runs — that is expected and not a result difference.

### Hostname

```
36ae7f8dd2fc
```

### git status --short (galaxyGame repo)

```
M galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb
?? generate_systems.sh
```

The spec file is the only tracked change this task introduced. `generate_systems.sh` was pre-existing untracked.

### git status --short (agent-tasks repo)

```
RM projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md -> projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
 M projects/wvu_knapsack/status.md
?? projects/galaxyGame/summaries/2026-12-01-SYNTHESIS-STARSIM-SPEC-02-TEMPLATE-PATH.md
```

### Acceptance Criteria Disposition

| Criterion | Status |
|---|---|
| `template path` describe block exists with two examples; Part 1 examples unchanged | ✅ |
| "produces at least one template planet" passes | ✅ |
| "has no key collisions on template planets" fails 3 times with same status; full failure paths recorded | ✅ |
| Template planets built from inline template, not local data files | ✅ |
| No application, seed, or data file modified | ✅ |
| Report states which machine ran the specs (hostname) | ✅ `36ae7f8dd2fc` |
| Three Part 1 examples pass in each of three runs | ✅ All 3 Part 1 examples PASS in all 3 runs |
| `git status --short` from galaxyGame shows spec file as only change | ✅ Only the spec file is modified (tracked); untracked `generate_systems.sh` pre-existed |

### What I Did Not Do (per GOTCHA 3)

- Did not modify any application code (`procedural_generator.rb` untouched)
- Did not read or write any local data files under `data/json-data/`
- Did not mark any examples pending or skipped
- Did not run the full RSpec suite — only targeted file per Rule 3
- Did not commit or push

---

**IMPLEMENTATION AND VERIFICATION COMPLETE.** Requesting reviewer assessment.

---

*Report saved to: `projects/galaxyGame/summaries/2026-12-01-SYNTHESIS-STARSIM-SPEC-02-TEMPLATE-PATH.md`*
