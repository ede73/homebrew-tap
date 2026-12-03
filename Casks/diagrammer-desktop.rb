cask "diagrammer-desktop" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "f85f7808c775b51165b78247955a77e3c34e8245d67aecc43320dadbbf86c76b"

  url "https://github.com/ede73/diagrammer/releases/download/v#{version}/Diagrammer-#{version}-#{arch}.dmg"
  name "Diagrammer"
  desc "Native macOS multi-layout diagramming IDE powered by Rust FFI"
  homepage "https://github.com/ede73/diagrammer"

  depends_on arch: :arm64

  app "Diagrammer.app"

  zap trash: [
    "~/.diagrammer",
  ]
end
