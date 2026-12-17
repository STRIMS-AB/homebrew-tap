# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.5.1: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.1/bbrun-1.5.1-macos-arm64.tar.gz"
      sha256 "198106fdd8b5c1145170681f8b3cad7f1c620bba79f4d24d67fd48499c0d5cb8"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.1/bbrun-1.5.1-macos-x64.tar.gz"
      sha256 "e44a7dc37040a5398ec36696efc5f267854223cd72e0259b5da19225384cdb3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.1/bbrun-1.5.1-linux-arm64.tar.gz"
      sha256 "e6c2febaa08b10aff6ef10d691b321e53d6c5fd9996651e2b02e66d46fb66190"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.1/bbrun-1.5.1-linux-x64.tar.gz"
      sha256 "6a5a05032ec32f50df64e6aa30894d08c2a46578f5a854fe0616ddf677dc3d82"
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
