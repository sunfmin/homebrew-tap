class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.116"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.116/optokens-0.1.116-macos-universal.tar.gz"
    sha256 "69261e20bd7c8122c1553068faff18e471a3ea43ac795ae25606d83539bf617a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.116/optokens-0.1.116-linux-arm64.tar.gz"
      sha256 "5524bc1c09f01e5397f06501f7676229181c70d2b8f75cc0bdd7f06ef1045481"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.116/optokens-0.1.116-linux-x86_64.tar.gz"
      sha256 "2a922d770c8fd3000fa8d9bb24b1c2f475f405fb9aab199a29b6dfe10de56be2"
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
