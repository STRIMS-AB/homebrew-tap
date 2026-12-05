# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.4.0: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.4.0/bbrun-1.4.0-macos-arm64.tar.gz"
      sha256 "c925053b56ca196ffe1ea4b7bfd151bc119d2fc04f99411e006cede322f6bdc3"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.4.0/bbrun-1.4.0-macos-x64.tar.gz"
      sha256 "e202cb001ab2d848f336886ba6857061b9b7c2e3d2202e786a921f679a8036c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.4.0/bbrun-1.4.0-linux-arm64.tar.gz"
      sha256 "8a802bf44e5456a3944592f9f916eb96a9712594f179f3e062fb9566752ff1be"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.4.0/bbrun-1.4.0-linux-x64.tar.gz"
      sha256 "488e84ae1a541d758d4a04301be89b41b8ed20789e5b6948b250fd3c8e75643e"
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
