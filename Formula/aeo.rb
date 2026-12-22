class Aeo < Formula
  desc "GEO CLI for AI search engine visibility"
  homepage "https://github.com/aeolo-ai/aeo"
  version "3.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.1/aeo_darwin_arm64.tar.gz"
      sha256 "344b584168d66d162fc0370edc1ce79b5df2e47c1abb1987efebd03c3c62449a"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.1/aeo_darwin_amd64.tar.gz"
      sha256 "9a398b0abdc87d517b7b38fd48e9d2ad677d0e1d972a4a996a00a45de0d904f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.1/aeo_linux_arm64.tar.gz"
      sha256 "851d497d59b51ca0ee2259f8a73a6017800789d484f50085ede2e4a95e18604b"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.1/aeo_linux_amd64.tar.gz"
      sha256 "87b283eff92b02a7e7e1e26dfe4731e48d31821874fb4f91c02b70875938f360"
    end
  end

  def install
    bin.install "aeo"
  end

  test do
    assert_match "aeo", shell_output("#{bin}/aeo --version")
  end
end
