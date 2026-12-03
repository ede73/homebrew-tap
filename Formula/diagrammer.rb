class Diagrammer < Formula
  desc "Diagrammer suite (CLI + standalone offline WASM web app)"
  homepage "https://github.com/ede73/diagrammer"
  url "https://github.com/ede73/diagrammer/releases/download/v0.1.0/diagrammer-web-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "8777edd32aeba654b17d2a4bbf1210c48bf14f9d771fcb946220d33d0e566fa9"
  license "MIT"

  depends_on "ede73/tap/diagrammer-cli"
  depends_on "ede73/tap/diagrammer-web"

  def install
    (share/"diagrammer").mkpath
    (share/"diagrammer/README.txt").write <<~TXT
      Diagrammer meta-package (installs diagrammer-cli + diagrammer-web).
      For the native macOS desktop app, run:
        brew install --cask ede73/tap/diagrammer-desktop
    TXT
  end

  test do
    assert_predicate Formula["ede73/tap/diagrammer-cli"].opt_bin/"diagrammer", :executable?
    assert_predicate Formula["ede73/tap/diagrammer-web"].opt_bin/"diagrammer-web", :executable?
  end
end
