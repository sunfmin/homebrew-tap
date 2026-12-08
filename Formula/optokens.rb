class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.108"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.108/optokens-0.1.108-macos-universal.tar.gz"
    sha256 "c6ed251234dbed5d53f9c9239f79d2cbafe8acb4ec2cbb58756768c5c2a31bd6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.108/optokens-0.1.108-linux-arm64.tar.gz"
      sha256 "76534cd892f35b61895bab0eae1801d91b50cefa6a1c5a679c6a617986ab67d2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.108/optokens-0.1.108-linux-x86_64.tar.gz"
      sha256 "76d279dd35905ddb89f77cbe2dcf7e72755c444ed0d826570f8516532cb40438"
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
