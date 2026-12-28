class MoatWeb < Formula
  desc "Show the running sessions of Moat in a browser on the same machine"
  homepage "https://github.com/moatvm/moat/blob/main/docs/web.md"
  url "https://github.com/moatvm/moat/releases/download/v0.4.0/moat-web-0.4.0-macos-aarch64.tar.gz"
  sha256 "43fde24678679d409ce16e135c08618bca92e6d6230310f54bae58ce16d38bbb"
  license "Apache-2.0"

  # It does not depend on moatvm/tap/moat: Homebrew trusts only what the user has named, and refuses the other formula
  # as a dependency. It would also bring a second moat to somebody who has it from elsewhere.
  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "moat-web"
    prefix.install "licenses"
  end

  def caveats
    <<~EOS
      Start it with `moat web`. It needs moat of the same version:
        brew install moatvm/tap/moat
    EOS
  end

  test do
    assert_equal "moat-web #{version}\n", shell_output("#{bin}/moat-web --version")
  end
end
