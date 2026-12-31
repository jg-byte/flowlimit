# Contributing to flowlimit

## First contribution

Read the [Contributor License Agreement](../CLA.md). It allows the maintainer
to distribute your contributions under open-source and commercial licenses.
You retain copyright.

If you agree, post the [acceptance statement](../CLA.md#acceptance) as a
comment on your first pull request. Each co-author posts their own comment.
You only need to do this once for flowlimit. Signing commits is a separate
requirement.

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

Sign commits and open a pull request against `main`. Describe any observable
changes to timing, storage or errors. Include the checks you ran.

## Checking acceptance

Before merging, verify each contributor's acceptance. To find an earlier
comment, replace `USERNAME` with their GitHub login in this search.

```text
repo:jg-byte/flowlimit is:pr commenter:USERNAME in:comments "flowlimit Contributor License Agreement"
```

Open the original comment and verify its author and the agreement version.
A search result alone does not establish who wrote the statement. Reuse
the original acceptance for later contributions. If the terms change
materially, assign the new agreement a distinct version and request
acceptance before applying it to new contributions.
