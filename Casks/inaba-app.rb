# Written by scripts/homebrew-tap.sh in Alex4386/inaba; changes here are replaced by the next release.
cask "inaba-app" do
  version "0.0.1-alpha.59"
  sha256 "665f1b0752141bbbe4e4ea7acb4f97bc0302e556f6af553d370195ab47b61e45"

  url "https://github.com/Alex4386/inaba/releases/download/v#{version}/inaba-app_v#{version}_darwin_universal.dmg"
  name "Inaba"
  desc "Menu bar app for an inaba host, with the inaba command inside"
  homepage "https://github.com/Alex4386/inaba"

  # Every release is followed, pre-releases too, which GitHub's latest leaves out.
  livecheck do
    url "https://github.com/Alex4386/inaba.git"
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :git
  end

  depends_on macos: :sequoia

  app "Inaba.app"
end
