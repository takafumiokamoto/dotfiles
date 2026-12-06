# dotfiles

- ツールの設定ファイルは `configs/<ツール名>/` に置き、配置先は `configs/mise/config.toml` の `[dotfiles]` で指定する。
- mise で適用できる OS 固有の設定は `configs/mise/` で管理する。たとえば macOS の Dock 設定は `configs/mise/conf.d/macos.toml` に置く。
- GUI アプリのインストールと、mise で適用できない OS 固有の設定は `os/` で管理する。macOS は `os/macos/`、Windows は `os/windows/` に置く。
- ツールの設定を引退させるときは [retire-config](.agents/skills/retire-config/SKILL.md) の手順に従う。
