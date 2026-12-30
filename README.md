# wesselhuising/tap

Homebrew formulae for [wttr](https://github.com/wesselhuising/wttr).

```sh
brew install contractorkeith/tap/agentcron wesselhuising/tap/wttr
```

wttr runs on [agentcron](https://github.com/ContractorKeith/agentcron), which has its own
tap. Update with `brew upgrade wttr`.

The `bump` workflow points `Formula/wttr.rb` at wttr's latest release, every hour or on
demand, and installs and tests it before committing.
