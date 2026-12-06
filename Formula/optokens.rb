class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.76"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.76/optokens-0.1.76-macos-universal.tar.gz"
    sha256 "8f614ca744141f61fda32d6b457fc3938ffe7cf5f3a3cc1e975ceb11df56c276"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.76/optokens-0.1.76-linux-arm64.tar.gz"
      sha256 "5d541f343ee188dc25012003515901c37982d48b8bc951275baa78b5cc2467f3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.76/optokens-0.1.76-linux-x86_64.tar.gz"
      sha256 "70077ae18fbfaaf396afd61821b3193b3c8cf342a81d0582c6a0f845a6581805"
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
