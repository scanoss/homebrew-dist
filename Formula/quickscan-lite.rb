class QuickscanLite < Formula
  desc "Macos UI client for osskb.org"
  homepage "https://github.com/scanoss/quickscan"
  url "https://github.com/scanoss/quickscan/releases/download/v1.2.4/quickscan-lite-macoss-1.2.4.tar.gz"
  sha256 "e04bb8bad27473c34cbfdbc091b1e043cef759736a74e82f54e5393e3a0fae6a"

  disable! date: "2026-12-20", because: "requires an upstream archive that is no longer publicly downloadable"

  depends_on :macos

  def install
    bin.install "quickscan-lite-macoss"
  end

  test do
    assert_predicate bin/"quickscan-lite-macoss", :executable?
    assert_match "Mach-O", shell_output("/usr/bin/file -b #{bin}/quickscan-lite-macoss")
  end
end
