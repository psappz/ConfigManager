#!/bin/sh
# The WoW Forever client of some players only lists addons with a ConfigManager_Camelot.toc.
# Keep it identical to ConfigManager.toc (run before every release).
cd "$(dirname "$0")/.." && cp ConfigManager.toc ConfigManager_Camelot.toc && echo "ConfigManager_Camelot.toc synced"
