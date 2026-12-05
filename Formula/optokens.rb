class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.57/optokens-0.1.57-macos-universal.tar.gz"
    sha256 "b8c5d2a43fe953a26593b84c7f5ece0f0091398d56fdee9cd71faf2872b4422c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.57/optokens-0.1.57-linux-arm64.tar.gz"
      sha256 "5042029c52b037555260f669e8c9f098c1e84e7f28c9b9d573713e510da59660"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.57/optokens-0.1.57-linux-x86_64.tar.gz"
      sha256 "24510e6a19e916ee8c507a0dcc4117104967aa4f5e651c100e7fcd434d7cf932"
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
