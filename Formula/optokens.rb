class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.79"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.79/optokens-0.1.79-macos-universal.tar.gz"
    sha256 "d2cb653bb143d0e1ef4fda85ce325f8a037cd638e3e8dac5d115bd837d5c469a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.79/optokens-0.1.79-linux-arm64.tar.gz"
      sha256 "1535586c3814b751c4a794b39a9f23ab93a518a177ca2d3656337223a23a5156"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.79/optokens-0.1.79-linux-x86_64.tar.gz"
      sha256 "d27163e0b70752b9624b92451c4614e45e45b7c69cdc604129083f0ad253f9f0"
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
