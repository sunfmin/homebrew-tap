class Slimfit < Formula
  # audience: agent
  # agent-when: Use when keeping code small or tests few and fast, speeding up a slow gate, or when `slimfit check` fails.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.264"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.264/slimfit-0.1.264-macos-universal.tar.gz"
    sha256 "56fbb0ff1534034022bf2b0c05717c7bcaa72540a520ab39101bf0f3141bcff3"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.264/slimfit-0.1.264-linux-arm64.tar.gz"
      sha256 "18c218a26764ca60d1d8909ed066c00075e282d4ffc482f0d4d52e25089a3d75"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.264/slimfit-0.1.264-linux-x86_64.tar.gz"
      sha256 "cf0c92653dfdcfe44d6b588f078fe53bb7127cba71dde37f5355b3bdeecc40ce"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
