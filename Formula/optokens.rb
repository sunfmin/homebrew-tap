class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.106"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.106/optokens-0.1.106-macos-universal.tar.gz"
    sha256 "3d3f843dfdd7af47a0b1a308509c01f8259019fc66c285957eb1e56c9ce4ca3e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.106/optokens-0.1.106-linux-arm64.tar.gz"
      sha256 "eeacb9984a18acd10ddb4145ba6c6b1e95a48c7dc1c52e6ae7f7c3c25b361faa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.106/optokens-0.1.106-linux-x86_64.tar.gz"
      sha256 "4b8018b6df46c7a6ab60699bd6f5bb6abc28af949863444270578ff282c31585"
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
