# Contributing to flowlimit

[Open an issue](https://github.com/jg-byte/flowlimit/issues/new/choose) to report a bug
or suggest a feature. A small example with the quota, request times and
expected decisions helps us reproduce rate limiting problems.
[Report vulnerabilities privately](SECURITY.md).

## Pull requests

Describe the change and how it affects callers. Include the checks you ran.

Every commit must be [cryptographically signed](https://docs.github.com/en/authentication/managing-commit-signature-verification/signing-commits).
Use `git commit -S` or enable signing by default with `git config commit.gpgsign true`.

### First contribution

You keep your copyright. The [contributor agreement](../CLA.md) lets the
maintainer sublicense your work under open-source and proprietary terms.
GitHub Actions prompts you on your first pull request. If you agree,
post `/cla accept v1.0` as a new comment. Each co-author accepts from
their own account. You only need to do this once per version.

## Development

Use stable Rust and follow the [Google Rust Style Guide](https://google.github.io/styleguide/rustguide.html).
Keep public implementations in leaf modules and unit tests in the corresponding
`tests.rs`. The crate forbids unsafe Rust and has no runtime dependencies.

Run the following checks from the repository root. Install pnpm for the
ast-grep checks and Z3 for the arithmetic model.

```sh
make check
make test
make prove
```

For changes to admission or retry behavior, include a regression test and
check the [model and property tests](../README.md#verification). Exercise
the relevant feature combinations, including those without `std`.

Run `cargo kani --lib` to check the Rust proofs locally. CI runs Kani on
pull requests that change the source, Cargo files or CI workflow, and on
scheduled and manual runs.

## Maintainer review

The **Contributor agreement** check identifies the PR author, commit
authors and co-authors. It verifies unedited commands by account ID on
this PR and earlier PRs in this repository. The repository owner and
Dependabot on its own updates are exempt.

If the original comment is missing or edited, ask the author to post
the command again. To recheck a PR, run the **Contributor agreement**
workflow with its number.

Before merging, confirm that the author list is complete and review any
third-party licenses for both open-source and proprietary distribution.
Ask authors to submit patches from issues through a pull request. Update
the agreement version and acceptance command together when the terms change.
