class DiagrammerCli < Formula
  desc "Pure-Rust multi-layout diagramming language CLI"
  homepage "https://github.com/ede73/diagrammer"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ede73/diagrammer/releases/download/v0.1.0/diagrammer-cli-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "0707eb97e550e8e84da86cae53403627b66c4cb3c97e094233f09eb29f9ad069"
    end
  end

  def install
    bin.install "diagrammer"
  end

  test do
    output = pipe_output("#{bin}/diagrammer dot", "a > b\n")
    assert_match "a->b;", output
  end
end
