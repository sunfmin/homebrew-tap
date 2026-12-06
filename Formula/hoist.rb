class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.24"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.24/hoist-0.1.24-macos-universal.tar.gz"
    sha256 "616e93a97df9f05771488395708ea21927ad3e51ed5b5a1de40191844976ca1e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.24/hoist-0.1.24-linux-arm64.tar.gz"
      sha256 "97dc12ba528a9bcd1714299fce7b7891e0e16e26fcc265e59fbccefc61758a79"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.24/hoist-0.1.24-linux-x86_64.tar.gz"
      sha256 "0ac14feafadcaff63770ff434a29dd833bce8be9690850c61b8534e125c74a98"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
