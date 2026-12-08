class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.61/hoist-0.1.61-macos-universal.tar.gz"
    sha256 "1e3e53c2a005e65ce6b1b528b00557edbd9c6e7f098691bc8ea9204c27f3a9c5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.61/hoist-0.1.61-linux-arm64.tar.gz"
      sha256 "1294cb1f9513a2f049538cacbbe5a193402e6c63ea5ff706a85d3bbc9de6bb7f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.61/hoist-0.1.61-linux-x86_64.tar.gz"
      sha256 "bff38675de61e359046505df6e45b087c25f6fd6663e42d3745f48a0ddc01e1d"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
