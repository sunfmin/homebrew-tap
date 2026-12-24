class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.25"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.25/factorium-orca-0.1.25-macos-arm64.tar.gz"
    sha256 "4f4123d8b38519cae24594ca21d19ee9c6cbf2fb4f565042be3680878d4f285e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.25/factorium-orca-0.1.25-linux-arm64.tar.gz"
      sha256 "9cf69a5a8c91d71ebf945b35d497afdbe46b36ddf5044c92daacdccc59d394bd"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.25/factorium-orca-0.1.25-linux-x86_64.tar.gz"
      sha256 "ec728cbf1ea54f696e83dd442016cb9024496da460ad1aabd404de59c14446b2"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
