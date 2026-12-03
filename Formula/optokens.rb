class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.43"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.43/optokens-0.1.43-macos-universal.tar.gz"
    sha256 "29118752fdc41591727b3a40c157ebf969318ece9ddcfb96e40be5db153774d3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.43/optokens-0.1.43-linux-arm64.tar.gz"
      sha256 "f4047bd59936656b9d01994705515a861e7a5983faaa39c4ffc4f205181fba79"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.43/optokens-0.1.43-linux-x86_64.tar.gz"
      sha256 "5855eb469fc5ca0ac45bd9edc0884627e3d51fc2c139f13aa8d0c15a2a16580e"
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
