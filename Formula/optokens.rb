class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.69"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.69/optokens-0.1.69-macos-universal.tar.gz"
    sha256 "dde3fa5e4358eb4bf1fc37cc4b686c546e7e112aaa722945fa9adec0dabdab1e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.69/optokens-0.1.69-linux-arm64.tar.gz"
      sha256 "d8825a9d00876ba3764eeca6d428cbb0d26de0868c52e3d9a1513f1c7b5b9d9b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.69/optokens-0.1.69-linux-x86_64.tar.gz"
      sha256 "0523d0cbcfd806c84cf2582a9e14076e3ead022de62aa3fcd38a2ce18577f0fc"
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
