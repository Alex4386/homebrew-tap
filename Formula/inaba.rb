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
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.59/inaba_v0.0.1-alpha.59_darwin_arm64.tar.gz"
      sha256 "7d8baed8966e6b94b6878dc18158c4f3393aab9aff427c4738fc45ac6450c66b"
    end
    on_intel do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.59/inaba_v0.0.1-alpha.59_darwin_amd64.tar.gz"
      sha256 "b1799ffbc687457853ab57cc6b5214344e049d321170883e8b17312cf84c0fba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.59/inaba_v0.0.1-alpha.59_linux_arm64.tar.gz"
      sha256 "2c4adf82455837fc12fefde7c08cefda9d17e44a1ec232d48f5d789b6e0b373b"
    end
    on_intel do
      url "https://github.com/Alex4386/inaba/releases/download/v0.0.1-alpha.59/inaba_v0.0.1-alpha.59_linux_amd64.tar.gz"
      sha256 "c28a6511ee396d7ec6534005002d75b1f8100303e30be09ba8e3a158c245c54a"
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
