class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.65"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.65/optokens-0.1.65-macos-universal.tar.gz"
    sha256 "fdf2c868a8b90b1b7b2c92df086925995de7673fb21582e204397df07e2db802"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.65/optokens-0.1.65-linux-arm64.tar.gz"
      sha256 "ea5b94fc99d602e12b8ae20f648c8e8eca0f9c911893407abeb7d9c46330b371"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.65/optokens-0.1.65-linux-x86_64.tar.gz"
      sha256 "76e016bab3f879b41f3fa279edc536bc50e7a381f5efacb3450b58879748e816"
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
