class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.15.0/earnie_0.15.0_darwin_arm64.tar.gz"
      sha256 "1d7577935493652c04cd5f86bccc563945be5a6876c198f0c0885c4b3ff553fe"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.15.0/earnie_0.15.0_darwin_amd64.tar.gz"
      sha256 "c0567b2acf2a77fc396404c1a271242ebf75eac028a9e124068230de6acfb0fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.15.0/earnie_0.15.0_linux_arm64.tar.gz"
      sha256 "3650b285dccbae2198b52606cb0e57dbac5b382e86878fe984842e94c79615af"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.15.0/earnie_0.15.0_linux_amd64.tar.gz"
      sha256 "d4417b10896353828ea4a7a2f8dcbcf4f86e8d516af35980eb3caa1093acc3cc"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
