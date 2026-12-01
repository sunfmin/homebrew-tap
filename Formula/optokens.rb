class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.31"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.31/optokens-0.1.31-macos-universal.tar.gz"
    sha256 "9040fe3ea9b116d7b2df9f3f0b919ad6a9c75538d1488d3d913e5b36c7e7e648"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.31/optokens-0.1.31-linux-arm64.tar.gz"
      sha256 "125043b736829220168eb67d6649fb232ac7013b9c8f660244a8435da2b4a831"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.31/optokens-0.1.31-linux-x86_64.tar.gz"
      sha256 "59cdacb8ccdd53521a1382a6aabb82b39d35382c262648bea8722b2adb706224"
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
