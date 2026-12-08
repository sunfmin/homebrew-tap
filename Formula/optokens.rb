class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.104"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.104/optokens-0.1.104-macos-universal.tar.gz"
    sha256 "3aa1ee00c9635c56489a09631168e1323cc1a770d6801dcf65282dd97172f0f6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.104/optokens-0.1.104-linux-arm64.tar.gz"
      sha256 "5f42320a2b1e01f31ee007579468ef504bdba0df5a544e25b9e1cb4cd3dbdb95"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.104/optokens-0.1.104-linux-x86_64.tar.gz"
      sha256 "8435c82a6d65a4365e712713d4a617a55df4a5428bb169251885e28ed2c4c7fe"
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
