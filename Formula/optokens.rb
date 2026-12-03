class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.41"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.41/optokens-0.1.41-macos-universal.tar.gz"
    sha256 "736880d8f1d2e02916dc4defd582e09e0906f2c63484bc53ff9a556cc5a9693c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.41/optokens-0.1.41-linux-arm64.tar.gz"
      sha256 "568263f76bdab3a906c5f1a53d3e67a7765ce22a25401d1859d8daa56e7cc591"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.41/optokens-0.1.41-linux-x86_64.tar.gz"
      sha256 "d2437e6c5b9c3d4d1d450958fb99dce935d6df8d3c32f537b9eaa07e5caee6e4"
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
