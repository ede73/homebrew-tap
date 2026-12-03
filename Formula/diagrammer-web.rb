class DiagrammerWeb < Formula
  desc "Standalone offline Rust+WASM Diagrammer web app (opens directly in your browser)"
  homepage "https://github.com/ede73/diagrammer"
  url "https://github.com/ede73/diagrammer/releases/download/v0.1.0/diagrammer-web-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "8777edd32aeba654b17d2a4bbf1210c48bf14f9d771fcb946220d33d0e566fa9"
  license "MIT"

  def install
    pkgshare.install "diagrammer.html"
    (bin/"diagrammer-web").write <<~SH
      #!/usr/bin/env bash
      set -euo pipefail
      HTML="#{pkgshare}/diagrammer.html"
      if command -v open >/dev/null 2>&1; then
        exec open "$HTML"
      elif command -v xdg-open >/dev/null 2>&1; then
        exec xdg-open "$HTML"
      else
        printf 'Open in your browser: file://%s\n' "$HTML"
      fi
    SH
  end

  def caveats
    <<~EOS
      Run `diagrammer-web` to open the offline WASM app directly in your default browser.
      Standalone file path: #{pkgshare}/diagrammer.html
    EOS
  end

  test do
    assert_predicate pkgshare/"diagrammer.html", :exist?
    assert_predicate bin/"diagrammer-web", :executable?
  end
end
