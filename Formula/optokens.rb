class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.27"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.27/optokens-0.1.27-macos-universal.tar.gz"
    sha256 "33d4dcab5590005532fc68e0cd7986c9baf3d666beff0580562d29ce977821b0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.27/optokens-0.1.27-linux-arm64.tar.gz"
      sha256 "1dac3fdf55dd5abf45667eaaa295d62966ce596d4f5d6d64e9710b4850d31912"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.27/optokens-0.1.27-linux-x86_64.tar.gz"
      sha256 "a42b9b7ae9b0a7886fa5b11f866d29b7c198a097d7961de9a3e19c93c66a9806"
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
