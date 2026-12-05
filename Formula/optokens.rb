class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.56/optokens-0.1.56-macos-universal.tar.gz"
    sha256 "7ccd43b3c0036f013fd69b1ba9a20ab1ecf14aae92fa3446e02060d52706a442"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.56/optokens-0.1.56-linux-arm64.tar.gz"
      sha256 "2a1800554e0adb1be9415e084a1487632355fd1d1864da81e465ed0f263badbe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.56/optokens-0.1.56-linux-x86_64.tar.gz"
      sha256 "42a17d1720c1301b9db442753f512509874a9ae6eb9ce4c8579ac7be09fb4962"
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
