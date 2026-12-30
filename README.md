# wesselhuising/tap

Homebrew formulae for [wttr](https://github.com/wesselhuising/wttr).

```sh
brew tap wesselhuising/tap && brew trust --tap wesselhuising/tap   # once: Homebrew refuses untrusted taps
brew install wesselhuising/tap/wttr
```

That installs [agentcron](https://github.com/ContractorKeith/agentcron) with it, from this
tap: `Formula/agentcron.rb` is frozen at the version wttr was audited against (v0.1.0: the
source reviewed, and every release binary rebuilt from it byte for byte). A new agentcron
release reaches you only after a new audit changes that file by hand. Update wttr with
`brew upgrade wttr`.

Already have agentcron from `contractorkeith/tap`? It is the same binary; swap it once so
both come from here:

```sh
brew uninstall contractorkeith/tap/agentcron && brew install wesselhuising/tap/agentcron
```

The `bump` workflow only ever changes `Formula/wttr.rb`: it points it at wttr's latest release, every hour or on
demand, and installs and tests it before committing.
