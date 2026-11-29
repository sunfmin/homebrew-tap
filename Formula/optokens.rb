class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.26"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.26/optokens-0.1.26-macos-universal.tar.gz"
    sha256 "b7f6fb4fbea1da9b8ca3d05d6ab6233bc45e5348a7cad0cebac12d8f9d165650"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.26/optokens-0.1.26-linux-arm64.tar.gz"
      sha256 "0678f839389c00a968dcfad475b7953072e058a6cb0668d7aca1d74d9105d0ae"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.26/optokens-0.1.26-linux-x86_64.tar.gz"
      sha256 "0aa1fff69229aceb9dd423b14d0b7c61a8ab08bd86dd70968b6ea572d0933872"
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
