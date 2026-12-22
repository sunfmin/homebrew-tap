class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  version "0.1.24"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.24/factorium-orca-0.1.24-macos-arm64.tar.gz"
    sha256 "80d7ee951af641aa9cf7832dfd65b63659ecda9d810988078f680a32f96fc10c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.24/factorium-orca-0.1.24-linux-arm64.tar.gz"
      sha256 "891cd2b13441b74cdf601841f1832f7e037ecf64f9c131ee3d7d3e96f21e1c0f"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-orca/releases/download/v0.1.24/factorium-orca-0.1.24-linux-x86_64.tar.gz"
      sha256 "4eaf49adfc909290ae6240cc64510cf8a9f47a71d6e496db8daee36ddadb1625"
    end
  end

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
