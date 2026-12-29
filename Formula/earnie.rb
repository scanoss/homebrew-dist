class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.1/earnie_0.26.1_darwin_arm64.tar.gz"
      sha256 "c782cd8b03a5e8f479b2a558a506c8be45335ace797ed69101f580cfa816d85b"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.1/earnie_0.26.1_darwin_amd64.tar.gz"
      sha256 "2f19f40e9c4ce4d7d84098c329d5c2f26a1b18cdecc7d4c1b3e83ec26208ffd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.1/earnie_0.26.1_linux_arm64.tar.gz"
      sha256 "5d10cea50a7e8e928d1957e6da62393d7c06e90fe3d9a4bbe26e72351f0ef99f"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.1/earnie_0.26.1_linux_amd64.tar.gz"
      sha256 "0dbdf4467a0b621e29c02493af29a03c18190a8330c567c870c863a94a0d155b"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
