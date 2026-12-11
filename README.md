# :house: My Omarchy Dotfiles

My Personal dotfiles and configuration scripts based on [Catppuccin Mocha](https://github.com/sanidhyy/omarchy-catppuccin-mocha-theme "😺 Catppuccin Mocha Theme for Omarchy") for [Omarchy Quattro](https://omarchy.org "Omarchy by DHH")

![Desktop Preview](/.github/images/desktop.png "Desktop Preview")

## :sparkles: Tweaks

- :zap: Based on [Catppuccin Mocha](https://github.com/sanidhyy/omarchy-catppuccin-mocha-theme "😺 Catppuccin Mocha Theme for Omarchy").
- :desktop_computer: **Hyprland** dual-monitor layout, custom binds, night light, and look-and-feel overrides.
- :lollipop: Omarchy **shell** bar with custom workspace, audio, and lock plugins.
- :computer: **Foot** terminal cursor and keybinding tweaks.
- :ledger: **Neovim** neo-tree shows hidden and gitignored files.
- :rocket: Catppuccin-styled **Starship** prompt and **Bash** aliases.
- :stopwatch: **Systemd** user service for automatically setting random **wallpaper**.
- :art: **GTK** 3.0 and 4.0 styles for Catppuccin Mocha.
- :lock: **Limine** boot and **Splash** screen style configurations.
- :globe_with_meridians: **Brave Origin** flags plus **Lazygit** configs.
- :joystick: **Gamemode** and Steam Big Picture helpers, plus **WirePlumber** device rules.
- :wrench: **Fastfetch**, **mise**, and NVIDIA shader-cache environment settings.

## :camera_flash: Preview

![Quickshell · VSCode · Foot · Brave](/.github/images/desktop.png "Quickshell · VSCode · Foot · Brave")

![Fastfetch · Cliamp · Lazyvim · Cava](/.github/images/desktop-2.png "Fastfetch · Cliamp · Lazyvim · Cava")

![Lazyvim · Foot · Btop · Nautilus](/.github/images/desktop-3.png "Lazyvim · Foot · Btop · Nautilus")

![Lock Screen Preview](/.github/images/lock-screen.png "Lock Screen Preview")

## :package: Using Stow

You can use [GNU Stow](https://www.gnu.org/software/stow "GNU Stow Symlink Manager") to easily manage your dotfiles.

```bash
omarchy pkg add stow
git clone https://github.com/sanidhyy/dotfiles.git
cd dotfiles
```

**One or more files**

```bash
stow hypr
stow hypr starship foot
```

**All dotfiles**

```bash
./stow.sh
```

> [!Warning]
> Do not run `stow *` — that would also pick up `.github/`, `.gitignore`, `README.md` and other unwanted files.

After updating the dotfiles, **reload the systemd user manager** and enable the service:

```bash
systemctl --user daemon-reload
systemctl --user enable --now omarchy-theme-bg-random.service
```

Install the **Hardware Monitor plugin**:

```bash
# add plugin
omarchy plugin add https://github.com/meviusisback/omarchy-hw-monitor.git --enable
# place plugin beside the clock, keeping the clock centered
omarchy bar move meviusisback.hw-monitor --section centerBegin
```

**Manually copy System files**

```bash
# backup old files
sudo cp /boot/limine.conf /boot/limine.conf.bak
sudo cp /usr/share/omarchy/default/splash/ui/Splash.qml /usr/share/omarchy/default/splash/ui/Splash.qml.bak

# copy new files
sudo cp system/boot/limine.conf /boot/limine.conf
sudo cp system/usr/share/omarchy/default/splash/ui/Splash.qml /usr/share/omarchy/default/splash/ui/Splash.qml

# regenerate luks screen and limine entries
sudo omarchy boot rebuild
sudo limine-snapper-sync
```

**Update or remove**

```bash
stow -R hypr          # restow one package after a pull
stow -D hypr          # unstow one package
stow -n hypr          # dry-run (no links created)
```

**Update or remove plugin**

```bash
omarchy plugin update meviusisback.hw-monitor --yes       # update hw monitor plugin
omarchy plugin remove meviusisback.hw-monitor --yes       # remove hw monitor plugin
```

**To remove random wallpaper service**

```bash
systemctl --user disable --now omarchy-theme-bg-random.service
stow -D systemd
```

**Restore System files**

```bash
# restore limine config
omarchy refresh limine

# restore splash config
sudo cp /usr/share/omarchy/default/splash/ui/Splash.qml.bak /usr/share/omarchy/default/splash/ui/Splash.qml
sudo omarchy update boot splash
```

## :file_folder: Layout

| Path            | Destination                                   |
| --------------- | --------------------------------------------- |
| `bash/`         | `~/.bashrc`                                   |
| `brave-origin/` | `~/.config/brave-origin-flags.conf`           |
| `environment/`  | `~/.config/environment.d/`                    |
| `fastfetch/`    | `~/.config/fastfetch/`                        |
| `foot/`         | `~/.config/foot/`                             |
| `gamemode/`     | `~/.config/gamemode.ini`                      |
| `gtk/`          | `~/.config/gtk-3.0/` and `~/.config/gtk-4.0/` |
| `hypr/`         | `~/.config/hypr/`                             |
| `lazygit/`      | `~/.config/lazygit/`                          |
| `local/`        | `~/.local/`                                   |
| `mise/`         | `~/.config/mise/`                             |
| `nvim/`         | `~/.config/nvim/`                             |
| `omarchy/`      | `~/.config/omarchy/`                          |
| `starship/`     | `~/.config/starship.toml`                     |
| `systemd/`      | `~/.config/systemd/user/`                     |
| `wireplumber/`  | `~/.config/wireplumber/`                      |
| `system/`       | `/boot/`, `/usr/` (copy, not Stow)            |

## :framed_picture: Wallpapers

You can find Catppuccin Mocha wallpapers here: [walls-catppuccin-mocha](https://github.com/orangci/walls-catppuccin-mocha "orangc's Catppuccin wallpaper repository").

## :pray: Credits

- [DHH](https://x.com/dhh "David Heinemeier Hansson") & [Omarchy Team](https://omarchy.org/teams "Omarchy Teams") for the excellent project.
- [Catppuccin](https://github.com/catppuccin "Catppuccin Mocha") community for the beautiful palette and ecosystem.

## :page_facing_up: License and Third-Party Notes

- All third-party assets (palettes, tools, wallpapers) retain their original licenses and copyrights.

## :warning: Disclaimer

These are my personal configs and might not work as expected on your machine. Feel free to contribute or open an issue if something seems wrong.
