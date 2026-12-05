class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.1"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.1/lightbox-0.1.1-macos-universal.tar.gz"
    sha256 "903fc5b18d590cbfacb80b222a7683bafd39763f77e1f0507ef92cc13ca3f05e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.1/lightbox-0.1.1-linux-arm64.tar.gz"
      sha256 "745169912d58d19d2a657e87d3132cab84cf38384be898bec323e72453460c47"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.1/lightbox-0.1.1-linux-x86_64.tar.gz"
      sha256 "27a9d16369e2990171307da8ff28ff79b847bd0685e20cc2623e30f2e35fd023"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
