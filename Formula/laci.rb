# Rendered at each release from the formula template kept with laci's sources
# (packaging/homebrew/laci.rb.in), with that release's version and sha256
# values. Edit the template; a change made directly in the tap is overwritten.
class Laci < Formula
  desc "Search and edit Google Drive, Docs, Sheets and Slides across several accounts"
  homepage "https://github.com/lugassawan/homebrew-bengkel"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/lugassawan/homebrew-bengkel/releases/download/laci/v0.2.0/laci_0.2.0_darwin_arm64.tar.gz"
      sha256 "b7c5cf950c88ae5369cf41076a49bbaaa45828d4477dc9fb61014651e529d152"
    end
    on_intel do
      url "https://github.com/lugassawan/homebrew-bengkel/releases/download/laci/v0.2.0/laci_0.2.0_darwin_amd64.tar.gz"
      sha256 "01e38fa312f8dd330c1156330e0e4b3e1193213177073f94a26d9617f0a66498"
    end
  end

  def install
    bin.install "laci"
  end

  def caveats
    <<~EOS
      Run: laci init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/laci version")
  end
end
