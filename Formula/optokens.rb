class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.85"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.85/optokens-0.1.85-macos-universal.tar.gz"
    sha256 "9fdaf5c9cfcd4d5642bdb221be071ad306cf7a64cb9cc152c128ca9e2718dc98"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.85/optokens-0.1.85-linux-arm64.tar.gz"
      sha256 "1d45d9ab91bf03b46ab2106c1356bcbdee0a14e7274aed67c020a09a021a7548"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.85/optokens-0.1.85-linux-x86_64.tar.gz"
      sha256 "39060c499d1a8ea93223fb33fd5588f3ff971d199f29d34bfe1ff33b177fff63"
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
