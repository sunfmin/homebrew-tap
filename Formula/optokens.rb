class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.103"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.103/optokens-0.1.103-macos-universal.tar.gz"
    sha256 "253b4cb8f1840b08d1f45b90931c5abae8bc2f257bc0e4e17e0510bd23e91759"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.103/optokens-0.1.103-linux-arm64.tar.gz"
      sha256 "e0c4b6a261e4adab50f660066f9c46de8bc9c9030e11111594b0e54848a56a4c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.103/optokens-0.1.103-linux-x86_64.tar.gz"
      sha256 "f17858e80019fa688084522490edc7fedc92c698895310dfb587adba81562913"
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
