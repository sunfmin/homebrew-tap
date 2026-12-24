class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.26"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.26/factorium-orca-0.1.26-macos-arm64.tar.gz"
    sha256 "86b91fc959435b70abdd12ce0f38a2a7d38d5dd422367a0552d0727f4c2151ae"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.26/factorium-orca-0.1.26-linux-arm64.tar.gz"
      sha256 "eeda3d9daf8a57dee911a1775eaf68c4ec02fbdabe3f458146ec19221b584e59"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.26/factorium-orca-0.1.26-linux-x86_64.tar.gz"
      sha256 "e120e5879627b9eb4dc8b39440ce3b0ad3eee0fe8a283e5ef068d6f707bd6c93"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
