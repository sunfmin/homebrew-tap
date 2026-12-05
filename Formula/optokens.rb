class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.66"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.66/optokens-0.1.66-macos-universal.tar.gz"
    sha256 "f4e4c4bd21b45e5a71a2568004ae5155f5c1ea86cc3c40f6dcbe187dfe862e23"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.66/optokens-0.1.66-linux-arm64.tar.gz"
      sha256 "5be53349776485513122804cbfb3bfaf9ce1fa6f690702b6d203c86443ce6c92"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.66/optokens-0.1.66-linux-x86_64.tar.gz"
      sha256 "1ea7d138b91a52b6015c332cf2ad86092f9fedff7be7701350976c58ac1012cd"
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
