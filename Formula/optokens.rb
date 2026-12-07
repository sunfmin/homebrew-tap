class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.100"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.100/optokens-0.1.100-macos-universal.tar.gz"
    sha256 "2d6ef4e1b2a7bb5d74c714a1412d0b3964461544c6d01eaa42e01e519563a887"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.100/optokens-0.1.100-linux-arm64.tar.gz"
      sha256 "0186aa60eb4d605b4c1d373bc59ce74f39b88f872c2ea371fd6bda7058da98d9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.100/optokens-0.1.100-linux-x86_64.tar.gz"
      sha256 "e55aaa681294844fba724285ab3e1984c8ce85ee0ba9f43b785a608d56403900"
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
