class Transcribe < Formula
  desc "Transcribe audio files in real time and print to standard output"
  homepage "https://github.com/kantacky/transcribe"
  url "https://github.com/kantacky/transcribe/releases/download/0.2.2/transcribe-0.2.2-macos-arm64.tar.gz"
  version "0.2.2"
  sha256 "34f400b680da407d9171ee5444a6fefdb4c649be6c1f8ad55a6ad7137104d2bf"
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
