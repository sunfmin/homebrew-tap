class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.111"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.111/optokens-0.1.111-macos-universal.tar.gz"
    sha256 "a7e771aa1ef09a3c0ddc5f3e84307b9db9d9b0ac0f408173d093f0de50d6115f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.111/optokens-0.1.111-linux-arm64.tar.gz"
      sha256 "826105b9ceb75eb6c312d356ae4d80a0130746949905853e1dea8340129a3813"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.111/optokens-0.1.111-linux-x86_64.tar.gz"
      sha256 "93efded607a3d6f2f2118fcc5e94aaf83170e111f59cc248e560bb77a6fda80b"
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
