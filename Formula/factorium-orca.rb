class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.29"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.29/factorium-orca-0.1.29-macos-arm64.tar.gz"
    sha256 "28b1f8aa8a3a7483fb222a45d0b9292e7ed10393e7c957cdfe4f4ef065a506ce"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.29/factorium-orca-0.1.29-linux-arm64.tar.gz"
      sha256 "608b75e079fed1c7f9c99b262dd2a0650bf4aac4cead472e24238a38b26063e2"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.29/factorium-orca-0.1.29-linux-x86_64.tar.gz"
      sha256 "be8d55dfe72edc877be4351aeb3260bbeeaf4d1752aa9dd1be47f9db1c5014df"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
