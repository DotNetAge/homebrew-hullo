class Hullo < Formula
  desc "hullo 脚手架：一条命令立起宿主工程、军规与开发技能"
  homepage "https://github.com/DotNetAge/hullo"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.3/hullo-aarch64-apple-darwin.tar.gz"
      sha256 "3b89afe03025855bbe3a7845783131c5023354850c5f875ab36ad2be64d1a84d"
    end
    on_intel do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.3/hullo-x86_64-apple-darwin.tar.gz"
      sha256 "5e8b37ecbd1084f76cab6dc679ce5ef9af26cc3a4382586f6cc2a149f25f2f73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.3/hullo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "327be004363592b9806542d4560998d2a19b34f2727fc9ffac15beddb9fb5dc3"
    end
    on_intel do
      url "https://github.com/DotNetAge/hullo/releases/download/hullo-cli-v0.1.3/hullo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "458e23fac2aab02bd4e264458cc74347c765d966c9dc9f021a03fe66ff7628d4"
    end
  end

  def install
    bin.install "hullo"
  end

  test do
    assert_match "hullo", shell_output("#{bin}/hullo --help")
  end
end
