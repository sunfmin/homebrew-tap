class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.125"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.125/optokens-0.1.125-macos-universal.tar.gz"
    sha256 "e79c4a5f7068172d477471c1aadc4ab6c6b3231dacd334259812978fa8f50a8b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.125/optokens-0.1.125-linux-arm64.tar.gz"
      sha256 "cb8605ac8ff33481721c1be05e4d4f8cf6d2439880ee1f240631a050b5864b21"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.125/optokens-0.1.125-linux-x86_64.tar.gz"
      sha256 "95b01058bf9e9bc9185918b5ae233dab83cfd7c4c2d0b344d27b8e66b34b7a71"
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
