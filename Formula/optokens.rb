class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.95"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.95/optokens-0.1.95-macos-universal.tar.gz"
    sha256 "3dde60f328f2aabc45863ccae01bb19a24f23a3ce5f1598cab4fcddbaeea3bdf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.95/optokens-0.1.95-linux-arm64.tar.gz"
      sha256 "a6a812e5e1fb2b1f274ddc881cdc000ec0b9a29090639bfb996e553c468001d8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.95/optokens-0.1.95-linux-x86_64.tar.gz"
      sha256 "14537c3da100be41c1accfc41e8b5a781c814dd379bd664e231d79a676dafc14"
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
