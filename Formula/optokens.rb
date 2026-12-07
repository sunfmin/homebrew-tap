class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.92"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.92/optokens-0.1.92-macos-universal.tar.gz"
    sha256 "2292525dfb261299b41f955cd45ec51cfb10c0a205e5b10ae38418a0350fc1d6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.92/optokens-0.1.92-linux-arm64.tar.gz"
      sha256 "b94666d6401d18f4599cb46c8165bc4ac121114148f27693c068202513b73d95"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.92/optokens-0.1.92-linux-x86_64.tar.gz"
      sha256 "d28ebc62224b20460ef1cb2f72899728f5f89af22fffd758999d45ba54be353e"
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
