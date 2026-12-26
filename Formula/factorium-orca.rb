class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.30"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.30/factorium-orca-0.1.30-macos-arm64.tar.gz"
    sha256 "340740a14d92e074a8582315afc6d76ac6932da0ba668c22062867382b98cf46"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.30/factorium-orca-0.1.30-linux-arm64.tar.gz"
      sha256 "10240c126ce0027c5729ad6bf6adf098cf4a3d75e634dcf2a8493d61b4be3945"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.30/factorium-orca-0.1.30-linux-x86_64.tar.gz"
      sha256 "6a16bc0fc228483617c94254c948603c9dc6c422d95158ba88640b51feae3161"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
