class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.7/earnie_0.19.7_darwin_arm64.tar.gz"
      sha256 "8ac73d4679383a487ab57c380aaa50f38ccea46c97b03ccbeaa81d90b5ce154a"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.7/earnie_0.19.7_darwin_amd64.tar.gz"
      sha256 "5c570d12dd09ac211ff50aaa7587fa7bc3689283a175acf71fd8454d5ef99d72"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.7/earnie_0.19.7_linux_arm64.tar.gz"
      sha256 "54ffa6b96866986799652d95f1136e219c0c9dc0dd47763f1f31d8edf0232a8e"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.7/earnie_0.19.7_linux_amd64.tar.gz"
      sha256 "7b136c3de259f7b11585b4de94be29ce084e1b1e4474361d8505662af5ff3869"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
