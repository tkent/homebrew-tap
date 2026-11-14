# tkent/tap

Homebrew tap for tools by Terence Kent.

```sh
brew install tkent/tap/cairn        # stable releases
brew install tkent/tap/cairn-dev    # development builds (vX.Y.Z-devN)
```

| Formula | Description |
|---|---|
| `cairn` | Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server |
| `cairn-dev` | The same, from development builds; conflicts with `cairn` (one `cairn` binary) |

Binaries are downloaded from [tkent/cairn-releases](https://github.com/tkent/cairn-releases/releases).
macOS and Linux, on arm64 and x86_64.

## Maintenance

`Formula/cairn.rb` and `Formula/cairn-dev.rb` are generated: don't edit them by hand.
cairn's release workflow runs `tools/bump-formula.sh <version> <checksums.txt> <formula>`,
which renders `tools/cairn.rb.tmpl`, then commits the result: a stable tag bumps `cairn`,
a `-devN` tag bumps `cairn-dev`. To change the formulas, edit the template.
