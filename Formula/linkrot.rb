class Linkrot < Formula
  desc "Find dead links on a website from the command-line"
  homepage "https://github.com/hans2103/linkrot"
  license "MIT"

  depends_on "lychee"

  on_macos do
    on_arm do
      url "https://github.com/hans2103/linkrot/releases/download/v0.4.0/linkrot-darwin-arm64"
      sha256 "e1b54d1af2886c566690ca5b00c8b7b603a8186c3cd0f7db5098c007021227e8"
    end
    on_intel do
      url "https://github.com/hans2103/linkrot/releases/download/v0.4.0/linkrot-darwin-x64"
      sha256 "1b8bb36437da0c7f3f121043394e994370f42dfa9b50209299f03a41f92a855e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hans2103/linkrot/releases/download/v0.4.0/linkrot-linux-x64"
      sha256 "bc2b52dc6e56c8babbaaeb20b11b0c5b960e924c058ff473895ed644fdbde760"
    end
  end

  def install
    bin.install Dir["linkrot-*"].first => "linkrot"
  end

  test do
    assert_match "linkrot #{version}", shell_output("#{bin}/linkrot --version")
  end
end
