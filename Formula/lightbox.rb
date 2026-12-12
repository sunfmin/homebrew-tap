class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.101"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.101/lightbox-0.1.101-macos-universal.tar.gz"
    sha256 "2843fd811edc7c4bb55c2511e77cd202e224145a514a504e2836fa0856b1c4fc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.101/lightbox-0.1.101-linux-arm64.tar.gz"
      sha256 "3da42afd8a472e23334fac8a0f05a3d53695ae8eefc0b726b4bb77de531f7225"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.101/lightbox-0.1.101-linux-x86_64.tar.gz"
      sha256 "cd44adf494a74c44794988637763126fd1d12441166ac8fcdae42e5600a43b82"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
