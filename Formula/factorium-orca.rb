class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.21"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.21/factorium-orca-0.1.21-macos-arm64.tar.gz"
    sha256 "59d0b7a7a596c781aa44e60bb502c1c26c77d88e3c4fffded61b028f9a0138a2"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.21/factorium-orca-0.1.21-linux-arm64.tar.gz"
      sha256 "827d6139f03e50f4042614ac455b18e3593acd2ed76ce504ef40f111b034c19d"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.21/factorium-orca-0.1.21-linux-x86_64.tar.gz"
      sha256 "7a2fe507b01410357941b77a16ec8ece7c25e9b1e62e7106a09ff9d1fe76ed4c"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
