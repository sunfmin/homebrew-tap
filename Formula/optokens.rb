class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.78"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.78/optokens-0.1.78-macos-universal.tar.gz"
    sha256 "aff0b0539433747a709756bba23aaba07a843702d0cea8c794a746dfff4e0104"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.78/optokens-0.1.78-linux-arm64.tar.gz"
      sha256 "8351aa794611826d2ce1510c5cfbd650d6a88bb183fe18ebfd43e853cb8d0bc6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.78/optokens-0.1.78-linux-x86_64.tar.gz"
      sha256 "06e5ad22c7bf23d4efd7279daf3d5371351f5dffcbf420b3fd896692900d01d4"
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
