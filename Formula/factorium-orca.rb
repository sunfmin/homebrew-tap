class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.31"

  disable! date: "2026-12-27", because: "its repository is archived"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.31/factorium-orca-0.1.31-macos-arm64.tar.gz"
    sha256 "0960b5a885e8b9a5a235a7750996fb32b420be4cde11b3f54453e827237070b8"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.31/factorium-orca-0.1.31-linux-arm64.tar.gz"
      sha256 "26bd687195e81db40eaf30ce6c79a0eb029af08eefbccde2deb0370af72b9a0e"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.31/factorium-orca-0.1.31-linux-x86_64.tar.gz"
      sha256 "5d9b117c52d2c76b684c73e1c01f35a889964b326a1715ccea2b93e93b401634"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
