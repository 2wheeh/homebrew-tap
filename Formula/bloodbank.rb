class Bloodbank < Formula
  desc "Blood-native terminal pruner for linked Git worktrees and build artifacts"
  homepage "https://github.com/2wheeh/bloodbank"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/2wheeh/bloodbank/releases/download/v0.1.0/bloodbank-darwin-arm64.gz"
      sha256 "1bbfa9a50d878309f3a2814cfe0b0f9258bbedd91e995e0d95d3351d837044c3"
    end

    on_intel do
      url "https://github.com/2wheeh/bloodbank/releases/download/v0.1.0/bloodbank-darwin-x64.gz"
      sha256 "aa639b8f3b60bd99562aefce66ab95e0f887ca163a23e8c9c4fbe8249f17d8b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2wheeh/bloodbank/releases/download/v0.1.0/bloodbank-linux-arm64-musl.gz"
      sha256 "5e711695c9f6fe374ca2d2de1644951b1f3308ffc55433879bb75754517251ec"
    end

    on_intel do
      url "https://github.com/2wheeh/bloodbank/releases/download/v0.1.0/bloodbank-linux-x64-musl-baseline.gz"
      sha256 "ece3155dc26826b674d7a8f599e0df916da94946bdea02e33435a79d19139655"
    end
  end

  def install
    binary = Dir["bloodbank-*"].first
    raise "bloodbank binary not found in archive" if binary.nil?

    chmod 0755, binary
    bin.install binary => "bloodbank"
    generate_completions_from_executable(bin/"bloodbank", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bloodbank --version").strip
  end
end
