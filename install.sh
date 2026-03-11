#!/usr/bin/env bash

#
# Grocy Nord Theme Installer
# Copies custom_css.html to your Grocy data directory
#

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_FILE="$SCRIPT_DIR/custom_css.html"

# Display usage
usage() {
    echo -e "${BLUE}Grocy Nord Theme Installer${NC}"
    echo ""
    echo "Usage: $0 <grocy-data-directory>"
    echo ""
    echo "Examples:"
    echo "  $0 /var/www/grocy/data"
    echo "  $0 /opt/grocy/data"
    echo "  $0 ~/grocy/data"
    echo ""
    echo "Docker examples:"
    echo "  # If using mounted volume"
    echo "  $0 /path/to/docker/volumes/grocy/data"
    echo ""
    echo "  # To copy into running container, use:"
    echo "  docker cp custom_css.html grocy:/var/www/html/data/"
    echo ""
}

# Check if theme file exists
if [[ ! -f "$THEME_FILE" ]]; then
    echo -e "${RED}Error: custom_css.html not found in $SCRIPT_DIR${NC}"
    echo "Please run this script from the grocy-nord-theme directory."
    exit 1
fi

# Check arguments
if [[ $# -ne 1 ]]; then
    usage
    exit 1
fi

GROCY_DATA_DIR="$1"

# Validate data directory exists
if [[ ! -d "$GROCY_DATA_DIR" ]]; then
    echo -e "${RED}Error: Directory not found: $GROCY_DATA_DIR${NC}"
    echo ""
    echo "Please provide a valid Grocy data directory."
    echo "Run '$0' without arguments for usage examples."
    exit 1
fi

# Check if directory is writable
if [[ ! -w "$GROCY_DATA_DIR" ]]; then
    echo -e "${YELLOW}Warning: Directory is not writable: $GROCY_DATA_DIR${NC}"
    echo "You may need to run this script with sudo:"
    echo "  sudo $0 $GROCY_DATA_DIR"
    exit 1
fi

DEST_FILE="$GROCY_DATA_DIR/custom_css.html"

# Check if file already exists
if [[ -f "$DEST_FILE" ]]; then
    echo -e "${YELLOW}Warning: custom_css.html already exists in $GROCY_DATA_DIR${NC}"
    echo ""
    read -p "Do you want to overwrite it? (y/N) " -n 1 -r
    echo ""

    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${BLUE}Installation cancelled.${NC}"
        echo ""
        echo "To backup the existing file:"
        echo "  cp $DEST_FILE ${DEST_FILE}.backup"
        exit 0
    fi

    # Backup existing file
    echo -e "${BLUE}Creating backup: ${DEST_FILE}.backup${NC}"
    cp "$DEST_FILE" "${DEST_FILE}.backup"
fi

# Copy the theme file
echo -e "${BLUE}Installing Nord theme...${NC}"
cp "$THEME_FILE" "$DEST_FILE"

# Verify installation
if [[ -f "$DEST_FILE" ]]; then
    echo -e "${GREEN}✓ Theme installed successfully!${NC}"
    echo ""
    echo "Location: $DEST_FILE"
    echo ""
    echo -e "${BLUE}Next steps:${NC}"
    echo "1. Open your Grocy instance in a web browser"
    echo "2. Hard refresh the page (Ctrl+Shift+R or Cmd+Shift+R)"
    echo "3. Enjoy your new Nord-themed Grocy! ❄️"
    echo ""
    echo -e "${BLUE}To uninstall:${NC}"
    echo "  rm $DEST_FILE"

    if [[ -f "${DEST_FILE}.backup" ]]; then
        echo ""
        echo -e "${BLUE}To restore previous theme:${NC}"
        echo "  mv ${DEST_FILE}.backup $DEST_FILE"
    fi
else
    echo -e "${RED}✗ Installation failed${NC}"
    echo "Could not copy file to $DEST_FILE"
    exit 1
fi
