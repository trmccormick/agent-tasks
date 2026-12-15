# Planetary Workspace — Corrected Implementation Plan

**Created**: 2026-11-17  
**Type**: READ-ONLY assessment (no code changes)  
**Scope**: Layout alignment for Admin and Player Planetary views with the established shared workspace pattern

---

## 1. Established Layout Requirements

Per `galaxyGame/docs/wiki/ui/02_player_view_architecture.md` (ESTABLISHED INTENT — 2026-11-17) and `galaxy-game-ui/docs/wiki/screen-concepts-and-wireframes.md` section 1A:

### Three Distinct Areas

| Area | Purpose | Constraints |
|------|---------|-------------|
| **Persistent far-left game navigation** | Global application/game navigation (system catalog, assets, economy, research, etc.) | Must NOT contain Planetary canvas controls. Separate from the workspace. Persists across all views. |
| **Left/main workspace pane** | Contains the Planetary canvas + ALL Planetary canvas controls directly beneath it | Controls include layer selection, map levels, zoom, identification, and other canvas-specific actions. Only this pane holds controls. |
| **Right workspace data pane** | Contains Planetary data and contextual information | Extends full workspace height alongside BOTH canvas AND its bottom control area. Must NOT contain visualization controls. Informational only. |

### Visual Structure

```
┌─────────────┬──────────────────────────────────┬───────────────────┐
│ Persistent  │   Left/main workspace pane       │                   │
│ far-left    │                                  │   Right data pane │
│ navigation  │   ┌────────────────────────────┐ │   (full height)   │
│ (global app │   │     Planetary canvas        │ │                   │
│  nav only)  │   └────────────────────────────┘ │                   │
│             │   ───────────────────────────      │                   │
│             │   Canvas controls beneath canvas   │                   │
│             │                                  │                   │
└─────────────┴──────────────────────────────────┴───────────────────┘
```

### Critical Design Rules

- Map and visualization controls belong **underneath** the canvas in the left pane.
- The right data panel extends alongside the canvas AND its control area (full height).
- No controls in the persistent far-left navigation or the right data panel.
- Admin-only actions must be clearly separated from Player controls.

---

## 2. Player Planetary — Prototype (galaxy-game-ui)

### Verified Current Structure

**File**: `galaxy-game-ui/galaxy-game-ui/app/views/player/planetary.html.erb`  
**Layout shell**: `dashboard.html.erb` (shared sidebar + main content area)  
**CSS**: `app/assets/stylesheets/pages/player_planetary.css`  
**JS**: `app/javascript/player/planetary.js`  
**Route**: `GET /player/planetary` → `player#planetary`

### Current DOM Layout (verified from code)

```
<body class="min-h-screen flex flex-col ...">
  <header>                          <!-- Topbar: branding, nav links -->
  <div class="flex flex-1 overflow-hidden">   <!-- Dashboard shell -->
    <aside class="w-56 ...">        <!-- Persistent sidebar (224px) -->
      Account / Player / Galaxy / Operations / Admin sections
    </aside>
    <main class="flex-1 overflow-y-auto p-6">
      <div class="max-w-6xl mx-auto">
        <!-- planetary.html.erb content starts here -->
        <div class="planetary-header">...</div>       <!-- Header line -->
        <div class="planetary-toolbar">               <!-- TOOLBAR ABOVE MAP -->
          <div class="layer-selector">...</div>        <!-- Layer buttons -->
          <div class="planetary-controls">...</div>    <!-- Zoom + reset -->
        </div>
        <div class="planetary-body">                  <!-- Canvas + data side-by-side -->
          <div class="planetary-map">                 <!-- Left: canvas (flex:1) -->
            <canvas id="planetCanvas" ...></canvas>
          </div>
          <aside class="planetary-data-panel">        <!-- Right: data (280px fixed) -->
            Atmosphere / Biosphere / Geosphere / Hydrosphere sections
          </aside>
        </div>
      </div>
    </main>
  </div>
</body>
```

### Exact Deviations from Established Layout

#### DEVIATION 1: Toolbar is above the canvas, not beneath it

**Current**: `.planetary-toolbar` sits between `.planetary-header` and `.planetary-body`. It contains layer buttons AND zoom/reset controls.

**Problem**: The established layout requires ALL canvas controls to be directly beneath the canvas within the left pane. The toolbar currently spans the full width of the content area (above both canvas and data panel).

**Evidence in code**:
```erb
<!-- Toolbar above the map -->
<div class="planetary-toolbar">
  <div class="layer-selector">...</div>
  <div class="planetary-controls">...</div>
</div>

<!-- Map and data panel area -->
<div class="planetary-body">
  <div id="canvasWrapper" class="planetary-map">...</div>
  <aside id="dataPanel" class="planetary-data-panel">...</aside>
</div>
```

#### DEVIATION 2: Right data panel does not extend alongside the control area

**Current**: `.planetary-body` is `display: flex` with `.planetary-map` (flex:1) and `.planetary-data-panel` (width: 280px). The toolbar sits OUTSIDE this flex container.

**Problem**: When controls move beneath the canvas, the right data panel must extend alongside BOTH the canvas AND the control area. Currently it only extends alongside the canvas because the toolbar is a separate element above `.planetary-body`.

**Evidence in CSS**:
```css
.planetary-body {
  display: flex;
  flex: 1;
  overflow: hidden;
  height: calc(100vh - 240px);   /* Toolbar + header already consumed */
}
```

The `calc(100vh - 240px)` accounts for toolbar height but the right panel doesn't extend into where controls will be.

#### DEVIATION 3: Sidebar contains both persistent nav AND workspace-specific elements

**Current**: The dashboard sidebar has sections: Account, Player (Planetary link), Galaxy (#galaxy, #systems, #settlements), Operations (#economy, #research, #missions), Admin (Admin Console, AI Manager links).

**Analysis**:
- **Persistent application navigation**: Account section, Player heading with Planetary link — these are legitimate persistent nav.
- **Galaxy section** (`#galaxy`, `#systems`, `#settlements`): These use `data: { turbo_frame: :main_content }` which suggests they were intended to load content into the main area via Turbo frames. They are application-level navigation (system catalog), NOT workspace-specific controls. This is acceptable as persistent nav.
- **Operations section** (`#economy`, `#research`, `#missions`): Same pattern — application-level navigation. Acceptable.
- **Admin section**: Conditional admin links. Acceptable as persistent nav.

**Verdict**: The sidebar itself is structurally correct for persistent navigation. None of these items are Planetary canvas controls, so they don't violate the established layout. However, the Galaxy/Operations links use `#` hrefs with turbo_frame targets that don't exist in the current DOM — this is a separate issue (see Section 7).

### Required Changes for Player

1. **Move toolbar content beneath the canvas** — Layer buttons and zoom/reset controls must move from above the map to inside the left pane, directly below the canvas element.
2. **Restructure `.planetary-body`** — The flex container should wrap both the canvas+controls column (left) and the data panel (right). Controls become part of the left column's content flow.
3. **Ensure right data panel extends full height** — The data panel must extend alongside the combined canvas+controls area, not just the canvas.

---

## 3. Admin Planetary — Main Application (galaxyGame)

### Clarification: Which "Admin Planetary" View?

The main application has multiple views related to planetary/celestial body inspection:

| View | Location | Context |
|------|----------|---------|
| **Celestial Body Show** | `galaxy_game/app/views/celestial_bodies/show.html.erb` | Admin-facing data display (physical properties, atmosphere, materials, hydrosphere, geosphere, biosphere) |
| **Celestial Body Map** | `galaxy_game/app/views/celestial_bodies/map.html.erb` | Admin-facing map viewer with canvas + right-side controls |
| **Game Celestial Body Detail** | `galaxy_game/app/views/game/celestial_body_detail.html.erb` | Player-facing view (green-on-black SimEarth aesthetic) with left tool panel, center canvas, right details panel |

The wiki references "Admin Planetary" as the main-app Monitor/Planetary functionality. The most relevant Admin views are:

### 3A. Celestial Body Show (Admin Data Display)

**File**: `galaxy_game/app/views/celestial_bodies/show.html.erb`  
**Route**: `GET /celestial_bodies/:id` → `celestial_bodies#show`  
**Layout**: No custom layout — uses `application.html.erb` (bare `<body><%= yield %></body>`)

#### Current Structure (verified from code)

```html
<div class="admin-main-container" style="display: grid; grid-template-columns: 250px 1fr; grid-template-rows: auto 1fr; min-height: 100vh;">
  <header class="admin-header">...</header>
  <aside class="admin-sidebar">
    <!-- NAVIGATION section -->
    <div class="admin-tool-section">
      <h3>NAVIGATION</h3>
      <a href="/celestial_bodies">All Bodies</a>
      <a href="/admin/celestial_bodies/:id/monitor">Admin Monitor</a>
      <a href="/admin">Admin Dashboard</a>
      <a href="/">Main Game</a>
    </div>
    <!-- ACTIONS section -->
    <div class="admin-tool-section">
      <h3>ACTIONS</h3>
      <button onclick="exportData()">Export Data</button>
    </div>
    <!-- QUICK STATS section -->
    <div class="admin-tool-section">...</div>
  </aside>
  <main class="admin-content">
    <!-- Physical Properties, Atmosphere, Materials, Hydrosphere, Geosphere, Biosphere sections -->
  </main>
</div>
```

#### Deviations from Established Layout

1. **No persistent far-left navigation** — This view has its own embedded sidebar (`admin-sidebar`) that serves as both navigation AND workspace controls. It is not connected to any global application nav.
2. **Controls mixed with navigation in sidebar** — The sidebar contains:
   - **Navigation elements**: "All Bodies", "Admin Monitor", "Admin Dashboard", "Main Game" — these are application/workspace navigation.
   - **Action elements**: "Export Data" — this is an Admin-specific action.
   - **Quick stats**: Display-only data (Size, Gravity, Density).
3. **No canvas** — This view is purely informational (data display), not a visualization workspace. It does NOT have a Planetary map canvas.
4. **Grid layout with embedded sidebar** — Uses `grid-template-columns: 250px 1fr` for its own internal layout, separate from any global nav.

**Verdict**: This is NOT a Planetary workspace view. It's an Admin data display page. The established two-pane pattern applies to Planetary views (with canvas), not to data-only pages. However, if this were to be extended with a canvas, the sidebar would need restructuring per the established pattern.

### 3B. Celestial Body Map (Admin Map Viewer)

**File**: `galaxy_game/app/views/celestial_bodies/map.html.erb`  
**Route**: `GET /celestial_bodies/:id/map` → `celestial_bodies#map`  
**Layout**: Self-contained (no layout file, inline styles)

#### Current Structure (verified from code)

```html
<body>
  <a href="/celestial_bodies">Back to List</a>
  <div id="mapContainer" style="display: flex; gap: 20px;">
    <div id="canvasWrapper">
      <canvas id="planetCanvas" width="800" height="400"></canvas>
    </div>
    <div id="controls" style="width: 300px;">
      <h2>Map</h2>
      <div class="control-group">
        <label>Zoom</label>
        <input type="range" id="zoom">
      </div>
      <div class="control-group">
        <h3>Visible Layers:</h3>
        <input type="checkbox" id="layerLavaTubes"> Lava Tubes
        <input type="checkbox" id="layerCraters"> Craters
        <input type="checkbox" id="layerSettlements"> Settlements
      </div>
      <div id="featureInfo">...</div>
    </div>
  </div>
</body>
```

#### Deviations from Established Layout

1. **Controls are in the RIGHT pane** — Zoom slider and layer checkboxes are in `#controls` (300px wide) to the RIGHT of the canvas. This is the OPPOSITE of the established pattern where controls should be beneath the canvas in the left pane.
2. **No persistent navigation** — Self-contained page with no sidebar or global nav.
3. **Right pane contains controls, not data** — The right panel has zoom controls and layer toggles (canvas controls) plus a feature info display. Per established layout, the right pane should be informational only.
4. **No header line** — No body facts or identification header above the canvas.

**Verdict**: This view has the control placement inverted relative to the established pattern. Controls are on the right instead of beneath the canvas. The right pane contains visualization controls instead of data.

### 3C. Game Celestial Body Detail (Player-Facing)

**File**: `galaxy_game/app/views/game/celestial_body_detail.html.erb`  
**Route**: `GET /game/celestial_body/:id` → `game#celestial_body_detail`  
**Layout**: Self-contained (inline styles, no layout file)

#### Current Structure (verified from code)

```html
<body>
  <div id="mainContainer" style="display: grid; grid-template-columns: 250px 1fr 350px; grid-template-rows: 80px 1fr;">
    <!-- Header row -->
    <div id="header">...</div>

    <!-- Left Panel: Tools (250px) -->
    <div id="toolPanel">
      <div class="tool-section">
        <h3>File Operations</h3>
        <button onclick="location.href='/'">System Overview</button>
        <button id="savePlanet">Save Status</button>
        <button id="snapshot">Snapshot</button>
        <button>Run Simulation</button>
      </div>
      <div class="tool-section">
        <h3>View Modes</h3>
        <button id="map">Map</button>
        <button id="globe">Globe</button>
        <button id="terrain">Terrain</button>
        <button id="temperature">Temperature</button>
        <button id="rainfall">Rainfall</button>
      </div>
      <div class="tool-section">
        <h3>Systems</h3>
        <button id="geosphere">Geosphere</button>
        <button id="atmosphere">Atmosphere</button>
        <button id="hydrosphere">Hydrosphere</button>
        <button id="biosphere">Biosphere</button>
        <button id="civilization">Civilization</button>
      </div>
      <div class="tool-section">
        <h3>Analysis</h3>
        <button id="airSample">Atmosphere Composition</button>
        <button id="waterSample">Water Composition</button>
        <button id="biomes">Biomes</button>
        <button id="lifeForms">Life-Forms</button>
      </div>
    </div>

    <!-- Main Content (1fr) -->
    <div id="mainContent">
      <div class="planet-header">...</div>
      <div class="canvas-container">
        <canvas id="planetCanvas" width="800" height="600"></canvas>
      </div>
    </div>

    <!-- Right Panel: Details (350px) -->
    <div id="detailsPanel">
      <div class="detail-section">...</div>
    </div>
  </div>
</body>
```

#### Deviations from Established Layout

1. **Three-column grid instead of two-pane workspace** — Uses `250px | 1fr | 350px` grid. The established pattern is persistent nav (separate) + left workspace pane + right data pane.
2. **Left panel mixes application navigation with canvas controls** — Contains:
   - **Application navigation**: "System Overview" button (links to root). This is global app navigation, not workspace-specific.
   - **Admin/operational actions**: "Save Status", "Snapshot", "Run Simulation" — these are Admin-specific operational actions.
   - **Canvas controls**: "Map", "Globe", "Terrain", "Temperature", "Rainfall", "Geosphere", "Atmosphere", "Hydrosphere", "Biosphere", "Civilization" — layer/view mode toggles.
   - **Analysis tools**: "Atmosphere Composition", "Water Composition", "Biomes", "Life-Forms".
3. **Canvas controls are in the left panel, not beneath the canvas** — All layer/view buttons are in the tool panel (left column) instead of directly beneath the canvas.
4. **Right panel contains data AND action buttons** — The details panel has planet information plus action buttons ("View Surface", "View Settlement", etc.). Per established layout, the right pane should be informational only.
5. **No persistent far-left navigation** — Self-contained page with its own embedded tool panel.
6. **Canvas is in the center column, not the left workspace pane** — The canvas sits in the middle of a three-column grid rather than occupying the left workspace pane.

**Verdict**: This view has significant structural deviations. It mixes application navigation, Admin actions, and canvas controls in the left panel. Canvas controls are in the wrong location (left panel instead of beneath canvas). The right panel contains action buttons that shouldn't be there per established layout.

---

## 4. Recommended Implementation

### 4A. Player Planetary — Prototype Changes

**Repository**: `galaxy-game-ui`  
**Priority**: Required to align with established layout

#### Change 1: Restructure ERB template

**File**: `galaxy-game-ui/galaxy-game-ui/app/views/player/planetary.html.erb`

**Why**: Toolbar is above the canvas; controls must be beneath it in the left pane.

**Proposed structural change**:
```
Current order:
  .planetary-header (body facts)
  .planetary-toolbar (layer buttons + zoom)     ← MOVE THIS
  .planetary-body (canvas | data panel)

New order:
  .planetary-header (body facts)
  .planetary-body (canvas+controls | data panel)
    .planetary-canvas-area (left column)
      #canvasWrapper (map canvas)
      .planetary-toolbar (layer buttons + zoom) ← HERE, beneath canvas
    .planetary-data-panel (right column, full height)
```

**Required**: Yes — this is the core layout correction.

#### Change 2: Update CSS for new structure

**File**: `galaxy-game-ui/galaxy-game-ui/app/assets/stylesheets/pages/player_planetary.css`

**Why**: Flex container needs to wrap canvas+controls as a column alongside the data panel.

**Proposed CSS changes**:
```css
/* .planetary-body: wraps left column (canvas + controls) and right data panel */
.planetary-body {
  display: flex;
  flex: 1;
  overflow: hidden;
  height: calc(100vh - 240px);  /* May need adjustment after toolbar moves inside */
}

/* New: left column containing canvas and controls */
.planetary-canvas-area {
  display: flex;
  flex-direction: column;
  flex: 1;
  min-width: 0;
  overflow: hidden;
}

/* .planetary-map: canvas only, takes available space in column */
.planetary-map {
  position: relative;
  flex: 1;
  overflow: hidden;
  background: #0a0e1a;
  min-width: 0;
}

/* .planetary-toolbar: now beneath canvas, within left column */
.planetary-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0.35rem 1rem;
  border-bottom: 1px solid rgba(0, 212, 255, 0.1);
  background: var(--gg-bg-surface);
  flex-wrap: wrap;
  gap: 0.4rem;
  /* No longer spans full width — only left column width */
}

/* .planetary-data-panel: extends alongside canvas + controls */
.planetary-data-panel {
  background: var(--gg-bg-surface);
  color: var(--gg-text-primary);
  width: 280px;
  border-left: 1px solid rgba(0, 212, 255, 0.1);
  padding: 0.75rem 0.75rem;
  overflow-y: auto;
  flex-shrink: 0;
  /* Height automatically extends alongside canvas + controls */
}
```

**Required**: Yes — structural CSS changes needed to support new DOM order.

#### Change 3: Verify sidebar navigation is correct

**File**: `galaxy-game-ui/galaxy-game-ui/app/views/layouts/dashboard.html.erb`

**Why**: The sidebar currently has persistent nav elements that are structurally acceptable (none are Planetary canvas controls). No changes needed to the sidebar itself.

**Verdict**: **No change required.** The sidebar correctly contains:
- Account section (persistent)
- Player section with Planetary link (persistent, active-link highlighting works)
- Galaxy section (application-level navigation — system catalog)
- Operations section (application-level navigation)
- Admin section (conditional, persistent)

None of these are Planetary canvas controls. They belong in persistent nav per the established pattern.

### 4B. Admin Planetary — Main Application Changes

**Repository**: `galaxyGame`  
**Scope**: The celestial body views that have canvas/visualization components

#### Change 1: Celestial Body Map — Move controls beneath canvas

**File**: `galaxy_game/app/views/celestial_bodies/map.html.erb`

**Why**: Controls are currently in the right pane (inverted relative to established pattern). They must move beneath the canvas.

**Proposed structural change**:
```
Current:
  #mapContainer (flex row)
    #canvasWrapper (canvas, flex:1)
    #controls (300px, zoom + layers + feature info)

New:
  #mapContainer (flex column or grid)
    #canvasWrapper (canvas)
    #controls-beneath (zoom + layers — beneath canvas)
    #feature-info (right side, data-only)
```

**Required**: Yes — controls are inverted relative to established pattern.

#### Change 2: Game Celestial Body Detail — Restructure three-column grid

**File**: `galaxy_game/app/views/game/celestial_body_detail.html.erb`

**Why**: Three-column grid mixes application nav, Admin actions, and canvas controls. Canvas controls are in the wrong location. Right panel has action buttons that shouldn't be there.

**Proposed structural change**:
```
Current:
  #mainContainer (grid: 250px | 1fr | 350px)
    #header (full width)
    #toolPanel (left, 250px — mixed nav/actions/controls)
    #mainContent (center, canvas + planet header)
    #detailsPanel (right, 350px — data + action buttons)

New:
  [Persistent global nav — separate from this view]
  #workspace (two-pane layout)
    Left pane (visualization):
      Canvas container
      Toolbar beneath canvas (layer/view mode buttons only)
    Right pane (data, full height):
      Planet information (data only, no action buttons)
```

**Categorization of current tool panel elements**:
| Element | Purpose | Recommended Location |
|---------|---------|---------------------|
| "System Overview" | Application navigation | Persistent global nav (not workspace) |
| "Save Status" | Admin/operational action | Right data pane (Admin-only section) or removed if not Player-facing |
| "Snapshot" | Admin/operational action | Right data pane (Admin-only section) or removed |
| "Run Simulation" | Admin/operational action | Right data pane (Admin-only section) or removed |
| Map/Globe/Terrain/Temperature/Rainfall | Canvas view mode controls | Beneath canvas in left pane |
| Geosphere/Atmosphere/Hydrosphere/Biosphere/Civilization | Canvas layer toggles | Beneath canvas in left pane |
| Air Sample/Water Sample/Biomes/Life-Forms | Analysis tools (canvas-related) | Beneath canvas or right data pane (contextual) |

**Required**: Yes — fundamental restructuring needed. This is a known deviation per the task instructions.

#### Change 3: Celestial Body Show — No layout change required

**File**: `galaxy_game/app/views/celestial_bodies/show.html.erb`

**Why**: This is a data-only display page, not a Planetary workspace with canvas. The established two-pane pattern applies to views with visualization canvases.

**Verdict**: **No change required.** If this view were extended with a canvas in the future, it would need restructuring per the established pattern.

### 4C. Layout and Component Reuse Assessment

#### Should Admin and Player share a layout partial?

**Assessment: Partial reuse is justified, but not a single shared component.**

**Justification for partial reuse**:
- Both views need: canvas container, layer selector (natural-world layers), zoom control, right-side data panel structure.
- The visual conventions (dark charcoal/navy, cyan accents, progress bars, section titles) are already established in the prototype and should be mirrored in the main app.

**Reasons to keep separate**:
1. **Different Rails versions**: Prototype is Rails 8.1 with Tailwind CSS; main app is Rails 7 with custom CSS.
2. **Different data sources**: Prototype uses inline mock JSON; main app uses ActiveRecord models and JSON fixtures.
3. **Different controller responsibilities**: Prototype `PlayerController` serves static mock data; main app controllers serve live model data.
4. **Different permissions**: Admin has operational actions (export, generate terrain); Player has inspection-only controls.
5. **Different navigation contexts**: Prototype uses dashboard shell; main app views are self-contained.

**Recommended approach**:
- Create a **local abstraction** in each repo rather than a broad shared component.
- In the prototype: extract the canvas+controls column and data panel as a local partial (e.g., `_planetary_workspace.html.erb`) used by Player Planetary and any future Surface/Settlement views.
- In the main app: create a similar but independent partial for Admin Planetary and Game celestial body views.
- Document the shared visual conventions in the wiki so both implementations follow the same design language without sharing code.

**Verdict**: **Small, local abstractions are safer than broad shared components.** Do not create a shared component across repos. Establish visual convention documentation instead.

---

## 5. Navigation Issue — Galaxy `#galaxy` Link

### Observed Symptom
The URL appeared to change to `/player/planetary#galaxy` while the displayed body remained Earth (no content change).

### Diagnosis

**Root cause**: The dashboard sidebar has Galaxy section links with `href="#galaxy"` and `data: { turbo_frame: :main_content }`:

```erb
<%= link_to '#galaxy', class: "gg-nav-link", data: { turbo_frame: :main_content } do %>
  <span>&#x1F30C;</span> Galaxy
<% end %>
```

**What happens when clicked**:
1. The `href="#galaxy"` causes the browser to navigate to `#galaxy` fragment, changing the URL to `/player/planetary#galaxy`.
2. The `turbo_frame: :main_content` attribute tells Turbo to load the link target into a `<turbo-frame id="main_content">` element.
3. **No such turbo-frame exists** in the dashboard layout — the main content area is a `<div class="max-w-6xl mx-auto">`, not a turbo-frame.
4. Result: URL changes (fragment navigation), but no content loads. The page stays on Earth's Planetary view.

### Responsible Files

| File | Issue |
|------|-------|
| `galaxy-game-ui/galaxy-game-ui/app/views/layouts/dashboard.html.erb` | Galaxy/Operations links use `#` hrefs with turbo_frame targets that don't exist |
| `galaxy-game-ui/galaxy-game-ui/config/routes.rb` | No routes defined for `/galaxy`, `/systems`, `/settlements`, `/economy`, `/research`, `/missions` |

### Proposed Fix (Separate from Layout Task)

1. **Either** define actual routes and controllers for these navigation targets (Galaxy catalog, System viewer, etc.) and update the `href` values to use route helpers.
2. **Or** remove the `data: { turbo_frame: :main_content }` attributes and `#` hrefs if these are placeholder links not yet implemented. Use `href="#" onclick="return false"` or similar to prevent URL changes.
3. **Or** replace with proper placeholder styling (disabled/grayed-out) if these features are not yet available.

### Classification
This is a **separate issue** from the Planetary workspace layout task. It involves sidebar navigation links that predate the Planetary view and affect all pages, not just Planetary. Do not include it in the Planetary layout implementation unless a genuine dependency exists (none does at this time).

---

## 6. Implementation Order and Dependencies

### Genuine Dependencies

1. **Player Planetary layout correction** (prototype) has no dependencies on Admin changes. Can be implemented independently.
2. **Admin celestial body views restructuring** (main app) has no dependencies on Player changes. Can be implemented independently.
3. **Navigation fix** (`#galaxy` links) is independent of both layout tasks.

### Recommended Order

1. **Player Planetary toolbar relocation** (prototype) — Corrects the most clearly documented deviation. Smallest scope, highest confidence.
2. **Admin celestial body map controls relocation** (main app) — Inverted control placement is a clear violation of established pattern.
3. **Game celestial body detail restructuring** (main app) — Largest scope, most complex changes. Requires careful categorization of all sidebar elements.
4. **Navigation fix** (`#galaxy` links) — Separate task, no dependency on layout work.
5. **Reuse assessment implementation** — After both repos are aligned, evaluate whether local partial abstractions are warranted.

---

## 7. Risks and Unresolved Questions

### Verified Facts (confirmed by code inspection)

- Player Planetary toolbar is above the canvas (not beneath it). Confirmed in ERB and CSS.
- Player right data panel does not extend alongside a control area because no control area exists beneath the canvas yet.
- Admin celestial body map has controls on the RIGHT side of the canvas (inverted pattern).
- Game celestial body detail uses a three-column grid mixing application nav, Admin actions, and canvas controls.
- Dashboard sidebar links use `#` hrefs with non-existent turbo-frame targets.
- No shared component exists between the two repos for Planetary views.

### Recommendations (based on established layout intent)

- Player toolbar should move beneath the canvas within the left workspace pane.
- Admin celestial body map controls should move from right pane to beneath the canvas.
- Game celestial body detail should be restructured from three-column grid to persistent nav + two-pane workspace.
- Local partial abstractions (not shared components) are recommended for canvas+controls and data panel patterns.

### Assumptions

- The established layout pattern (two-pane workspace with controls beneath canvas) applies to both Admin and Player Planetary views. This is confirmed by the wiki's ESTABLISHED INTENT section.
- The game celestial body detail view (`game/celestial_body_detail.html.erb`) should follow the same pattern as Admin Planetary, even though it has a different aesthetic (green-on-black vs dark charcoal/cyan).
- The `#galaxy` navigation issue is separate from layout and does not block Planetary workspace alignment.

### Unknowns

- **Admin celestial body show page**: Is this intended to ever have a canvas? Currently it's data-only. If it will remain data-only, the two-pane pattern doesn't apply.
- **Game celestial body detail scope**: Is this view still actively used, or has it been superseded by the prototype's Player Planetary view? The green-on-black aesthetic suggests it may be legacy.
- **Prototype dashboard shell**: Should Admin views in the prototype eventually use a different layout shell than Player views? The wiki states "Player and Admin dashboards are different products for different audiences."
- **Feature labels implementation**: The Player Planetary view has placeholder geographic feature labels (`<span class="feature-label">`). These are marked as coming later but are already in the DOM. Should they be removed or kept as placeholders?
- **Right data panel content density**: The established pattern says the right pane is informational only. Admin views may need operational controls (export, generate terrain). Where do these go per the established intent?

### Open Design Questions

1. **Admin operational actions in Planetary view**: The wiki distinguishes Admin-only actions from Player controls. If Admin has operational buttons (e.g., "Generate Terrain"), should they appear in the right data pane (clearly labeled as Admin-only) or in a separate Admin bar?
2. **Canvas size constraints**: The prototype canvas is `800x400` with min-width/height on the container. Should the canvas be responsive to the left pane width, or maintain a fixed aspect ratio?
3. **Mobile/responsive behavior**: The prototype has `@media (max-width: 768px)` rules that stack the layout vertically. Should this behavior be documented as part of the established pattern?

---

## Appendix A: File Inventory

### Prototype (galaxy-game-ui) — Relevant Files

| File | Purpose | Status |
|------|---------|--------|
| `galaxy-game-ui/app/views/player/planetary.html.erb` | Player Planetary view | Needs toolbar relocation |
| `galaxy-game-ui/app/assets/stylesheets/pages/player_planetary.css` | Page styles | Needs CSS restructuring |
| `galaxy-game-ui/app/javascript/player/planetary.js` | Canvas renderer JS | No changes needed |
| `galaxy-game-ui/app/views/layouts/dashboard.html.erb` | Dashboard shell layout | No sidebar changes needed |
| `galaxy-game-ui/app/controllers/player_controller.rb` | Player controller (mock data) | No changes needed |
| `galaxy-game-ui/config/routes.rb` | Routes | No changes needed |

### Main App (galaxyGame) — Relevant Files

| File | Purpose | Status |
|------|---------|--------|
| `galaxy_game/app/views/celestial_bodies/show.html.erb` | Admin data display | No change (data-only) |
| `galaxy_game/app/views/celestial_bodies/map.html.erb` | Admin map viewer | Needs controls relocation |
| `galaxy_game/app/views/game/celestial_body_detail.html.erb` | Player celestial body detail | Needs full restructuring |
| `galaxy_game/app/views/layouts/application.html.erb` | Main app layout | No changes needed |
| `galaxy_game/config/routes.rb` | Routes | No changes needed |

---

**End of Plan**
