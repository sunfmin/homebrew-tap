class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.89"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.89/optokens-0.1.89-macos-universal.tar.gz"
    sha256 "2b7ed1e100a7f56548267e85ef2bed9b5a1c7a8ca78e93f0c28f8c0a14a6ded0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.89/optokens-0.1.89-linux-arm64.tar.gz"
      sha256 "df373d66c263962993d218823060b835442e5ece6c3a968d5eb516248087bf8b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.89/optokens-0.1.89-linux-x86_64.tar.gz"
      sha256 "7b90af3c48e89a7a083f8af1afe9678cbd47d0aeb9dd3befb982db2de8772114"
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
