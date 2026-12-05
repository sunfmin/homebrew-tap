class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.55"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.55/optokens-0.1.55-macos-universal.tar.gz"
    sha256 "98bfd72cb48e82aa69818a35a19f11a634b4d50611bdeca167770773e6c058de"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.55/optokens-0.1.55-linux-arm64.tar.gz"
      sha256 "c95d6a8b02b74e1e93dde87fd205725fb2cd8976d66f1f20418ff0bad77bce68"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.55/optokens-0.1.55-linux-x86_64.tar.gz"
      sha256 "e7b369f371f081c6cfd6731dfe5deabf53015becf2de627f83e938afe6da3669"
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
