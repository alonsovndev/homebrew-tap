# Contributing

This repository is the Homebrew tap for [Code Agent Harness](https://github.com/alonsovndev/code-agent-harness). It contains only the formula in `Formula/` and this documentation.

## Where changes belong

- **Tool bugs, features and questions:** open an issue in the [main project](https://github.com/alonsovndev/code-agent-harness/issues), not here.
- **Formula or tap changes:** open a pull request into `main` from a working branch (`feature/*`, `fix/*`, `chore/*`). Do not push directly to `main`.

## Formula updates

New versions are normally proposed by the main project's release workflow as a review PR. See the [release guide](https://github.com/alonsovndev/code-agent-harness/blob/main/docs/releasing.md#publish-the-homebrew-formula).

Before merging a formula PR, check that:

- `version` matches the release tag.
- `url` points to the matching release archive.
- `sha256` matches the published archive digest.

There is no automatic merge; a maintainer reviews and merges each update.

## Local checks

With Homebrew installed, run these against the formula before opening a PR:

```bash
brew style Formula/code-agent-harness.rb
brew audit --strict --new alonsovndev/tap/code-agent-harness
```

## License

By contributing, you agree that your contributions are licensed under the [MIT License](LICENSE).
