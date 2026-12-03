class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.44"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.44/optokens-0.1.44-macos-universal.tar.gz"
    sha256 "d9f4ac1af0e1d5a329e0ec596798a1617f7dbe363fcbfdb7ebd38eca7730763a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.44/optokens-0.1.44-linux-arm64.tar.gz"
      sha256 "0284e03e7073b97221bbc7f72ec608364957b6c122519b68adbbbb4ac5c57a3e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.44/optokens-0.1.44-linux-x86_64.tar.gz"
      sha256 "2e5cd9b4ec13c7a9c820698ef8587f3609daac3b2a63d1f34e3ce15dc6a4efa0"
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
