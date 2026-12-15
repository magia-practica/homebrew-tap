# Kept current by .github/workflows/bump.yml. Edit by hand only to change structure.
class Nodimargo < Formula
  desc "Impact analysis for Salesforce metadata"
  homepage "https://github.com/magia-practica/nodiMargo"
  version "0.7.0"
  license :cannot_represent

  base = "https://github.com/magia-practica/nodiMargo/releases/download/v#{version}"

  # The sha256 values are filled in by the bump workflow.
  on_macos do
    on_arm do
      url "#{base}/nodimargo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "dea9d878d31d4e5e621b023e5cbcf345b87d10aa211392f1c7eafdcd85f071e2"
    end
    on_intel do
      url "#{base}/nodimargo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "4a5eedc9c226a699c824a07df1d7422b9296eb46b933d99494d6173873b1c6a3"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/nodimargo-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7f8c59dea421bd5aae758661cdba98a73627d8cbbdfeacf97faa340fb95b197"
    end
    on_intel do
      url "#{base}/nodimargo-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbd6329bd1a40e5a122363be024c1a3d83726fdc814a07a0036bfbc2a68c35c5"
    end
  end

  def install
    bin.install "nodimargo"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "THIRD-PARTY-LICENSES.txt" if File.exist?("THIRD-PARTY-LICENSES.txt")
  end

  def caveats
    <<~EOS
      nodiMargo is commercial software. Activate a Developer or CI license
      to remove the unlicensed reminder.

      Update with `brew upgrade nodimargo` rather than `nodimargo update`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nodimargo --version")
  end
end
