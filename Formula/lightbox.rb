class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.23"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.23/lightbox-0.1.23-macos-universal.tar.gz"
    sha256 "894e598efad7276579cf26fa34811c790286ffe6ca47fb30728dcc7d09dd4689"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.23/lightbox-0.1.23-linux-arm64.tar.gz"
      sha256 "f05f2059920ef75da6d6d54d5fdb7f6053bda9f797a52641748a31cd22a9cb0f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.23/lightbox-0.1.23-linux-x86_64.tar.gz"
      sha256 "d46ec5aa0df15eca2986d9a69a794deab4e929723dca287b63908e21fa02c819"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
