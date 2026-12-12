class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.131"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.131/optokens-0.1.131-macos-universal.tar.gz"
    sha256 "dbb8372af94fe3b2fbde14b385eec307f07ce99e8c435acfcf478e7480fdf5be"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.131/optokens-0.1.131-linux-arm64.tar.gz"
      sha256 "ca3c756a3c8f16f8259ff0a9f25291314c1a59ab30cbec6b2480ff183b22d28c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.131/optokens-0.1.131-linux-x86_64.tar.gz"
      sha256 "73f0b64d630ce2a5d032178a3d5e1cb404ac8b983dae11f07e7e2614f9b5d241"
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
