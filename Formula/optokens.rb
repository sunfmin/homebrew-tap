class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.29"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.29/optokens-0.1.29-macos-universal.tar.gz"
    sha256 "5ccb87f20c92495553588b04035a800f2af0dfe230216fa9293bc04c7e819d76"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.29/optokens-0.1.29-linux-arm64.tar.gz"
      sha256 "85154e9a8a04d02067193532d0f98a7669fc6f62a71081171aedb4abc15c36a7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.29/optokens-0.1.29-linux-x86_64.tar.gz"
      sha256 "dced1b8536cb9f8c11033439aeb6f0d970afc9a6abfdc0d812694887a1a683a0"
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
