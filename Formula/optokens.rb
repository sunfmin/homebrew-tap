class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.93"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.93/optokens-0.1.93-macos-universal.tar.gz"
    sha256 "073c9bad970ecf3ffa0683a659a23899d9aa05b8700ef79cb1a67b980434ac88"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.93/optokens-0.1.93-linux-arm64.tar.gz"
      sha256 "ad31080915b7055487eb92da7fd5fa4bca4b469366a426a0b31350f9818e25c8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.93/optokens-0.1.93-linux-x86_64.tar.gz"
      sha256 "4f9fd4727229c61f6b8188e121cd76347078afbfa6c1179885c9489da38f5919"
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
