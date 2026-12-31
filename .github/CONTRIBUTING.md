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
If you agree, post this comment on your first pull request.

> I accept the flowlimit Contributor License Agreement v1.0.

Each co-author accepts once from their own account. The check recognizes
your comment on later flowlimit pull requests under the same terms.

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

## Maintainer review

The `Contributor agreement` check looks for an unedited acceptance comment
from each external author, including `Co-authored-by` entries. It checks
this pull request first, then earlier pull requests in this repository.
The owner and Dependabot on its own updates are exempt.

If a previous comment is missing or edited, ask for a fresh comment.
To recheck a PR, run the **Contributor agreement** workflow with its number.

Before merging, confirm that the author list is complete and review any
third-party licenses for both open-source and proprietary distribution.
Ask authors to submit patches from issues through a pull request. Update
the agreement version and acceptance text together when the terms change.
