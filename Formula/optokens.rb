class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.32"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.32/optokens-0.1.32-macos-universal.tar.gz"
    sha256 "5be96fc8f936574feea20615f7ce8cc7bb8b4915e10316acf8ecab5f2f5a9dfa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.32/optokens-0.1.32-linux-arm64.tar.gz"
      sha256 "187ff9f1798b3366b8d025a8839681fc043a5980d685baca0aa66ebbd46591dc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.32/optokens-0.1.32-linux-x86_64.tar.gz"
      sha256 "1401859d3c1804190729af5ca447ad1044a228d5089ff3d3f8f33ee031a2143b"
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
