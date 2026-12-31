# nur

Nix packages for kiki-ki's tools.

| Package | Tool |
|---|---|
| `katanuki` | [katanuki](https://github.com/kiki-ki/katanuki) |
| `qo` | [go-qo](https://github.com/kiki-ki/go-qo) |

```sh
# Run without installing
nix run github:kiki-ki/nur#katanuki

# Install
nix profile install github:kiki-ki/nur#katanuki
```

They run on Linux and on Macs with Apple silicon. Each release of a tool updates its package.
