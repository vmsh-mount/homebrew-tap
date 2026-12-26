class Hunch < Formula
  desc "Save ideas from the terminal, as issues in a GitHub repo you choose"
  homepage "https://github.com/vmsh-mount/hunch"
  url "https://github.com/vmsh-mount/hunch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a8832a1d729b3eaec86ed328c40bd4ec5a3a3d665a17e4d27d1ea9740f3e8753"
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
