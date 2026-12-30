class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.0/earnie_0.30.0_darwin_arm64.tar.gz"
      sha256 "f16adff8ae176b8ae9a9c54c362f2b788b906566173a13ce9ba364363b1590b9"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.0/earnie_0.30.0_darwin_amd64.tar.gz"
      sha256 "d19653c1a47ca7b2d6e57566011f759e5779656cdc706395d5aa0391a39677d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.0/earnie_0.30.0_linux_arm64.tar.gz"
      sha256 "1c3a849b7ebdfbb1d48b7dffaf535b3dbc47077a9e8ae7389fccb7dedfe59494"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.0/earnie_0.30.0_linux_amd64.tar.gz"
      sha256 "3130f5bb0aa83690f80c96c53d9b7fc1c2743d5c2f4c567e0a96a0bf9acfc09e"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
