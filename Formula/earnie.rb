class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.27.1/earnie_0.27.1_darwin_arm64.tar.gz"
      sha256 "02c7165173d9c7b7c89f168bf6cb659bbed22a9f2457cf4358926c209d627558"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.27.1/earnie_0.27.1_darwin_amd64.tar.gz"
      sha256 "d50234686e4eccfc8aa2edc110b24190df7e1e94261e44051f6f087b73fd4200"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.27.1/earnie_0.27.1_linux_arm64.tar.gz"
      sha256 "3de60c6bdfef9c7f1471837341a16a8dbf2f0d7cfcad200a0ac97587e8ff013a"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.27.1/earnie_0.27.1_linux_amd64.tar.gz"
      sha256 "3e9a08ee198ea89d4e634d9dfeceaa2d4601263c42b5e29efd8059a83907cb44"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
