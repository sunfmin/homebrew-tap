class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.49"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.49/optokens-0.1.49-macos-universal.tar.gz"
    sha256 "1292704da9428c749458b20db2f678d740acffaf5cbcae4f321e96acb4662579"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.49/optokens-0.1.49-linux-arm64.tar.gz"
      sha256 "4c21c3f9e95e4664c8d7ea0cfe807024686e216a99348d1a318d34f4f402d799"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.49/optokens-0.1.49-linux-x86_64.tar.gz"
      sha256 "d01633abdeedd2bddf1e315fc6f7900a69ecf4f97c5656c6989f04c28c3e59a9"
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
