class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.113"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.113/optokens-0.1.113-macos-universal.tar.gz"
    sha256 "780323c9623249feb1f1928b05bb7d251c48d80a3fca016ece7a372925b81ca0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.113/optokens-0.1.113-linux-arm64.tar.gz"
      sha256 "ac34331c1a90b306b0cc9fcdb32dbae904960a64dcfa9d3574ea1688d64c3838"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.113/optokens-0.1.113-linux-x86_64.tar.gz"
      sha256 "6304f68ea875b7f3358351f29216a7f99903edeead091343f5f5fb297ff377a5"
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
