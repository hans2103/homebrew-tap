class Linkrot < Formula
  desc "Find dead links on a website from the command-line"
  homepage "https://github.com/hans2103/linkrot"
  license "MIT"

  depends_on "lychee"

  on_macos do
    on_arm do
      url "https://github.com/hans2103/linkrot/releases/download/v0.3.1/linkrot-darwin-arm64"
      sha256 "e8db51d66bd00b413f2c76bcb8fcc4b34d98dcfac099150507b9cc3a5ccff55e"
    end
    on_intel do
      url "https://github.com/hans2103/linkrot/releases/download/v0.3.1/linkrot-darwin-x64"
      sha256 "3aa3b6d3bfecbac4055ef0ce41fd805e047bfa221c5a8c3184adfea9c8d17e89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hans2103/linkrot/releases/download/v0.3.1/linkrot-linux-x64"
      sha256 "b5546a7441a703e76d9ede17e0a28e1b2a43be9c6e56cfac419de480434ee701"
    end
  end

  def install
    bin.install Dir["linkrot-*"].first => "linkrot"
  end

  test do
    assert_match "linkrot #{version}", shell_output("#{bin}/linkrot --version")
  end
end
