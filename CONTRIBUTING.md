# Contributing to Grocy Nord Theme

Thank you for your interest in contributing! This document provides guidelines for contributing to the Grocy Nord Theme project.

## How to Contribute

### Reporting Bugs

If you find a bug, please open an issue with:

1. **Clear title** — Describe the issue concisely
2. **Description** — What happened vs. what you expected
3. **Steps to reproduce** — How to trigger the bug
4. **Screenshots** — Visual evidence of the issue (if applicable)
5. **Environment**:
   - Grocy version
   - Browser (Chrome, Firefox, Safari, etc.)
   - Operating system
   - Docker or standalone installation

### Suggesting Enhancements

Feature requests and improvements are welcome! Please:

1. Check existing issues to avoid duplicates
2. Describe the enhancement clearly
3. Explain why it would be useful
4. Include mockups or examples if possible

### Pull Requests

We love pull requests! Here's how to submit one:

#### 1. Fork and Clone

```bash
# Fork the repository on GitHub, then:
git clone https://github.com/yourusername/grocy-nord-theme.git
cd grocy-nord-theme
```

#### 2. Create a Branch

```bash
# Use a descriptive branch name
git checkout -b fix/button-hover-color
# or
git checkout -b feature/add-dark-scrollbar
```

#### 3. Make Your Changes

- **Test thoroughly** — Verify changes in a live Grocy instance
- **Follow Nord palette** — Use only Nord colors (nord0-nord15)
- **Maintain consistency** — Match existing code style
- **Comment complex CSS** — Explain non-obvious styling decisions

#### 4. Test Your Changes

```bash
# Copy to your Grocy test instance
cp custom_css.html /path/to/grocy/data/

# Test in multiple browsers
# - Chrome/Edge
# - Firefox
# - Safari (if available)

# Test responsive design
# - Desktop (1920x1080)
# - Tablet (768px)
# - Mobile (375px)
```

#### 5. Commit Your Changes

Use clear, descriptive commit messages:

```bash
# Good commit messages
git commit -m "fix: improve contrast on table headers"
git commit -m "feat: add styling for calendar widget"
git commit -m "docs: update installation instructions for Kubernetes"

# Follow conventional commits format
# - fix: Bug fixes
# - feat: New features
# - docs: Documentation changes
# - style: CSS/formatting changes
# - refactor: Code restructuring
# - test: Adding tests
```

#### 6. Push and Open PR

```bash
git push origin your-branch-name
```

Then open a pull request on GitHub with:

- **Clear title** — Describe what the PR does
- **Description** — Explain the changes and why they're needed
- **Screenshots** — Before/after comparisons (if visual changes)
- **Testing notes** — What you tested and how

## Style Guide

### CSS Guidelines

1. **Use CSS Custom Properties** — Define colors in `:root`, reference with `var(--nord8)`
2. **Organize by Component** — Group related selectors together
3. **Comment Sections** — Use clear section headers
4. **Maintain Specificity** — Use `!important` sparingly, only when overriding Bootstrap
5. **Mobile-First** — Default styles for mobile, media queries for desktop (if needed)

### Nord Color Usage

Follow these semantic mappings:

- **Backgrounds**: nord0-3 (darkest to lightest)
- **Text**: nord4-6 (normal to emphasized)
- **Primary/Links**: nord8 (light blue)
- **Success**: nord14 (green)
- **Danger/Error**: nord11 (red)
- **Warning**: nord13 (yellow)
- **Info**: nord9 (blue)

**Don't**:
- Mix colors arbitrarily
- Use hard-coded hex values (use CSS variables)
- Add colors outside the Nord palette

### Code Example

```css
/* Good */
.custom-button {
  background-color: var(--nord8) !important;
  color: var(--nord0) !important;
  border-color: var(--nord8) !important;
}

.custom-button:hover {
  background-color: var(--nord7) !important;
  border-color: var(--nord7) !important;
}

/* Bad */
.custom-button {
  background: #00ffff;  /* Not a Nord color */
  color: rgb(255, 255, 255);  /* Use var(--nord6) instead */
}
```

## Testing Checklist

Before submitting a PR, ensure:

- [ ] Theme applies correctly in Grocy (copy to data/ directory)
- [ ] All UI elements are visible and readable
- [ ] No broken layouts or overlapping elements
- [ ] Colors match Nord palette
- [ ] Tested in Chrome/Firefox (minimum)
- [ ] Tested on desktop and mobile viewports
- [ ] Forms, buttons, modals all work correctly
- [ ] No console errors in browser dev tools

## Documentation

If your changes affect:

- **Installation** — Update README.md installation section
- **Features** — Add to features list in README.md
- **Screenshots** — Update preview/screenshot-instructions.md if needed

## Code of Conduct

- Be respectful and constructive
- Focus on the issue, not the person
- Accept feedback gracefully
- Help others learn and improve

## Questions?

Not sure about something? Feel free to:

- Open an issue asking for clarification
- Reach out in your PR with questions
- Check existing issues and PRs for examples

## License

By contributing, you agree that your contributions will be licensed under the same MIT License that covers the project.

---

Thank you for helping make Grocy Nord Theme better! ❄️
