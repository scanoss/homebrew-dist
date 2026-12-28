class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.23.0/earnie_0.23.0_darwin_arm64.tar.gz"
      sha256 "2a4b0480069c48798d375cbe552590c0e968f297a57c019bd0dbc7a7d2a6e7ee"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.23.0/earnie_0.23.0_darwin_amd64.tar.gz"
      sha256 "477120bf9360a621fc8633716107dc36aa687e1b7698f7dd86dfd15576fa912f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.23.0/earnie_0.23.0_linux_arm64.tar.gz"
      sha256 "b322a19b5699c945b3f9b23971e3a6f6d60c73f6ac15d2708f99c94e1061e533"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.23.0/earnie_0.23.0_linux_amd64.tar.gz"
      sha256 "a281746c00313b5abd9899e17f081e1cd8fff852f0f155e43bd0aff914f58dd9"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
