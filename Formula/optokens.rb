class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.98"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.98/optokens-0.1.98-macos-universal.tar.gz"
    sha256 "737852d3359bde7d6b2190b571e36349b7d7afbef0049d8e9a8435d82347e0ad"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.98/optokens-0.1.98-linux-arm64.tar.gz"
      sha256 "49c422b5da2cb746f3d9688a9679b32f3a19b065431b46e908fe75789b398fbe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.98/optokens-0.1.98-linux-x86_64.tar.gz"
      sha256 "92f5d3eb01f70b113d06b8787fc6209c26b018a3293b5a5352ccadb280262f58"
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
