class Hunch < Formula
  desc "Save ideas from the terminal, as issues in a GitHub repo you choose"
  homepage "https://github.com/vmsh-mount/hunch"
  url "https://github.com/vmsh-mount/hunch/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "e31cd7ca7352a19a345ba9efb6a91425ca14d171725e5cdc6e7cf8f2d3b69064"
  license "MIT"

  uses_from_macos "curl"
  uses_from_macos "perl"

  def install
    bin.install "bin/hunch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hunch --version")
    ENV["XDG_CONFIG_HOME"] = testpath
    assert_match "no repo chosen yet", shell_output("#{bin}/hunch list 2>&1", 1)
  end
end
