class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.120"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.120/optokens-0.1.120-macos-universal.tar.gz"
    sha256 "6b9bfe1f55bde676325752dfb9c80f779adf03e840496a44304aaa1901c663f0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.120/optokens-0.1.120-linux-arm64.tar.gz"
      sha256 "9d8c8f6ef3760d4b8e5c58b3dac63e8593d9e94b41b7afc1fc060f2b8065971a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.120/optokens-0.1.120-linux-x86_64.tar.gz"
      sha256 "d3da05d27bdd77ce2cbf2d48325af92524fc309296198e6088d96ffdee4cb28f"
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
