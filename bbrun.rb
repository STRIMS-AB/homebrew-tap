# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.3.0: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.3.0/bbrun-1.3.0-macos-arm64.tar.gz"
      sha256 "e7cd455516fcd47122ccdfe157b3aed4e3612b8f2af1dd3c3acad83a040f52f5"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.3.0/bbrun-1.3.0-macos-x64.tar.gz"
      sha256 "be5d5ef7e91395f6e9c01be7f61df8d92d68e79106c4d7a1bbb0cd8941dad1bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.3.0/bbrun-1.3.0-linux-arm64.tar.gz"
      sha256 "bcf03295da38419f7a93cd72f9d3d6ab9ff9b5f48a5deb836b7d38dffbef303b"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.3.0/bbrun-1.3.0-linux-x64.tar.gz"
      sha256 "c1934ec3ea1cf74444e239ddd3b7db5a86f3d6bd3ce8ef090864dac0a31e39a0"
    end
  end

  def install
    # The executable and, beside it, bbrun's jars: a project that adds libraries runs on Java with them
    libexec.install "bbrun", "lib"
    bin.install_symlink libexec/"bbrun"
  end

  test do
    assert_match "bbrun #{version}", shell_output("#{bin}/bbrun --version")
  end
end
