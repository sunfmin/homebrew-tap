class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.115"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.115/optokens-0.1.115-macos-universal.tar.gz"
    sha256 "5e57b4f5dbd7a1a52e9faba6c633bf89072ea17a3377483333374d542b2a94cf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.115/optokens-0.1.115-linux-arm64.tar.gz"
      sha256 "e0eee777d0d2edad36e427d1dd481c64926b703e07e43815159b4e555ba99db6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.115/optokens-0.1.115-linux-x86_64.tar.gz"
      sha256 "f4f98d9793b4ddf920a4747212911c5bad90e93dac08467f25d6dd0944a7ffeb"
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
