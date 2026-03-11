# Screenshot Instructions

This guide explains how to apply the Nord theme and capture screenshots for documentation.

## Prerequisites

- A running Grocy instance (Docker or standalone)
- Access to the Grocy `data/` directory

## Installation

### Method 1: Docker Volume Mount

If you're running Grocy in Docker, copy the theme file to your mounted data volume:

```bash
# Copy to your Grocy data directory
cp custom_css.html /path/to/grocy/data/

# Or use the install script
./install.sh /path/to/grocy/data
```

### Method 2: Docker Exec (if data volume isn't easily accessible)

```bash
# Copy into running container
docker cp custom_css.html grocy:/var/www/html/data/

# Restart container to apply (if needed)
docker restart grocy
```

### Method 3: Standalone Grocy

```bash
# Copy to Grocy data directory
cp custom_css.html /var/www/grocy/data/
```

## Applying the Theme

1. **Copy the file**: Place `custom_css.html` in your Grocy `data/` directory
2. **Refresh**: Hard refresh your browser (Ctrl+Shift+R / Cmd+Shift+R)
3. **Verify**: The UI should immediately change to the dark Nord theme

> **Note**: No container restart is required. Grocy loads `custom_css.html` on every page load.

## Capturing Screenshots

Take screenshots of the following pages to showcase the theme:

### Essential Screenshots

1. **Dashboard** (`/`)
   - Shows stock overview, calendar, tasks
   - Best view of cards, badges, status indicators
   - Filename: `screenshot-dashboard.png`

2. **Stock Overview** (`/stockoverview`)
   - Table with alternating rows
   - Product cards and filtering controls
   - Filename: `screenshot-stock-overview.png`

3. **Shopping List** (`/shoppinglist`)
   - List items, checkboxes
   - Primary action buttons
   - Filename: `screenshot-shopping-list.png`

4. **Product Entry Form** (`/product/new`)
   - Form inputs, selects, dropdowns
   - Button varieties (primary, secondary, success)
   - Filename: `screenshot-product-form.png`

5. **Recipes** (`/recipes`)
   - Recipe cards layout
   - Image thumbnails with Nord background
   - Filename: `screenshot-recipes.png`

6. **Chores** (`/chores`)
   - Calendar view if available
   - Status badges (due soon, overdue, completed)
   - Filename: `screenshot-chores.png`

### Optional Screenshots

7. **Modal Dialog**
   - Open any edit/delete confirmation dialog
   - Shows modal styling, backdrop, buttons
   - Filename: `screenshot-modal.png`

8. **Mobile View**
   - Resize browser to ~375px width
   - Shows navigation, responsive cards
   - Filename: `screenshot-mobile.png`

## Screenshot Settings

For consistent, high-quality screenshots:

- **Browser**: Use Chrome/Firefox with dev tools
- **Viewport**: 1920x1080 for desktop, 375x812 for mobile
- **Zoom**: 100% (no browser zoom)
- **Format**: PNG
- **Dark Mode**: Ensure browser dark mode is OFF (theme provides its own)
- **Hide Personal Data**: Clear sample data or use dummy products

## Browser Dev Tools Settings

Before capturing, ensure browser chrome is hidden:

```javascript
// Chrome DevTools Console - Hide scrollbars for clean screenshot
document.body.style.overflow = 'hidden';

// Restore after screenshot
document.body.style.overflow = 'auto';
```

## Post-Processing (Optional)

- Crop to remove browser UI
- Resize to 1280px width for README
- Optimize with `pngquant` or similar

## Verification Checklist

Before submitting screenshots, verify the theme shows:

- ✅ Dark background (nord0: #2E3440)
- ✅ Light text on dark (nord4: #D8DEE9)
- ✅ Primary buttons use teal/blue (nord8: #88C0D0)
- ✅ Success elements are green (nord14: #A3BE8C)
- ✅ Danger/error elements are red (nord11: #BF616A)
- ✅ Warning elements are yellow (nord13: #EBCB8B)
- ✅ Tables have alternating row colors
- ✅ Cards and panels use nord1 background
- ✅ Borders are visible but subtle (nord3: #4C566A)

## Removing the Theme

To revert to default Grocy theme:

```bash
# Remove or rename the custom CSS file
rm /path/to/grocy/data/custom_css.html

# Or rename it
mv /path/to/grocy/data/custom_css.html /path/to/grocy/data/custom_css.html.backup
```

Hard refresh your browser to see the default theme return.
