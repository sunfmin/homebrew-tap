class Slimfit < Formula
  # audience: agent
  # agent-when: Use when keeping code small or tests few and fast, speeding up a slow gate, or when `slimfit check` fails.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.263"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.263/slimfit-0.1.263-macos-universal.tar.gz"
    sha256 "4b8f55f37aaedf2f148f44300646bf145eded4bf7c537c958d6163444bdd7c2d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.263/slimfit-0.1.263-linux-arm64.tar.gz"
      sha256 "cce5662f80c534bb272f3d8b46bccc2094d3618481ff32a21cc0358013bea509"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.263/slimfit-0.1.263-linux-x86_64.tar.gz"
      sha256 "c8c69b2466786f0945e652f3dce55e54a469965853389249842572689e7dcf6f"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
