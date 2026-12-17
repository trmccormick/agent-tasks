# Task: Diagnose Bourbon/Neat Grid Setup in Rails 5

## Objective
Extract and document the original Bourbon/Neat grid configuration from the Rails 5 codebase to understand what CSS output we need to replicate with our custom grid mixins in Rails 8.

## Context
- The Databases app was originally built with Rails 5 using Bourbon and Neat CSS frameworks
- During Rails 8 migration, Bourbon/Neat were removed but SCSS still tries to use their mixins
- A custom `_grid.scss` was created with replacement mixins, but layout is broken in Rails 8
- Content appears shifted left in Rails 8 compared to Rails 5
- **The UI layout must match the Rails 5 version exactly**

## Scope: What to Investigate

### 1. Find Original Bourbon/Neat Configuration
- Locate the Rails 5 codebase (likely on `develop`, `main`, or `rails7-upgrade` branch)
- Find the original `_layout.scss` file with Bourbon/Neat mixins
- Document what Bourbon and Neat versions were used (check Gemfile)
- Look for any grid configuration files or settings (e.g., `$column-count`, `$grid-gutter` variables)

### 2. Document Grid Mixin Behavior
- Extract or screenshot the original mixins from Bourbon/Neat libraries
- Note how `@include grid-column()`, `@include grid-push()`, and `@include grid-container()` work
- Document what CSS properties they set (width, margin, padding, float, etc.)
- Identify any special handling for responsive breakpoints

### 3. Analyze Current `.content-zone` Usage
In the current codebase, `.content-zone` has these rules:
```scss
@include grid-column(12);    // Mobile: full width
max-width: 1140px;
margin: 0 auto;
padding-left: 30px;
padding-right: 30px;

@include breakpoint(desktop){ 
  @include grid-column(10);  // Desktop: 83.333% width
  @include grid-push(1);     // Desktop: 8.333% left margin
}
```

Document what the original Bourbon/Neat output was for these exact mixin calls.

### 4. Identify the Problem
- Compare the current custom mixin output with what Bourbon/Neat produced
- Specifically identify which property (width, margin, padding, or float) is different
- Document why the content appears shifted left in Rails 8

## Deliverables

Create a markdown file at `/Users/tam0013/Documents/git/agent-tasks/projects/databases/tasks/completed/bourbon-neat-analysis.md` with:

1. **Bourbon/Neat Versions Used** - What versions were in Gemfile
2. **Grid Configuration** - Any variables that control grid behavior
3. **Mixin Definitions** - Code or descriptions of:
   - `@include grid-container()`
   - `@include grid-column($size, $columns)`
   - `@include grid-push($size, $columns)`
4. **CSS Output Example** - What CSS these mixins produce for the `.content-zone` case
5. **Analysis** - Why the current custom mixins produce different output

## Constraints
- Do not modify any code
- Do not make commits
- Investigation only - focus on understanding, not fixing

## Repository Location
- Repo: `/Users/tam0013/Documents/git/databases`
- Current branch: `rails8-upgrade`
- Rails 5 version likely on: `develop`, `main`, or `rails7-upgrade` branch

## Estimated Tokens
~500 tokens (deep investigation of Bourbon/Neat documentation + codebase analysis)

---

**Status**: Pending  
**Assigned to**: Qwen  
**Created**: 2026-12-09
