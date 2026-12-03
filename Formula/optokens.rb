class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.37"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.37/optokens-0.1.37-macos-universal.tar.gz"
    sha256 "43f7a9c2394e372fcc336895f83d8ec68095d7d5e2c031eac8244551f17d9bab"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.37/optokens-0.1.37-linux-arm64.tar.gz"
      sha256 "e5b7060e8efa97d6691ba0dce054c553014385168de282def49445f4fb17d356"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.37/optokens-0.1.37-linux-x86_64.tar.gz"
      sha256 "c858fa252b4e7cb4a5f3b4087db4b8bf807f065a9df1e7fbf052a3328584aeaf"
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
