class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.84"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.84/optokens-0.1.84-macos-universal.tar.gz"
    sha256 "13a8c6812bd090b20c8da9a3a7dba02dbce02849ed3d98455b773dfa4c371e0c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.84/optokens-0.1.84-linux-arm64.tar.gz"
      sha256 "53dff11364556d1e55aa756d0fcb2dae011f4b61821356aac65c14e7d271572a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.84/optokens-0.1.84-linux-x86_64.tar.gz"
      sha256 "cf2797b6a1a091a88d738dd25ebfbdc7557c91d0dc2d7ed263f2ec296389dc30"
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
