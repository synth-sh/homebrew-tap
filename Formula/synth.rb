class Synth < Formula
  desc "Terminal coding agent for local and hosted models"
  homepage "https://github.com/synth-sh/synth"
  version "0.4.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/synth-sh/synth/releases/download/v#{version}/synth-#{version}-aarch64-macos.tar.gz"
    sha256 "a6df65cac9041329fe4b4d797cf6991cc57d6731c3d85a0b7162efc062276594"
  end

  on_linux do
    on_arm do
      url "https://github.com/synth-sh/synth/releases/download/v#{version}/synth-#{version}-aarch64-linux-musl.tar.gz"
      sha256 "a1570fbe32e201a706f84cf74655bb4a1809b861bdfa4344577673b86f0485a9"
    end

    on_intel do
      url "https://github.com/synth-sh/synth/releases/download/v#{version}/synth-#{version}-x86_64-linux-musl.tar.gz"
      sha256 "be4baec56b58a46642960912de32783cd07b6928f7191cec955c68c6c2872272"
    end
  end

  def install
    bin.install "synth"
  end

  test do
    assert_match "synth #{version}", shell_output("#{bin}/synth --version")
    assert_match "synth [project]", shell_output("#{bin}/synth --help")
  end
end
