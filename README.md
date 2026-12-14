# Sweepy Homebrew tap

```bash
brew tap ankit-aglawe/tap
brew trust --cask ankit-aglawe/tap/sweepy
brew install --cask sweepy
```

Installs [Sweepy](https://sweepy.sh) (Apple Silicon, macOS 13+) and the `sweepy` command. Homebrew asks you to trust casks from taps outside its own, which is the second line.

The app updates itself; `brew upgrade --cask sweepy` works too.
