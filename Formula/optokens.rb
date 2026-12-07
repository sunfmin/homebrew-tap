class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.90"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.90/optokens-0.1.90-macos-universal.tar.gz"
    sha256 "205d0595a2a33a85bdeb473f594ed89a87587b0c85c75777e39320170ab7520d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.90/optokens-0.1.90-linux-arm64.tar.gz"
      sha256 "6d8addef12dd467d9dd3b2a7f781135b612b1cb37131abdfbd97201c24b24fdf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.90/optokens-0.1.90-linux-x86_64.tar.gz"
      sha256 "d5209a33952a809bbd7ccf799c92109cb01a54c5eca65ee17e651d2b5d5101b5"
    end
  end

  def install
    bin.install "optokens"
  end

  def caveats
    <<~EOS
      optokens needs tailscale, on a tailnet, for `put --fields` and `init`: they serve their one-time link on the tailnet only.
    EOS
  end

  test do
    assert_equal "optokens #{version}", shell_output("#{bin}/optokens --version").strip
  end
end
