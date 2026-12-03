# tkent/tap

Homebrew tap for tools by Terence Kent.

```sh
brew install tkent/tap/cunnan        # stable releases
brew install tkent/tap/cunnan-dev    # development builds (vX.Y.Z-devN)
```

| Formula | Description |
|---|---|
| `cunnan` | Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server |
| `cunnan-dev` | The same, from development builds; conflicts with `cunnan` (one `cunnan` binary) |

Binaries are downloaded from [tkent/cunnan-releases](https://github.com/tkent/cunnan-releases/releases).
macOS and Linux, on arm64 and x86_64.

## Maintenance

`Formula/cunnan.rb` and `Formula/cunnan-dev.rb` are generated: don't edit them by hand.
cunnan's release workflow runs `tools/bump-formula.sh <version> <checksums.txt> <formula>`,
which renders `tools/cunnan.rb.tmpl`, then commits the result: a stable tag bumps `cunnan`,
a `-devN` tag bumps `cunnan-dev`. To change the formulas, edit the template.
