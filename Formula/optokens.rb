class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.70"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.70/optokens-0.1.70-macos-universal.tar.gz"
    sha256 "e98b6d83166a848a572de486e146efc92ddc50d0ada9e8ff2cb228ac12dbb121"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.70/optokens-0.1.70-linux-arm64.tar.gz"
      sha256 "52a9a8fac31cffa8d0cf906b05f520eb111d181a6973c0be8ddd1a1e5ea8d589"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.70/optokens-0.1.70-linux-x86_64.tar.gz"
      sha256 "200107b32458b47cacec7d66788927f557b74cd0c94aea8459d292a784f1ec20"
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
