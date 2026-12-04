class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.9"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.9/graduate-0.1.9-macos-universal.tar.gz"
    sha256 "e6c3ed1ce2b46600a19f2a1d9f73581d9d247f51f877581fbfa89137d3ba9377"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.9/graduate-0.1.9-linux-arm64.tar.gz"
      sha256 "81a3df60e86a558b983c411d606cc5638ef61ea152499decf579ac6bf5834143"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.9/graduate-0.1.9-linux-x86_64.tar.gz"
      sha256 "3d836a7c9318dbb78ef1926e4570363500c66dd3abd5bed06526c0ee2b1d687b"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
