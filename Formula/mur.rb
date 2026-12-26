class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.115.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.115.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "bc9f8d27ff7b34fd2e130365c70cba2bc8a4cc2187fc4ec0365ed32b66cebf2d"
    end
  end

  def install
    # The preceding workflow step verifies this archive against the
    # canonical manifest before updating the formula.
    bin.install Dir["*"]
    bin.install_symlink "mur" => "murmur"
  end

  test do
    assert_match "mur 2", shell_output("#{bin}/mur --version")
  end
end
