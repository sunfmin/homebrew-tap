class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.63"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.63/optokens-0.1.63-macos-universal.tar.gz"
    sha256 "d683259d83c50626a86a848dae768d828e9d9555f002f7ee533b8700680a5abe"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.63/optokens-0.1.63-linux-arm64.tar.gz"
      sha256 "e009303a268201ba84aa880694daa725368f58526229db2ddbe98ec8f5af1079"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.63/optokens-0.1.63-linux-x86_64.tar.gz"
      sha256 "02b4292036c162784a2fee3c04f72ee30447a49b90682a3982f743b70c52e515"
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
