class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.27"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.27/factorium-orca-0.1.27-macos-arm64.tar.gz"
    sha256 "bb1ea8abcd97cd85fba76323b95b10d49fd1242a69efce935257f45596104a63"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.27/factorium-orca-0.1.27-linux-arm64.tar.gz"
      sha256 "f3caff838849f499adaa040ddde57c85204972425f2d67f7858230052b95c3c3"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.27/factorium-orca-0.1.27-linux-x86_64.tar.gz"
      sha256 "c385c23a66226a736ab82d8c9f05675cc7ac650a01537c27d72eff3cde5dfb0a"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
