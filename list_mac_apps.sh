#!/bin/bash

# Skrypt do listowania wszystkich zainstalowanych aplikacji na macOS
# Data: $(date +%Y-%m-%d)

OUTPUT_FILE="installed_apps_$(date +%Y%m%d_%H%M%S).txt"

echo "==================================================" > "$OUTPUT_FILE"
echo "Lista zainstalowanych aplikacji na macOS" >> "$OUTPUT_FILE"
echo "Data: $(date)" >> "$OUTPUT_FILE"
echo "==================================================" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Aplikacje w /Applications
echo "### APLIKACJE W /Applications ###" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
if [ -d "/Applications" ]; then
    find /Applications -maxdepth 3 -name "*.app" -type d 2>/dev/null | sort | while read app; do
        echo "$(basename "$app" .app) - $app" >> "$OUTPUT_FILE"
    done
fi
echo "" >> "$OUTPUT_FILE"

# Aplikacje w ~/Applications (jeśli istnieje)
echo "### APLIKACJE W ~/Applications (użytkownika) ###" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
if [ -d "$HOME/Applications" ]; then
    find "$HOME/Applications" -maxdepth 3 -name "*.app" -type d 2>/dev/null | sort | while read app; do
        echo "$(basename "$app" .app) - $app" >> "$OUTPUT_FILE"
    done
else
    echo "(Katalog nie istnieje lub jest pusty)" >> "$OUTPUT_FILE"
fi
echo "" >> "$OUTPUT_FILE"

# Homebrew packages (jeśli zainstalowane)
echo "### PAKIETY HOMEBREW ###" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
if command -v brew &> /dev/null; then
    brew list --formula >> "$OUTPUT_FILE" 2>/dev/null
    echo "" >> "$OUTPUT_FILE"
    echo "### APLIKACJE HOMEBREW CASK ###" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    brew list --cask >> "$OUTPUT_FILE" 2>/dev/null
else
    echo "(Homebrew nie jest zainstalowany)" >> "$OUTPUT_FILE"
fi
echo "" >> "$OUTPUT_FILE"

# Mac App Store apps (jeśli mas jest zainstalowane)
echo "### APLIKACJE Z MAC APP STORE ###" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
if command -v mas &> /dev/null; then
    mas list >> "$OUTPUT_FILE" 2>/dev/null
else
    echo "(Narzędzie 'mas' nie jest zainstalowane - nie można wylistować aplikacji z App Store)" >> "$OUTPUT_FILE"
fi
echo "" >> "$OUTPUT_FILE"

# System Preferences panes
echo "### PANELE PREFERENCJI SYSTEMOWYCH ###" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
if [ -d "/Library/PreferencePanes" ]; then
    find /Library/PreferencePanes -name "*.prefPane" 2>/dev/null | sort >> "$OUTPUT_FILE"
fi
if [ -d "$HOME/Library/PreferencePanes" ]; then
    find "$HOME/Library/PreferencePanes" -name "*.prefPane" 2>/dev/null | sort >> "$OUTPUT_FILE"
fi
echo "" >> "$OUTPUT_FILE"

echo "==================================================" >> "$OUTPUT_FILE"
echo "Koniec listy" >> "$OUTPUT_FILE"
echo "==================================================" >> "$OUTPUT_FILE"

echo "Lista została zapisana do pliku: $OUTPUT_FILE"
