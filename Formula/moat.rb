class Moat < Formula
  desc "Run coding agents in a microVM with egress and ingress you control"
  homepage "https://moatvm.dev"
  url "https://github.com/moatvm/moat/releases/download/v0.5.0/moat-0.5.0-macos-aarch64.tar.gz"
  sha256 "8a0aaba73ea431d41b4ca792a40960b6a8c359af3e004e2d3dbcf8687cc8e6ef"
  # Moat itself, and in the bundle the guest kernel, mke2fs and libarchive. All licenses are in the bundle.
  license all_of: [
    "Apache-2.0",
    "BSD-2-Clause",
    "GPL-2.0-or-later",
    { "GPL-2.0-only" => { with: "Linux-syscall-note" } },
  ]

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "bin", "lib"
    prefix.install "licenses"
    # Not a link: moat looks for lib/moat next to the path it was started with.
    bin.write_exec_script libexec/"bin/moat"
  end

  def caveats
    <<~EOS
      End your sessions before you upgrade: a new moat cannot attach to sessions of an older one.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moat --version")
    # Without this entitlement macOS does not let it start a VM.
    entitlements = shell_output("codesign --display --entitlements - #{libexec}/bin/moat 2>&1")
    assert_match "com.apple.security.virtualization", entitlements
    assert_path_exists libexec/"lib/moat/vmlinux"
  end
end
