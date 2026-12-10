class Aeo < Formula
  desc "GEO CLI for AI search engine visibility"
  homepage "https://github.com/aeolo-ai/aeo"
  version "2.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.0/aeo_darwin_arm64.tar.gz"
      sha256 "3386c2b0a5cd2fc009947a8801acaa619f566adb9ee8d075fab4a3f64029d793"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.0/aeo_darwin_amd64.tar.gz"
      sha256 "6fdddafe1ecfaf12110c2064828a0936a8066fbc8e114159bbbc12cfc3e6bbc3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.0/aeo_linux_arm64.tar.gz"
      sha256 "2ea0dd6ef54ab99929c7d6197920e7b125e303b14c5d5fd5fb65d1197a1ebbe7"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.0/aeo_linux_amd64.tar.gz"
      sha256 "641adb1d9c6c5b42b120d71987cb24de7df34aadbd64903e5dd6177b287f2a17"
    end
  end

  def install
    bin.install "aeo"
  end

  test do
    assert_match "aeo", shell_output("#{bin}/aeo --version")
  end
end
