class Hullo < Formula
  desc "hullo 脚手架：一条命令立起宿主工程、军规与开发技能"
  homepage "https://github.com/DotNetAge/hullo"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.4/hullo-aarch64-apple-darwin.tar.gz"
      sha256 "30e9d101097403fa9e21fef09e35d9606412c98314b7aca337b9b4cb9798ba6c"
    end
    on_intel do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.4/hullo-x86_64-apple-darwin.tar.gz"
      sha256 "38bc38ff4760ab07a5db966a693bcc9ca7d0dce8709298309492de46e1ed0607"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.4/hullo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e953f4d157fd7ce8fd3797985efe7fc43e85d037d1520cc943207211232f2c94"
    end
    on_intel do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.4/hullo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a0079d32a21c716d8ce4a58359eaa503cc61eba32dd7005141f3bdc6f128a99"
    end
  end

  def install
    bin.install "hullo"
  end

  test do
    assert_match "hullo", shell_output("#{bin}/hullo --help")
  end
end
