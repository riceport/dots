<p align="center">
  <img src="https://raw.githubusercontent.com/riceport/riceport/main/assets/riceport-tile-black.svg" alt="Riceport" width="110">
</p>

# Riceport dots

The shell of [Riceport](https://github.com/riceport/riceport): end-4's [illogical-impulse](https://github.com/end-4/dots-hyprland) (ii) and pctrade's [end4-pC](https://github.com/pctrade/end4-pC), ported to Windows 10 and 11 on [Riceport's Quickshell](https://github.com/riceport/quickshell).

This is a fork of nunreasonable's ii for Windows ([nunreasonable/dots-hyprland](https://github.com/nunreasonable/dots-hyprland/tree/ii-windows), branch `ii-windows`), part of [Illogical Windows](https://github.com/nunreasonable/ii-windows). Services keep the public properties ii uses and swap only their implementation on Windows, so most modules are the same QML as on Linux.

Riceport aims to behave like the original on Hyprland, and adds:

- illogical-impulse and end4-pC as separate environments, each with its own settings and panels, switched behind a full-screen curtain
- Settings with an environment rail and a Global page
- More of end4-pC on Windows: the omni-search, the dock magnifier, the redesigned left sidebar, the translator, the launcher animation and the settings dashboard

> [!WARNING]
> This is an **unofficial** fork. It isn't made or supported by end-4, pctrade or nunreasonable, so
> please don't take its problems to their repos: open an issue in
> [riceport/riceport](https://github.com/riceport/riceport/issues) instead.

## Layout

This repo is the shell's config folder (`%LOCALAPPDATA%\quickshell\ii` once installed): `shell.qml`, `modules`, `services`, `panelFamilies`, `defaults` and `translations`. The shapes in `modules/common/widgets/shapes` are a git submodule ([rounded-polygon-qmljs](https://github.com/end-4/rounded-polygon-qmljs)).

## Credits

- [@end-4](https://github.com/end-4) for illogical-impulse: the shell is theirs. If you like it, [support them](https://github.com/sponsors/end-4)
- [@pctrade](https://github.com/pctrade) for end4-pC
- [@nunreasonable](https://github.com/nunreasonable) for the Windows port of ii
- Everyone thanked in [dots-hyprland's README](https://github.com/end-4/dots-hyprland#readme)

## License

GPL-3.0, like illogical-impulse. See [LICENSE](LICENSE).
