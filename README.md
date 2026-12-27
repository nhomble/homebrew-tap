# nhomble/homebrew-tap

Personal [Homebrew](https://brew.sh) tap for tools I maintain.

## Install

```sh
brew tap nhomble/tap
```

## Available formulas

| Formula        | Description                                                          | Source                                              |
|----------------|----------------------------------------------------------------------|-----------------------------------------------------|
| `skiff`        | Structured kubernetes diff                                           | https://github.com/nhomble/skiff                    |
| `fmq`          | jq for markdown frontmatter                                          | https://github.com/nhomble/fmq                      |
| `zing`         | Faithful ping rewrite in Zig, with opt-in UX niceties                | https://github.com/nhomble/zing                     |
| `bpm`          | Print the tempo of whatever your machine is playing                  | https://github.com/nhomble/bpm                      |
| `disco`        | Music visualizer for the terminal                                    | https://github.com/nhomble/disco                    |

```sh
brew install nhomble/tap/skiff
brew install nhomble/tap/fmq
brew install nhomble/tap/zing
brew install nhomble/tap/bpm
brew install nhomble/tap/disco
```

## Maintenance

Source repos bump their formula with the [`bump`](bump/action.yml) action, after
release assets are uploaded:

```yaml
- uses: nhomble/homebrew-tap/bump@main
  with:
    formula: <name>
    tag: ${{ github.ref_name }}
    token: ${{ secrets.HOMEBREW_TAP_TOKEN }}
```

## Testing locally

```sh
brew install --build-from-source ./Formula/skiff.rb
brew audit --strict --online ./Formula/skiff.rb
brew test skiff
```
