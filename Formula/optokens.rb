class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.82"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.82/optokens-0.1.82-macos-universal.tar.gz"
    sha256 "5dc70bd34b5d04121b827f19fe8d73d6737ed35b0f657fb86ac26ca64b17b0c0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.82/optokens-0.1.82-linux-arm64.tar.gz"
      sha256 "8d8384f19e73c1937d70bafaa486ff735c4981ab54028af744a1d548f1f3a38e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.82/optokens-0.1.82-linux-x86_64.tar.gz"
      sha256 "147ee8c58a1467ac9e06f6ab2a131bf37725e4117a02aa6a3b2a9c6580908e3d"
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
