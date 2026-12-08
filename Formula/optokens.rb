class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.105"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.105/optokens-0.1.105-macos-universal.tar.gz"
    sha256 "b840cc03a0fd3aa869a0cb5437b94c38d8f3c3f83a334096b9e9a1d4f4946031"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.105/optokens-0.1.105-linux-arm64.tar.gz"
      sha256 "d57638ec42a7b1bb166820dcda1777bccbcca3c435557fcfa77eaca4a7f4dbf5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.105/optokens-0.1.105-linux-x86_64.tar.gz"
      sha256 "36f8498b6f8efc51d2099817b67f9d6763f7d74262e434fee4564422edc83fc2"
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
