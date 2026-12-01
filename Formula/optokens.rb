class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.30"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.30/optokens-0.1.30-macos-universal.tar.gz"
    sha256 "7583407b8696ab560e968ed9e2ca5f12ffecfbe85c7bf0cfafbe0317189fffbf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.30/optokens-0.1.30-linux-arm64.tar.gz"
      sha256 "03727f7e7722f139ed9e2c2225f0bfbc60435832b84a9bd47905381b460fa7ce"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.30/optokens-0.1.30-linux-x86_64.tar.gz"
      sha256 "73f79b04ea46089034097f33f147f5a04b87c3bd192211110c9e5d8397c23e14"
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
