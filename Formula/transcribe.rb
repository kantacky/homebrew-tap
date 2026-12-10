class Transcribe < Formula
  desc "Transcribe audio files in real time and print to standard output"
  homepage "https://github.com/kantacky/transcribe"
  url "https://github.com/kantacky/transcribe/releases/download/0.2.1/transcribe-0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "dc39e0df142085f77da5e5cbc22a475d508640d29d511b273f10f6a9edcb73ca"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "transcribe"
  end

  test do
    assert_match "transcribe", shell_output("#{bin}/transcribe --help")
  end
end
