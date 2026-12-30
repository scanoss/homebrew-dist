class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.31.0/earnie_0.31.0_darwin_arm64.tar.gz"
      sha256 "a559e9ee24d9ccc65e3b7442f544253ba8ce659862df5bae6d90115fb5ee4a9f"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.31.0/earnie_0.31.0_darwin_amd64.tar.gz"
      sha256 "852b33917566f4e0b17438295d472bc1cfa6f70425c80d9066d2dbdc8e97fdc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.31.0/earnie_0.31.0_linux_arm64.tar.gz"
      sha256 "dc4aa113d72a60322b259657d053aca9e3a6ab64b1dbf1c2d463c07b24c73e4b"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.31.0/earnie_0.31.0_linux_amd64.tar.gz"
      sha256 "e5cedc4a44e1578c1265dd5c3c80c392ddd28be425be27edc7986987b004db4e"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
