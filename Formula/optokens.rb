class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.130"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.130/optokens-0.1.130-macos-universal.tar.gz"
    sha256 "bde755573ee4a9bfe325ffc87adf45e42f6e37d39bccbd47bfc302807012422d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.130/optokens-0.1.130-linux-arm64.tar.gz"
      sha256 "b5eafb16a6669933a9e441c60cbfe2eabf3bc12491e982d27c2910e6d6fea03e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.130/optokens-0.1.130-linux-x86_64.tar.gz"
      sha256 "40b58bcb6565872893aa05b47ca07269376d0e3e8b7fd5120663bd10440dc998"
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
