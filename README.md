# Grocy Nord Theme

A beautiful dark theme for [Grocy](https://grocy.info/) using the [Nord color palette](https://www.nordtheme.com/). Transform your self-hosted household management app with a modern, eye-friendly dark interface.

## Features

- 🎨 **Nord Color Palette** — Consistent, carefully chosen colors from the popular Nord theme
- 🌙 **Dark Mode** — Easy on the eyes with nord0-3 backgrounds
- ✨ **Complete Coverage** — All UI elements themed: tables, forms, modals, buttons, alerts, and more
- 🎯 **Semantic Colors** — Success (green), danger (red), warning (yellow), info (blue) properly mapped
- 📱 **Responsive** — Works beautifully on desktop and mobile
- 🔧 **Zero Modifications** — Pure CSS overlay, no Grocy core changes required
- 🚀 **Instant Apply** — No server restart needed

## Preview

<!-- Screenshots will go here -->
_Screenshots coming soon! See [preview/screenshot-instructions.md](preview/screenshot-instructions.md) for how to capture them._

## Installation

### Quick Install (Recommended)

Use the provided installation script:

```bash
# Clone this repository
git clone https://github.com/yourusername/grocy-nord-theme.git
cd grocy-nord-theme

# Run the installer
./install.sh /path/to/grocy/data
```

The script will copy `custom_css.html` to your Grocy data directory.

### Docker Installation

If you're running Grocy in Docker:

**Option 1: Copy to mounted volume**

```bash
# Find your data volume mount point
docker inspect grocy | grep data

# Copy the theme file
cp custom_css.html /path/to/your/grocy/data/
```

**Option 2: Copy into running container**

```bash
# Copy directly into container
docker cp custom_css.html grocy:/var/www/html/data/

# No restart needed!
```

**Option 3: Add to docker-compose.yml**

```yaml
services:
  grocy:
    image: grocy/grocy
    volumes:
      - ./data:/var/www/html/data
      - ./custom_css.html:/var/www/html/data/custom_css.html:ro
```

### Manual Installation

Simply copy `custom_css.html` to your Grocy `data/` directory:

```bash
cp custom_css.html /var/www/grocy/data/
```

### Verification

1. Hard refresh your browser (Ctrl+Shift+R on Windows/Linux, Cmd+Shift+R on Mac)
2. The interface should immediately change to the dark Nord theme
3. No server restart required

## Nord Color Palette

The theme uses the following Nord colors:

### Polar Night (Backgrounds)
- **nord0** `#2E3440` — Base background
- **nord1** `#3B4252` — Elevated background (cards, panels)
- **nord2** `#434C5E` — Header backgrounds
- **nord3** `#4C566A` — Borders and subtle elements

### Snow Storm (Text)
- **nord4** `#D8DEE9` — Primary text
- **nord5** `#E5E9F0` — Emphasized text
- **nord6** `#ECEFF4` — Headings and important text

### Frost (Accents)
- **nord7** `#8FBCBB` — Teal (hover states)
- **nord8** `#88C0D0` — Light blue (primary buttons, links)
- **nord9** `#81A1C1` — Blue (info)
- **nord10** `#5E81AC` — Darker blue

### Aurora (Status)
- **nord11** `#BF616A` — Red (danger, errors)
- **nord12** `#D08770` — Orange (accents)
- **nord13** `#EBCB8B` — Yellow (warnings)
- **nord14** `#A3BE8C` — Green (success)
- **nord15** `#B48EAD` — Purple (special)

## Customization

Want to tweak the theme? Edit `custom_css.html` and modify the CSS custom properties in the `:root` selector:

```css
:root {
  /* Change primary accent color */
  --bs-primary: var(--nord9);  /* Use darker blue instead */

  /* Adjust background darkness */
  --bs-body-bg: var(--nord1);  /* Lighter background */
}
```

After editing, just refresh your browser — changes apply immediately.

## Uninstalling

To revert to the default Grocy theme:

```bash
# Remove the custom CSS file
rm /path/to/grocy/data/custom_css.html

# Hard refresh browser
```

Or simply rename it:

```bash
mv custom_css.html custom_css.html.backup
```

## Compatibility

- **Grocy Version**: 4.0.0+ (tested on latest)
- **Bootstrap**: 5.x (Grocy's UI framework)
- **Browsers**: All modern browsers (Chrome, Firefox, Safari, Edge)

## Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

Found a bug or have a feature request? [Open an issue](https://github.com/yourusername/grocy-nord-theme/issues).

## Credits

- **Nord Palette**: Created by [Arctic Ice Studio](https://www.nordtheme.com/)
- **Grocy**: Self-hosted groceries & household management by [Bernd Bestel](https://grocy.info/)
- **Theme Author**: Aaron Sachs

## License

MIT License — see [LICENSE](LICENSE) for details.

The Nord color palette is created by Arctic Ice Studio and is licensed under MIT.

## Support

If you find this theme useful, consider:

- ⭐ Starring this repository
- 🐛 Reporting bugs or suggesting improvements
- 📸 Sharing screenshots of your themed Grocy instance
- ☕ Supporting the original [Grocy project](https://grocy.info/)

---

**Made with ❄️ using the Nord color palette**
