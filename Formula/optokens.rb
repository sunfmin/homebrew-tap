class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.94"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.94/optokens-0.1.94-macos-universal.tar.gz"
    sha256 "2ce85cfc8a1f524bafa96b685c7d1cd9392e5aa5a03375db25af1e67538a656f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.94/optokens-0.1.94-linux-arm64.tar.gz"
      sha256 "cbaf8d4def9c5663fe53cefe3ac3a9d9c6bc4d118563062d07fa9700cd87bee8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.94/optokens-0.1.94-linux-x86_64.tar.gz"
      sha256 "ec825bf7ef20abe063eed801f9e87d4187d322ae89f03c035409ef9c1240c08a"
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
