cask "scanoss-code-compare" do
  version "0.14.1" # Updated by GitHub Actions
  sha256 "0fcb8736371125fa0db839c2d1e3fbbe1b9a94f5739065e5e789d31b8dd8cdf5" # Updated by GitHub Actions

  url "https://github.com/scanoss/scanoss.cc/releases/download/v#{version}/scanoss-cc-mac.zip"
  name "SCANOSS Code Compare"
  desc "GUI and CLI tool for quickly visualizing undeclared open source findings"
  homepage "https://github.com/scanoss/scanoss.cc"

  depends_on :macos
  container nested: "scanoss-cc-v#{version}.dmg"

  app "scanoss-cc.app", target: "SCANOSS Code Compare.app"
  command_wrapper "scanoss-cc", content: <<~BASH
    #!/bin/bash
    binary="#{appdir}/SCANOSS Code Compare.app/Contents/MacOS/scanoss-cc"
    case "$1" in
      -v|--version) exec "$binary" "$@" ;;
      ""|-*)
        for arg in "$@"; do
          if [[ "$arg" == "--scan-root" ]]; then
            exec "$binary" "$@"
          fi
        done
        exec "$binary" --scan-root "$PWD" "$@"
        ;;
      *) exec "$binary" "$@" ;;
    esac
  BASH

  zap trash: [
    "~/Library/Application Support/SCANOSS Code Compare",
    "~/Library/Preferences/com.wails.scanoss-cc.plist",
    "~/Library/Saved Application State/com.wails.scanoss-cc.savedState",
  ]
end
