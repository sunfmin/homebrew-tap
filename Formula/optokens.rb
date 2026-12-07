class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.91"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.91/optokens-0.1.91-macos-universal.tar.gz"
    sha256 "3242f276e894ca7669a9c4a6eda3c3a66f46ba6ad669ed3fc132fdfc8f2c3812"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.91/optokens-0.1.91-linux-arm64.tar.gz"
      sha256 "f0a820380440cc5002689ce75be1cee8b4820468401aa04e6ce0949df82a9d54"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.91/optokens-0.1.91-linux-x86_64.tar.gz"
      sha256 "f15dafa195b4900b4b5bf2fb2fe5bbf921d6517c151d9fbf3567882699764ddb"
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
