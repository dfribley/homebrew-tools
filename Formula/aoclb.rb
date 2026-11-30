require "macho"

class Aoclb < Formula
  desc "Advent of Code Leaderboard CLI"
  homepage "https://github.com/dfribley/advent-of-code-leaderboard"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.2.7/aoclb-osx-x64.tar.gz"
    sha256 "fadd723ae169f8bd20a7e38bde77957c9ab7d56619cf52844fe7f90400bec78d"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.2.7/aoclb-osx-arm64.tar.gz"
    sha256 "5be0edbe96ae61e39a30d040baa62c5cf105ad58f4d77369251c5ed1a892f9cd"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/dfribley/advent-of-code-leaderboard/releases/download/v1.2.7/aoclb-linux-x64.tar.gz"
    sha256 "08e0415f54e3516c72d22e837e6a5c4628c718d03990836d002edcf8e83455f5"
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
