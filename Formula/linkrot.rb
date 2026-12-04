class Linkrot < Formula
  desc "Find dead links on a website from the command-line"
  homepage "https://github.com/hans2103/linkrot"
  license "MIT"

  depends_on "lychee"

  on_macos do
    on_arm do
      url "https://github.com/hans2103/linkrot/releases/download/v0.3.2/linkrot-darwin-arm64"
      sha256 "e115ece125ab1a857230863b697ed4b124b95872cf709965d80fee2455dde4a0"
    end
    on_intel do
      url "https://github.com/hans2103/linkrot/releases/download/v0.3.2/linkrot-darwin-x64"
      sha256 "c461fea91304ebb453172071a16268c2cc2a4281f71907a4f99c19efd54cc692"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hans2103/linkrot/releases/download/v0.3.2/linkrot-linux-x64"
      sha256 "ba8210c8777c8d8931e43086d4c661a8c7a4e4edb386b4db7b1b4d0f08c63034"
    end
  end

  def install
    bin.install Dir["linkrot-*"].first => "linkrot"
  end

  test do
    assert_match "linkrot #{version}", shell_output("#{bin}/linkrot --version")
  end
end
