# Contributing to flowlimit

[Open an issue](https://github.com/jg-byte/flowlimit/issues/new/choose) to report a bug
or suggest a feature. A small example with the quota, request times and
expected decisions helps us reproduce rate limiting problems.
[Report vulnerabilities privately](SECURITY.md).

## Your first pull request

Describe the change and how it affects callers. Include the checks you ran.

You keep your copyright. The [contributor agreement](../CLA.md) lets the
maintainer distribute and sublicense your work under open-source and
proprietary licenses. If you agree, check the box on your first pull
request. Co-authors [accept by comment](../CLA.md#acceptance).
If you have already accepted this version, skip or remove the checkbox.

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

Before merging an external contribution, check each author's acceptance.
To find an earlier acceptance, replace `USERNAME` with the author's GitHub login.

```text
repo:jg-byte/flowlimit is:pr involves:USERNAME in:body,comments "flowlimit Contributor License Agreement" sort:created-asc
```

Verify the version and confirm that the author checked the box or posted
the co-author statement. For edited descriptions, check the edit history.
If the record is unclear, ask the author to confirm. Never check the box
for someone else. Reuse verified acceptance until the terms change.
When the terms change, update the version in the agreement and PR template.

Ask authors to submit patches from issues as pull requests before using
them. Check third-party licenses separately for permission to distribute
the material under both GPL-3.0-only and proprietary terms.
