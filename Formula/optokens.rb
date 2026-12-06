class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.77"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.77/optokens-0.1.77-macos-universal.tar.gz"
    sha256 "eb28817e08ae231fbf86a258006d9269b86a0b05f00ab8a048a49c34567bcc9d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.77/optokens-0.1.77-linux-arm64.tar.gz"
      sha256 "296af6c1086788a4a5249dc0d46bb0a159fbf41353b139a6a73733a57e5d769d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.77/optokens-0.1.77-linux-x86_64.tar.gz"
      sha256 "e7bd56faf8716a0feca302be1ac518dd0b1a8039015a31db83625f00e57edc6b"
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
