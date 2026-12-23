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
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.60/inaba_v0.0.1-alpha.60_darwin_arm64.tar.gz"
      sha256 "138186e18aac62add0f9ad4bbf94c4e0b3c72559287448cbeb3d66e4ede844e2"
    end
    on_intel do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.60/inaba_v0.0.1-alpha.60_darwin_amd64.tar.gz"
      sha256 "6de5aa3da95a18b7fb65a5b3ec50c72e40d4bda127c707238cb68716cd78cf9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.60/inaba_v0.0.1-alpha.60_linux_arm64.tar.gz"
      sha256 "4fc6b2c7ec19be81911a5e23e3c25931ee0a07424364f4eec5b21edd037cac86"
    end
    on_intel do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.60/inaba_v0.0.1-alpha.60_linux_amd64.tar.gz"
      sha256 "1599fc483f2a06802270b05bcd6a380d366ec9ab31dde8037b3c1c30027a6fb6"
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
