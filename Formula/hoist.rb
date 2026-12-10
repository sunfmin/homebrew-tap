class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.71"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.71/hoist-0.1.71-macos-universal.tar.gz"
    sha256 "78e55b7964bf579e779cb3f4d96222b8ff545915b043e45023b41cffdd4de458"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.71/hoist-0.1.71-linux-arm64.tar.gz"
      sha256 "0cce13e328cef0ecc0d723cbf39ffb37f2f1e37212a3a8fd96fef784da15e7a1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.71/hoist-0.1.71-linux-x86_64.tar.gz"
      sha256 "75865de75090d9ab8e2ab3b5e0a12da8ce07120ff628d75a17f05204f39c857f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
