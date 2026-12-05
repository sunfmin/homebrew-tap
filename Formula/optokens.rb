class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.61/optokens-0.1.61-macos-universal.tar.gz"
    sha256 "c21651334d295802d639674c34930e03985156fbe01d4bf9a0581050cde467b9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.61/optokens-0.1.61-linux-arm64.tar.gz"
      sha256 "97629bab7c90d5b493bf0f4c6ec0a9c1b762f14ace09bdd515d9d40de6ee9637"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.61/optokens-0.1.61-linux-x86_64.tar.gz"
      sha256 "cf83d898cfaf56ae7d681e4339087fe7015c4db86ccce799f4da01ac6707a95f"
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
