# Written by scripts/homebrew-tap.sh in Alex4386/inaba; changes here are replaced by the next release.
cask "inaba-app" do
  version "0.0.1-alpha.61"
  sha256 "552f107ee805c85675960c9ed148e867a4710f3a2eacf28e3f3eae2baeab0a53"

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
