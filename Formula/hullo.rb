class Hullo < Formula
  desc "hullo 脚手架：一条命令立起宿主工程、军规与开发技能"
  homepage "https://github.com/DotNetAge/hullo"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.5/hullo-aarch64-apple-darwin.tar.gz"
      sha256 "c3fa44f59ce41cf555e44054813a17758c4699233ade8fa156a051258d3e7dd7"
    end
    on_intel do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.5/hullo-x86_64-apple-darwin.tar.gz"
      sha256 "14f309126dd3d779f8f84fc484a54cd67440d0499cd25e83f5dafd9b40b55258"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.5/hullo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03eb564c64d304263cb789c8eaa321e5b1874951970e5a4ffab388fad7fbf531"
    end
    on_intel do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.5/hullo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eab41993784c888d5214d1262489a4fe252bb50b592258987bec26e6db78fa20"
    end
  end

  def install
    bin.install "hullo"
  end

  test do
    assert_match "hullo", shell_output("#{bin}/hullo --help")
  end
end
