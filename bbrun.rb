# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.6.0: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.6.0/bbrun-1.6.0-macos-arm64.tar.gz"
      sha256 "c15bdcc94625d84a22290079199b4fcd075e63cc6806a33e8243f3d6614621ce"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.6.0/bbrun-1.6.0-macos-x64.tar.gz"
      sha256 "978cf95f3763cef400106286e828ffafc1fb9a11755957fa846e0d92d1b7f811"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.6.0/bbrun-1.6.0-linux-arm64.tar.gz"
      sha256 "451f9d57bebbf14828e7a7e619936ed0924212a6cd7786503a8a594bc51d9ad3"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.6.0/bbrun-1.6.0-linux-x64.tar.gz"
      sha256 "f2c0cb9aa03aad09078e17c2cc63ef0116471de30ef65066955fc0a16d3df037"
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
