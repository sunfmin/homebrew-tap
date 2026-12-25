class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.28"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.28/factorium-orca-0.1.28-macos-arm64.tar.gz"
    sha256 "c98258c519a61b08fad1c941353a6b0ec6278fee819439a9e01fa0542d5ecd57"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.28/factorium-orca-0.1.28-linux-arm64.tar.gz"
      sha256 "1ee70c424b85e02e88acae260d525a4ea8c12a9d7eeafde35ff22fb74b39f620"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.28/factorium-orca-0.1.28-linux-x86_64.tar.gz"
      sha256 "7e387720bdfc8fe41506054db59c8d0bec686ea097fb36ae260c8d451599ce9e"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
