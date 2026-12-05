class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.64"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.64/optokens-0.1.64-macos-universal.tar.gz"
    sha256 "8b5239ee4a469acce59c4e3ec8ea327bef9619e724e641980a36f7c5bcd6698f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.64/optokens-0.1.64-linux-arm64.tar.gz"
      sha256 "924d13c8f071fd59d21335f2a578e901bc577fb579707ed8e2932ce0d0cfffa1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.64/optokens-0.1.64-linux-x86_64.tar.gz"
      sha256 "c05706d0a408aa2900400aa4bca071c81a685da23fe928bc1fa984604cdff74b"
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
