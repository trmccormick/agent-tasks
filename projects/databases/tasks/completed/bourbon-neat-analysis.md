# Bourbon/Neat Grid Analysis

## Overview

This document analyzes the original Bourbon/Neat grid system used in the Rails 5 codebase before it was removed during the Rails 7 upgrade (commit `4827da5` - "current updates - upgrade to rails 7 removal of burbon neat added bootstrap").

## Bourbon/Neat Versions Used

| Gem | Version | Notes |
|-----|---------|-------|
| `bourbon` | **7.3.0** | Sass mixin library (dependency of Neat) |
| `neat` | **1.7.4** | Grid system built on Bourbon |
| `sass` | 3.7.4 | Sass compiler |
| `sassc` | 2.4.0 | Fast Sass compiler |
| `sassc-rails` | 2.1.2 | Rails integration |
| `normalize-scss` | 7.0.1 | CSS normalization |

**Dependency chain**: `neat 1.7.4` → requires `bourbon (>= 4.0)` + `sass (>= 3.3)`

## Original Import Chain

```scss
// databases/app/assets/stylesheets/interface/main.scss
@import "normalize/normalize";
@import "bourbon";
@import "neat";
@import "functions/*";
@import "core/variables";
@import "mixins/*";
@import "hiraku/css/hiraku";
@import "core/default";
@import "core/grid";
@import "core/font";
@import "layout/layout";
@import "elements/*";
@import "databases/*";
```

The original codebase used **no custom grid mixin file**. All grid functionality came from the `neat` gem directly. The `_grid.scss` file in `interface/core/` was minimal — it only imported Neat's mixins and defined a `$neat-grid` configuration map.

## Original Grid Configuration

```scss
// databases/app/assets/stylesheets/interface/core/_grid.scss (original)
$neat-grid: (
  columns: 12,
  gutter: 1em 
);
```

This configured Neat's internal grid to use **12 columns** with a **1em gutter** (spacing between columns). The `1em` gutter is critical — it means the gutter width equals the current font size at each breakpoint.

## Original Layout SCSS

```scss
// databases/app/assets/stylesheets/interface/layout/_layout.scss (original)
main { 
  @include grid-column(12);
  margin-bottom:1em; 

  .content-zone { 
    @include grid-column(12); 

    @include breakpoint(desktop){ 
      @include grid-column(10); 
      @include grid-push(1);
    }

    @include breakpoint(1800px){ 
      @include grid-column(9); 
      @include grid-push(1.5);
    }

    @include breakpoint(2000px){ 
      @include grid-column(8); 
      @include grid-push(2);
    }
  }
}
```

## Bourbon/Neat Mixin Behavior

### `@include grid-column($size, $columns)` (Neat's `@include span-columns`)

In Neat 1.7.4, `span-columns` (exposed as `grid-column` in this project) produces:

```scss
width: percentage($size / $columns);
float: left;
padding-left: gutter-width();   // = $neat-grid['gutter'] = 1em at current font-size
padding-right: gutter-width();  // = 1em
```

**Key insight**: Neat uses **padding for gutters**, not margins. The column width is calculated as a percentage of the total grid, and padding provides the spacing between columns. This means the column's content area plus its left/right padding fills exactly `$size / $columns` of the parent container.

With `box-sizing: border-box` (which was set globally in `_default.scss`), the `width` property includes the padding. So:
- `width: 83.33%` means the **total** element width (content + padding) is 83.33% of the parent
- The content area inside is `83.33% - 1em - 1em` (minus left and right gutters)

### `@include grid-push($size, $columns)` (Neat's `@include shift`)

In Neat 1.7.4, `shift` (exposed as `grid-push`) produces:

```scss
margin-left: percentage($size / $columns);
```

**Key insight**: The push value is calculated using the **same formula as the column width**, but it represents a **margin offset**, not padding. When you push by 1 column, you're moving the element right by `1/12 = 8.33%` of the parent container's width.

### `@include breakpoint(desktop)` (Custom mixin)

From `databases/app/assets/stylesheets/interface/mixins/_utility.scss`:

```scss
@mixin breakpoint($break) {
  @if $break == phone { 
    @media (min-width: 30em) { @content; }
  } @else if $break == tablet {
    @media (min-width: 48em) { @content; }
  } @else if $break == laptop {
    @media (min-width: 60em) { @content; }
  } @else if $break == desktop {
    @media (min-width: 80em) { @content; }
  } @else { 
    @media (min-width: $break) { @content; }
  }
}
```

`desktop` = **`min-width: 80em`** (which is 1280px at default 16px font size).

## Exact CSS Output for `.content-zone`

### Mobile (default, no media query)

```scss
.content-zone { 
  @include grid-column(12); 
}
```

Produces:
```css
.content-zone {
  width: 100%;              /* 12/12 = 100% */
  float: left;
  padding-left: 1em;        /* gutter from $neat-grid */
  padding-right: 1em;       /* gutter from $neat-grid */
}
```

### Desktop (`min-width: 80em`)

```scss
.content-zone { 
  @include grid-column(10); 
  @include grid-push(1);
}
```

Produces:
```css
@media (min-width: 80em) {
  .content-zone {
    width: 83.3333%;        /* 10/12 = 83.33% */
    float: left;
    padding-left: 1em;      /* gutter from $neat-grid */
    padding-right: 1em;     /* gutter from $neat-grid */
    margin-left: 8.3333%;   /* 1/12 = 8.33% push */
  }
}
```

### Laptop (`min-width: 60em`)

```scss
.content-zone { 
  @include grid-column(9); 
  @include grid-push(1.5);
}
```

Produces:
```css
@media (min-width: 60em) {
  .content-zone {
    width: 75%;             /* 9/12 = 75% */
    float: left;
    padding-left: 1em;
    padding-right: 1em;
    margin-left: 12.5%;     /* 1.5/12 = 12.5% push */
  }
}
```

### Large (`min-width: 1800px`)

```scss
.content-zone { 
  @include grid-column(9); 
  @include grid-push(1.5);
}
```

Produces:
```css
@media (min-width: 1800px) {
  .content-zone {
    width: 75%;             /* 9/12 = 75% */
    float: left;
    padding-left: 1em;
    padding-right: 1em;
    margin-left: 12.5%;     /* 1.5/12 = 12.5% push */
  }
}
```

### XL (`min-width: 2000px`)

```scss
.content-zone { 
  @include grid-column(8); 
  @include grid-push(2);
}
```

Produces:
```css
@media (min-width: 2000px) {
  .content-zone {
    width: 66.6667%;        /* 8/12 = 66.67% */
    float: left;
    padding-left: 1em;
    padding-right: 1em;
    margin-left: 16.6667%;  /* 2/12 = 16.67% push */
  }
}
```

## Why the Current Implementation Differs

### The Core Problem: Padding vs. Margin Gutters

**Bourbon/Neat's approach**: Columns use **padding** for gutters (spacing between columns). With `box-sizing: border-box`, the `width` property includes padding. So a 10-column element with 1em gutters has:
- Total width = 83.33% of parent (including padding)
- Content area = 83.33% - 2em (left + right padding)
- The remaining space to the right edge = `100% - 83.33% = 16.67%`

This works because Neat's grid system is designed so that adjacent columns' widths sum to 100%, and gutters are internal (padding).

**Current Rails 8 approach**: The custom `grid-column` mixin uses **padding for gutters** too, but the custom `grid-push` uses **margin-left**. This creates a problem:

```css
/* Current Rails 8 output */
.content-zone {
  width: 83.33%;            /* includes padding (box-sizing: border-box) */
  margin-left: 8.33%;       /* pushes right by 8.33% of parent */
  float: left;
  padding-left: 15px;
  padding-right: 15px;
}
```

The visual layout is:
- Left edge to content start: `8.33%` (margin) + `15px` (padding)
- Content area width: `83.33% - 30px` (width minus padding)
- Right edge of element: `8.33% + 83.33% = 91.66%` of parent width

**The gap on the right**: `100% - 91.66% = 8.34%` of the parent container is empty space on the right side. This is because:
- The push (margin-left) and the column width are both percentages of the **parent**, but they don't account for each other's effect on available space.
- In Neat, `grid-push(1)` pushes by 1 gutter-width worth of space, which aligns with the grid structure where columns sit side-by-side.

### Additional Issues in Current Implementation

1. **`main` has both `@include grid-column(12)` AND `width: 100%`**: The `grid-column(12)` sets `width: 100%`, making the explicit `width: 100%` redundant but harmless. However, `main` also gets `padding-left: 15px; padding-right: 15px` from the mixin, which was later overridden with `padding: 0`.

2. **`.content-zone` has conflicting rules**: It sets `@include grid-column(12)` (which adds `float: left` and `padding: 15px`) AND `margin: 0 auto` (which conflicts with float). The `max-width: 1140px` is a Bootstrap-style constraint not present in the original Neat setup.

3. **Gutter mismatch**: Original used `1em` gutters (fluid, font-size dependent). Current uses fixed `15px` gutters. At different font sizes, this produces different visual spacing.

4. **No grid-row/row clearing**: Neat's `span-columns` automatically handled row clearing via the parent container's clearfix. The current implementation doesn't have equivalent row management for floated columns.

## Recommended Fix Approach

### Option A: Restore Neat-like Float-Based Grid (Closest to Original)

The custom mixins in `_grid.scss` are mostly correct, but need these adjustments:

1. **Remove `margin: 0 auto` from `.content-zone`** — it conflicts with `float: left`.
2. **Keep the float-based approach** since that's what Neat used. The current mixin definitions are actually correct for a Neat-style grid.
3. **The real issue is likely Bootstrap's CSS resetting floats** or conflicting with the layout. Check if Bootstrap's `.container` or `.row` classes are interfering with the floated columns.
4. **Ensure `box-sizing: border-box`** is set globally (it was in the original `_default.scss`).

### Option B: Switch to Bootstrap Flex Grid

Replace the float-based grid entirely with Bootstrap 5's flexbox grid:

```scss
.content-zone {
  @include breakpoint(desktop) {
    // Instead of grid-column/grid-push, use Bootstrap classes or equivalent:
    // flex-basis + margin-left for offset
    flex: 0 0 83.3333%;
    max-width: 83.3333%;
    margin-left: 8.3333%;
  }
}
```

This avoids the float/margin interaction problem entirely since Bootstrap uses flexbox, not floats.

### Option C: Fix the Float-Based Math

If keeping the float approach, the push value needs to account for the gutter padding:

```scss
@mixin grid-push($size, $columns: 12) {
  margin-left: calc(percentage($size / $columns) - 15px);
}
```

This subtracts one gutter-width from the push margin, which is what Neat does internally when columns share a row. The `1em` gutter in Neat was handled by its internal math; the current implementation doesn't account for this offset.

### Root Cause Summary

The layout shift occurs because:
1. **Float + margin-left interaction**: When you float an element and push it with `margin-left`, the percentages are calculated independently against the parent, not relative to each other. Neat handled this by using gutter-width (padding) consistently.
2. **Bootstrap interference**: Bootstrap 5's CSS likely resets or overrides floats, margins, or widths on descendant elements.
3. **Missing row context**: Neat columns were designed to sit inside a `row` element that provided negative margins to counteract column padding. Without this, the layout doesn't align properly.
