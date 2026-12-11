require "macho"

class Aoclb < Formula
  desc "Advent of Code Leaderboard CLI"
  homepage "https://github.com/dfribley/advent-of-code-leaderboard"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.3.0/aoclb-osx-x64.tar.gz"
    sha256 "f8bdd36ac9d818876def0707d5e33264ebea2c37ca26e04b5822871a42c49646"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.3.0/aoclb-osx-arm64.tar.gz"
    sha256 "8e565503dbad54f907eb774ac8a0bae3b61a5fbcb443d7fd767b7164bf2c530e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.3.0/aoclb-linux-x64.tar.gz"
    sha256 "63935d6096e543d08dca43f105839a9b0fd7ab32dabe23c7f8b5a383aeca10cf"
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
