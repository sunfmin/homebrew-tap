class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.71"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.71/optokens-0.1.71-macos-universal.tar.gz"
    sha256 "388a6da0a8f74fce653154375a3d7706ebcf41ed68b556152f37aa4da6c3a1ee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.71/optokens-0.1.71-linux-arm64.tar.gz"
      sha256 "cd0a1c8a24c199931e903ce140676dbb2253ad702fdeb5ca200b683f7eeaa821"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.71/optokens-0.1.71-linux-x86_64.tar.gz"
      sha256 "d9b7a1a375be81fc69fd0e09c9b1514494b3effda9e2c0b3a603670fa8ac38cd"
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
