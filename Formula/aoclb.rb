require "macho"

class Aoclb < Formula
  desc "Advent of Code Leaderboard CLI"
  homepage "https://github.com/dfribley/advent-of-code-leaderboard"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.2.6/aoclb-osx-x64.tar.gz"
    sha256 "5c190f28cfc4f98c39708a51b1189a7b1f8effb159cf0cdbaf617f11be96600e"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.2.6/aoclb-osx-arm64.tar.gz"
    sha256 "3bd4e309cbb43c50143d7619b89cfe843334c3ca338fc38311a965f6ed76676b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.2.6/aoclb-linux-x64.tar.gz"
    sha256 "ea310b76d032e3f937f9cc4eef4fb4f225c3d23d106c041c8f2980d4399f5a59"
  else
    odie "Cannot install - Unexpected platform!"
  end

  def install
    MachO.codesign!("aoclb") if OS.mac? && Hardware::CPU.arm?
    bin.install "aoclb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aoclb --version").strip
  end
end
