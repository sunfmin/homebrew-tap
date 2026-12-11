class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.77"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.77/graduate-0.1.77-macos-universal.tar.gz"
    sha256 "21f0f50ff7b575012a09c8fd610e304291d68a5633c9cde8804339a2bb8026a8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.77/graduate-0.1.77-linux-arm64.tar.gz"
      sha256 "aace5ac62858777edb1d6eb8f49ccd655bbef56d9abe27345097aab197941f32"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.77/graduate-0.1.77-linux-x86_64.tar.gz"
      sha256 "932b15cd9a4f977fd19c5454432c408f72d0b81a202db2f238e1dfbacec84857"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
