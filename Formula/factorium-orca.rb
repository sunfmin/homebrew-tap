class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.22"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.22/factorium-orca-0.1.22-macos-arm64.tar.gz"
    sha256 "67b3ed893593270b2fc35025db503a1211d17b06473a71bd588b72d799dd4a31"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.22/factorium-orca-0.1.22-linux-arm64.tar.gz"
      sha256 "22f5bfe9d603add57716f003ce6db5b78eacfb5fbcb60c37304792887d133487"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.22/factorium-orca-0.1.22-linux-x86_64.tar.gz"
      sha256 "4fca340f21773a334ae443e883779cb124571c9b5e52d2fd2a0dafb15a73bbd9"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
