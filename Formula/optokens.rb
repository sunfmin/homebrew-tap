class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.50"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.50/optokens-0.1.50-macos-universal.tar.gz"
    sha256 "78603e707e70f82c002905db829915cca423b7f25d96c1f6fb1e54fcb40f33c4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.50/optokens-0.1.50-linux-arm64.tar.gz"
      sha256 "bca9dce53d766d0c60bd773f00e3d5aeaccc232fa7b3b0d1bd376cb3bdd3813f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.50/optokens-0.1.50-linux-x86_64.tar.gz"
      sha256 "8dfafafc89427a6e481393e48296aa3b24c541744e714eb214c0d6f94891fb9f"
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
