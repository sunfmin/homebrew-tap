class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.23"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.23/factorium-orca-0.1.23-macos-arm64.tar.gz"
    sha256 "a284e808153e595fdb0daa43328fe28333143590593bc8567c77503ba922bc0d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.23/factorium-orca-0.1.23-linux-arm64.tar.gz"
      sha256 "069ec478105c384a9310e6900fc57345b1f9a85b1e3f248b7b19f1f003b58247"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.23/factorium-orca-0.1.23-linux-x86_64.tar.gz"
      sha256 "2d358225227e45ed5755ce1aa3c4fe98a243f1739b654b1e241e5b0e25ce4c35"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
