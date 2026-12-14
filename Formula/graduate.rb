class Graduate < Formula
  # audience: agent
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.93"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.93/graduate-0.1.93-macos-universal.tar.gz"
    sha256 "b12f6f116a406312aaa94d2c0e780a4866d06516bb23e07e3da6557cf02936c0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.93/graduate-0.1.93-linux-arm64.tar.gz"
      sha256 "124748ba4df3593877e4752674d17a2f72f3d6c108f22e1d15c204d42a3aaa88"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.93/graduate-0.1.93-linux-x86_64.tar.gz"
      sha256 "139a7a60acc77b0c7f4b16a19f2d0d02ab007c5cc74728477e7d690f6633f2b7"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
