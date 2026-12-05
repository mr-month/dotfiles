#!/usr/bin/env bash

# on Windows create a shortcut (.lnk) and set the following as target (check paths and Windows Terminal availability):
#
#     %LOCALAPPDATA%\Microsoft\WindowsApps\wt.exe -w new wsl.exe -d <distro> -- bash -lc "/home/<user>/launcher.sh"
#
# also add icon dotfiles/icons/sloth-chevron-icon-1024.ico

clear

echo -e "Launcher> Hello, World"
read -sr -n 1 -p "Press any key..."
echo
