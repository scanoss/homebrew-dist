class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.0/earnie_0.29.0_darwin_arm64.tar.gz"
      sha256 "132bebe4c7c5f2af23e0b03efe4698849aed5af60178248722215e95639aa273"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.0/earnie_0.29.0_darwin_amd64.tar.gz"
      sha256 "1d0b99fdddda9653ae989f9d472b3de2a3570e4b0d35fe21f3ba2f8b29559311"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.0/earnie_0.29.0_linux_arm64.tar.gz"
      sha256 "5dc463ef301d0f323e92cf97c2a81721d9905aa29aa3ddc7a79d49f9d8542ff4"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.0/earnie_0.29.0_linux_amd64.tar.gz"
      sha256 "7938252c485a99e343c9d45e8a23383ef5c0957d8a1c9ec26dc738789db17757"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
