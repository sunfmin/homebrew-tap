class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.134"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.134/optokens-0.1.134-macos-universal.tar.gz"
    sha256 "bebfe6df555e6872cc19ec7efa297fbe174d55487a5eb6ccebbc530d535e7626"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.134/optokens-0.1.134-linux-arm64.tar.gz"
      sha256 "5ab6fa40da157aee8f2a192e89912c48ecaf0be9763ec7f6bd87f90b05d56a0b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.134/optokens-0.1.134-linux-x86_64.tar.gz"
      sha256 "18f4ca201e8516d084387640dafe2861887157259d05e5a7c6bdf577ed9c6f24"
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
