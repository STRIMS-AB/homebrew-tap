# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.5.0: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.0/bbrun-1.5.0-macos-arm64.tar.gz"
      sha256 "b558af7f3b03fba41fdb24d5ae4d925fa8e2afc8b288b97c8ddbd214018a8077"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.0/bbrun-1.5.0-macos-x64.tar.gz"
      sha256 "519582b85e8a52fd7c34b0b72f786e580fba590579e4677d47cbd7a31edc2c0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.0/bbrun-1.5.0-linux-arm64.tar.gz"
      sha256 "f296deb7f858c7327f164dbd0f3d8e8a721cadd79ad80203d4d9593a7837e339"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.5.0/bbrun-1.5.0-linux-x64.tar.gz"
      sha256 "60c692c8b4fbc8c7b820248dbb59b77a0a5930329573c0973d52e4723b50c6df"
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
