class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.59/optokens-0.1.59-macos-universal.tar.gz"
    sha256 "a5f2fd80559820733cbb394e7518b6d465140f4fd89e1583205203c1f482260c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.59/optokens-0.1.59-linux-arm64.tar.gz"
      sha256 "134132ec7567fad510ac86e6639bde3902f2efca7de7136ce5ef6c881daae73a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.59/optokens-0.1.59-linux-x86_64.tar.gz"
      sha256 "2cfbb60b111972ae61682423b2f867c579575602ed51345cf56ca2175c86917f"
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
