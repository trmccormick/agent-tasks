# Rails 8 Layout Issue - Diagnostic Report

## Problem Identified
Content in Rails 8 is shifted left and doesn't fill the full available width correctly.

## CSS Output Analysis

### Current (Broken) CSS at Desktop Breakpoint
```css
main .content-zone {
  width: 83.3333333333%;     /* 10/12 columns */
  float: left;
  padding-left: 15px;        /* From grid-column mixin */
  padding-right: 15px;       /* From grid-column mixin */
  margin-left: 8.3333333333%; /* 1/12 columns push */
}
```

**Problem**: 
- Width = 83.333% (10 columns out of 12)
- Left margin = 8.333% (1 column push)
- **Total = 91.666%** (leaving 8.333% unused on the right!)
- This leaves a gap on the right side AND shifts content left

### Why This is Wrong
The custom grid mixins are applying:
1. `@include grid-column(10)` → sets `width: 83.333%` + padding
2. `@include grid-push(1)` → sets `margin-left: 8.333%`

This creates asymmetrical spacing. In a 12-column layout:
- Using 10 columns (83.333%)
- Pushing by 1 column (8.333%)
- Leaves 1 column (8.333%) unused on the right

## Expected Behavior (from Rails 5)
The layout should use Bourbon/Neat's grid system which likely:
- Accounts for gutters (gutter width is typically 15px or 30px)
- Provides symmetric padding/margins on both sides
- Or uses a different calculation approach

## Solution Options

### Option 1: Use `grid-shift` Instead of `grid-push`
If Bourbon's `grid-shift` works differently than `grid-push`, we should use that for centering.

### Option 2: Use Flexbox Instead of Float
Since Bootstrap 5 is available, consider using flexbox-based grid:
```scss
.content-zone {
  display: flex;
  justify-content: center;
  max-width: 1140px;
  margin: 0 auto;
  
  @include breakpoint(desktop) {
    width: 90%;  /* 10 columns with gutters */
  }
}
```

### Option 3: Center with Margins
```scss
.content-zone {
  width: 83.3333%;
  margin-left: auto;
  margin-right: auto;
  margin-left: 8.333%; /* Only if asymmetric push is intentional */
}
```

## Next Steps
1. ✅ Understand what Bourbon/Neat actually produced (Qwen investigating)
2. ⏳ Compare with current output (this report)
3. ⏳ Implement correct fix
4. ⏳ Test overlay behavior once layout is fixed

---
**Analyzed**: 2026-12-09  
**Assigned for fix**: Pending Bourbon/Neat analysis
