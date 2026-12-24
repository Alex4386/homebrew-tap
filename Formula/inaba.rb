# Written by scripts/homebrew-tap.sh in Alex4386/inaba; changes here are replaced by the next release.
class Inaba < Formula
  desc "Host for inaba: runs coding agents on this machine for an inaba server"
  homepage "https://github.com/Alex4386/inaba"
  license "MIT"

  # Every release is followed, pre-releases too, which GitHub's latest leaves out.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.61/inaba_v0.0.1-alpha.61_darwin_arm64.tar.gz"
      sha256 "8b658ae71267ff9dc3329f6dd7535c99859fb9e7b86ebcfb876cc790bff76fda"
    end
    on_intel do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.61/inaba_v0.0.1-alpha.61_darwin_amd64.tar.gz"
      sha256 "f4e975b82ace7e80ab30adee677febcbd81d3c9b70d29b2b1a532688afaca30c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.61/inaba_v0.0.1-alpha.61_linux_arm64.tar.gz"
      sha256 "fb54c6f451bdb670f6715bafd8ceabf255aace30bb7dc0312edcd8aa1141e4b5"
    end
    on_intel do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.61/inaba_v0.0.1-alpha.61_linux_amd64.tar.gz"
      sha256 "102f1b60688c4f176ce902f5e84e418e9bb6e72503357303c41898baacb4555c"
    end
  end

  def install
    bin.install "inaba"
    # The Linux desktop's input helper, which the host finds beside itself.
    bin.install "inaba-desktop-helper" if OS.linux?
  end

  def caveats
    <<~EOS
      Connect this host to your server and keep it running in the background:
        inaba ezmode install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inaba --version")
  end
end
