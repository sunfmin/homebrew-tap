class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.33"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.33/optokens-0.1.33-macos-universal.tar.gz"
    sha256 "6dd74ae796bc0020f6aa0141215ae2fd51719a24fe14f2bcd111031d4b28e60c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.33/optokens-0.1.33-linux-arm64.tar.gz"
      sha256 "69e2be7b0b40dd9f23890e40fd644194779d4fdd3f307c6feb99131c63dd7bc4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.33/optokens-0.1.33-linux-x86_64.tar.gz"
      sha256 "3cc6c78ee2a5a1e2c866003a44a827a04170d15587809f5c824049d0282ca87a"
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
