# bbrun: scripts that call services as black boxes. https://bbrun.org
# Written by dist/formula.sh of STRIMS-AB/bbrun for the release v1.2.0: do not edit.
class Bbrun < Formula
  desc "Scripting language for calling services: test scenarios and orchestration"
  homepage "https://bbrun.org"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.2.0/bbrun-1.2.0-macos-arm64.tar.gz"
      sha256 "670dd7d3897616ddb66f7c2f8ea987de25a13f0465a7092fdd805c78ca38c150"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.2.0/bbrun-1.2.0-macos-x64.tar.gz"
      sha256 "545c3e19846533a669c9cbff63e256aba8ebf2b121779ed2342021d9c586b313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.2.0/bbrun-1.2.0-linux-arm64.tar.gz"
      sha256 "64097ed3c90f4171e8d452fd18fe22735c7419f65d2df72cd7246aac557038c7"
    end
    on_intel do
      url "https://github.com/STRIMS-AB/bbrun/releases/download/v1.2.0/bbrun-1.2.0-linux-x64.tar.gz"
      sha256 "22b6af768607736be791bac9219be49030aab5233dae3f052e07ef56e0490726"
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
