# Rendered at each release from the formula template kept with roster's sources
# (packaging/homebrew/roster.rb.in), with that release's version and sha256
# values. Edit the template; a change made directly in the tap is overwritten.
class Roster < Formula
  desc "Manage and launch coding-agent profiles"
  homepage "https://github.com/lugassawan/homebrew-bengkel"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/lugassawan/homebrew-bengkel/releases/download/roster/v0.4.0/roster_0.4.0_darwin_arm64.tar.gz"
      sha256 "a88dea68f6ff20c2bbef492f69ac97d2e6142dbf7737f026a69016afb6bd6716"
    end
    on_intel do
      url "https://github.com/lugassawan/homebrew-bengkel/releases/download/roster/v0.4.0/roster_0.4.0_darwin_amd64.tar.gz"
      sha256 "b97dc92eeadbf9d5660f8e59acd71bfdc4bc87c1f30d7ea6cb6fb0b0bddebcc9"
    end
  end

  def install
    bin.install "roster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roster version")
  end
end
