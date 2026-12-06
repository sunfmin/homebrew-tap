class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.80"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.80/optokens-0.1.80-macos-universal.tar.gz"
    sha256 "d531bb6f9269dedf01d24886cf3ce1a832efe1f4a18d95db4bda9a0717a9cce8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.80/optokens-0.1.80-linux-arm64.tar.gz"
      sha256 "6f63d15e2b9a13034fbfcc7db0a8b4fe39a7d11ef9219d7d9c1bd80f501d5619"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.80/optokens-0.1.80-linux-x86_64.tar.gz"
      sha256 "4819ba4af999fd1fcfa84c44131e9bad8b7f50831f4623e8500eb17ae014e482"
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
