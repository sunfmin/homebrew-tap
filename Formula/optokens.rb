class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.128"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.128/optokens-0.1.128-macos-universal.tar.gz"
    sha256 "5e6a6b8c7730dd455a342db33fc0beee784a0423a1afbf3a9d16500f2c485aa4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.128/optokens-0.1.128-linux-arm64.tar.gz"
      sha256 "4e653998f13bc6c22d9f386a9542dabbb6049c88a26ccb753cd55a1f1cfa1134"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.128/optokens-0.1.128-linux-x86_64.tar.gz"
      sha256 "310adeee105cc14e84ec61027c93a4c2c6fcdf5d746a1e20b7f573d438cd7a09"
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
