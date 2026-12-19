class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.134"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.134/frictionfit-0.1.134-macos-universal.tar.gz"
    sha256 "c92bbe6ecd526b430fbc7115058708a1cd440e531589a4c5c1621f8825bf4a07"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.134/frictionfit-0.1.134-linux-arm64.tar.gz"
      sha256 "3a58296ac2ce696be21d0e47c716358ed937ea4c57fbfe339e7b3122eb35dca7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.134/frictionfit-0.1.134-linux-x86_64.tar.gz"
      sha256 "7a7c7db6b33ef1b96eb94483f820053e40398e50398029e739f315727b7c3b75"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
