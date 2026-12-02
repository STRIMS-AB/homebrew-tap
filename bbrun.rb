# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.1.0: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.1.0/bbrun-1.1.0-macos-arm64.tar.gz"
      sha256 "b7a84669cf19da373b66a1f653307619b32d469e12a2aedc2815a435180f6bac"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.1.0/bbrun-1.1.0-macos-x64.tar.gz"
      sha256 "57980f6a98147cf65ee4242cf988b24ab79ee7a2457fbe49dd486a0e1c390f5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.1.0/bbrun-1.1.0-linux-arm64.tar.gz"
      sha256 "9f5de96aee375bf5c71535ca6b9820d7edd19b4ea872e454b4e987567bb71303"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.1.0/bbrun-1.1.0-linux-x64.tar.gz"
      sha256 "3783ee85f5e7ee12e59d5bd4637e0af026756e4dde72c6099301faa0ba1fccd3"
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
