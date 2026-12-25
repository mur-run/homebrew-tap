class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.114.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.114.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "779f8ff806513c14d46c428f513dc55d153975dac5f8bcbe1228f3b478bc0df2"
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
