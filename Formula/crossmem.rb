class Crossmem < Formula
  desc "One memory for Claude Code and Codex"
  homepage "https://github.com/yagcioglutoprak/crossmem"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yagcioglutoprak/crossmem/releases/download/v0.1.1/crossmem_darwin_arm64.tar.gz"
      sha256 "a43c9a823eebaa07f61dc87106774c78efce3b5f6b8e3ee8cc5f57e8f7cd26f0"
    end
    on_intel do
      url "https://github.com/yagcioglutoprak/crossmem/releases/download/v0.1.1/crossmem_darwin_amd64.tar.gz"
      sha256 "9b1b222de8011e98029a23b518e43136cddd2d590c1f8f9455a7ff24a679165f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yagcioglutoprak/crossmem/releases/download/v0.1.1/crossmem_linux_arm64.tar.gz"
      sha256 "fe983ff4366cd813f4d65b29165a9d8039b81770214a2f198cf026a3ac03f1b2"
    end
    on_intel do
      url "https://github.com/yagcioglutoprak/crossmem/releases/download/v0.1.1/crossmem_linux_amd64.tar.gz"
      sha256 "0aebdd8feed500642b1ed443877df0a7b859a9f1e00f05c5161581800ffe3d0d"
    end
  end

  def install
    bin.install "crossmem"
  end

  def caveats
    <<~EOS
      Connect Codex to Claude Code's memory with:
        crossmem init
    EOS
  end

  test do
    assert_match "crossmem #{version}", shell_output("#{bin}/crossmem version")
  end
end
