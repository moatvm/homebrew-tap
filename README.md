# Homebrew tap for Moat

[Moat](https://github.com/moatvm/moat) runs coding agents such as Claude Code and Codex in a microVM with egress and
ingress you control.

```bash
brew install moatvm/tap/moat
```

For macOS 26 or newer on Apple silicon. On Linux, [install a
release](https://github.com/moatvm/moat/blob/main/docs/release.md#installing-a-release).

End your sessions before `brew upgrade`: a new `moat` cannot attach to sessions of an older one. `brew uninstall moat`
removes the program; images and logs of your sessions stay in `~/Library/Application Support/moat`.

## What is installed

The bundle of the release, as it is on GitHub: `moat`, the guest kernel, `mke2fs` and the init process of the VM. The
formula builds nothing. Its SHA-256 is from the file `SHA256SUMS` that the maintainer has
[signed](https://github.com/moatvm/moat/blob/main/docs/release.md#what-proves-what). Homebrew itself checks only the
SHA-256.

## A new version

Once the release is published:

```bash
./update.sh 0.4.0       # checks the signature, then changes the formula
```

Then commit and push. CI installs the formula on macOS and runs its test.

## License

[Apache-2.0](LICENSE), as Moat. The licenses of what is in the bundle are installed with it, in `licenses/`.
