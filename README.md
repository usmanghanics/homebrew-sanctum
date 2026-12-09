# Sanctum for Homebrew

Install [Sanctum](https://sanctumfyp.vercel.app/) on macOS with Homebrew:

```sh
brew trust usmanghanics/sanctum
brew install --cask usmanghanics/sanctum/sanctum
```

Homebrew asks you to trust a tap before it loads casks from outside its own collection. The first
line does that for this tap only.

Sanctum updates itself from its own window. To remove it:

```sh
brew uninstall --cask sanctum
```

That also takes Sanctum's hook out of Claude Code and Codex first.

Other ways to install: https://sanctumfyp.vercel.app/download
