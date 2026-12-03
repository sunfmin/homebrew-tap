class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.40"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.40/optokens-0.1.40-macos-universal.tar.gz"
    sha256 "4f03db48d61ff2795742c2630901117c8e152b229e73862ab08ce47c603bae18"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.40/optokens-0.1.40-linux-arm64.tar.gz"
      sha256 "ed8f5f42eef45e21ce4d4ebe9d12f85db09371ee391cf3a8861230a2dba8525f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.40/optokens-0.1.40-linux-x86_64.tar.gz"
      sha256 "6fea1779f74922a4a1a612de0fae3917c70b60e5f0f6d57614351d8f5f731197"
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
