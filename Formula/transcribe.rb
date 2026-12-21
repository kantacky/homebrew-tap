class Transcribe < Formula
  desc "Transcribe audio files in real time and print to standard output"
  homepage "https://github.com/kantacky/transcribe"
  url "https://github.com/kantacky/transcribe/releases/download/0.4.0/transcribe-0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "eed33afe4f5f82dc30254db5735aa8460326bfd5193ccfc84b3a6f7548dd73b4"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "transcribe"
  end

  test do
    assert_match "transcribe", shell_output("#{bin}/transcribe --help")
    assert_equal version.to_s, shell_output("#{bin}/transcribe --version").strip
  end
end
