class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.107.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.107.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "f87ae3e6c1228707ffbd82e424fc9a2909938c8e4a42213b6f7b098fb684d3e8"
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
