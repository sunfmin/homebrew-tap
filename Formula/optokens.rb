class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.101"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.101/optokens-0.1.101-macos-universal.tar.gz"
    sha256 "30f5a740da573ceabc8c5d8702b2c386b1e7dc54603c4a9ae0ec602b3b037feb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.101/optokens-0.1.101-linux-arm64.tar.gz"
      sha256 "735e1febd0fce6160ee90845a603f047fbf486eb5c8f853d2694d1feb62ba037"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.101/optokens-0.1.101-linux-x86_64.tar.gz"
      sha256 "f4c5691f95bf5b3d76137e17abf42b625bb87078e4879f1dccea95300f2eb2bc"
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
