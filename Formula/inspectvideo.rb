class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.9"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.9/inspectvideo-0.2.9-macos-arm64.tar.gz"
      sha256 "cb790088f615feb3b5d00fc9a3eea7cbbe3e547afedc712f464f819b244a0400"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.9/inspectvideo-0.2.9-macos-x86_64.tar.gz"
      sha256 "ae3c67eabe0ec9c0852ba02565ade1cb61e7654e3c713d67068facd781feafcc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.9/inspectvideo-0.2.9-linux-arm64.tar.gz"
      sha256 "6316a21b10aa09c1f96876df3e1214a368050dedc76387616cddb08592f4d067"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.9/inspectvideo-0.2.9-linux-x86_64.tar.gz"
      sha256 "ac20040534eabc30475d13c497d84938cfc537be6709fb3ac70268f8eeff07d0"
    end
  end

  def install
    bin.install "inspectvideo"
  end

  def caveats
    <<~EOS
      inspectvideo downloads no model weights: each must be in the Hugging
      Face cache before a Video is processed, fetched once (~11GB) with
      `hf download`. Get the Hugging Face CLI, then run
        brew install hf
        inspectvideo doctor
      doctor names the exact `hf download <repo> <file>` line of every
      model that is missing.
    EOS
  end

  test do
    assert_equal "inspectvideo #{version}", shell_output("#{bin}/inspectvideo --version").strip
  end
end
