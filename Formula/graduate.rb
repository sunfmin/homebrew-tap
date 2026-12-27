class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo is being taken to production: pin it, list what it does with evidence, account for each item in the product.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.122"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.122/graduate-0.1.122-macos-universal.tar.gz"
    sha256 "26f1eca9127ac64f606ac4b8c0669677655ac9afd893a6ecfde09d7299865f3d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.122/graduate-0.1.122-linux-arm64.tar.gz"
      sha256 "84f9b5a6031d96c3603a2a3664aebf2717cdea8dc15d6145baef0bf36fd7c86f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.122/graduate-0.1.122-linux-x86_64.tar.gz"
      sha256 "e4b71b52d8c6e350f7dbb5d3a074a48d976325b75b50051e6ddcc9ee3f66ecf0"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
