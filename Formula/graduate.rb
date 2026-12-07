class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.45"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.45/graduate-0.1.45-macos-universal.tar.gz"
    sha256 "ad9e9aadd1fedd2dd07131c92a14ffdbdcaeb53008ef4db43ab3b92608f387fe"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.45/graduate-0.1.45-linux-arm64.tar.gz"
      sha256 "f62e44a4c5cd7907c5eea7bd2d167f0e11b170e784f91bea632a21832910fcda"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.45/graduate-0.1.45-linux-x86_64.tar.gz"
      sha256 "84dcadd3b809d7e79c6b82c817c542ad06355a2b4253caf6a4ee134a51809c02"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
