class Transcribe < Formula
  desc "Transcribe audio files in real time and print to standard output"
  homepage "https://github.com/kantacky/transcribe"
  url "https://github.com/kantacky/transcribe/releases/download/0.3.0/transcribe-0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "c1d9d014d0222ad47eb6ca49d22ba189f4ad5b78940183c71bb6c44c0e11bfa1"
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
