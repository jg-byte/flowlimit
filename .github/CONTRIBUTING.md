# Contributing to flowlimit

[Open an issue](https://github.com/jg-byte/flowlimit/issues/new/choose) to report a bug
or suggest a feature. A small example with the quota, request times and
expected decisions helps us reproduce rate limiting problems.
[Report vulnerabilities privately](SECURITY.md).

## Pull requests

Describe the change and how it affects callers. Include the checks you ran.

You keep your copyright. The [contributor agreement](../CLA.md) lets the
maintainer distribute and sublicense your work under open-source and
proprietary licenses.

To accept, post the following comment on each pull request. Each external
author, including each co-author, posts it from their own account.

> I accept the flowlimit Contributor License Agreement v1.0.

Use the PR conversation. The check ignores edited comments and code
reviews. If you make a typo, post a new comment.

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

Sign commits and open a pull request against `main`.

## Maintainer review

The `Contributor agreement` status checks the pull request author and all
commit authors, including `Co-authored-by` entries. The repository owner
and Dependabot on its own updates are exempt. New commits and changes to
the conversation trigger a fresh check. To recheck an existing PR, run
the **Contributor agreement** workflow with its PR number.

Before merging, confirm that the author list is complete and review any
third-party licenses for both open-source and proprietary distribution.
Ask authors to submit patches from issues through a pull request. Update
the agreement version and acceptance text together when the terms change.
