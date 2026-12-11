class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.122"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.122/optokens-0.1.122-macos-universal.tar.gz"
    sha256 "378f7ea267416759148e3d4fca7479a16242605bded6a140c903527529366670"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.122/optokens-0.1.122-linux-arm64.tar.gz"
      sha256 "4b1fe631d40c151ace672a84663a54512884d8fb6a1d7b4d972aa25a389aa19d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.122/optokens-0.1.122-linux-x86_64.tar.gz"
      sha256 "b62768d3c8a7c3b17b1b5d25051144637d7ca5eb80f99fd4747401551e1992c2"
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
