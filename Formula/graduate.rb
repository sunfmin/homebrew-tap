class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.78"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.78/graduate-0.1.78-macos-universal.tar.gz"
    sha256 "cf76cf05d5df3ad741bc7e0037f9ecae6f81fbbd581007aaa22e537e7c1445b8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.78/graduate-0.1.78-linux-arm64.tar.gz"
      sha256 "4f77900ae3e05b85d785ee4218556c6be98e2b98bb0b4490891567f109064241"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.78/graduate-0.1.78-linux-x86_64.tar.gz"
      sha256 "fb34fff5eefcb8c819efebca34c2fcc7158a13de7ac8c803075f38de8f05b344"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
