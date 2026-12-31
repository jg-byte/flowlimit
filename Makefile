# SPDX-License-Identifier: GPL-3.0-only

AST_GREP = pnpm --package=@ast-grep/cli@0.51.4 dlx ast-grep
STYLE_CONFIG = scripts/style/sgconfig.yml

.PHONY: check fmt check-fmt lint doc style test-style test prove

check: check-fmt lint doc test-style style

fmt:
	cargo fmt --all

check-fmt:
	cargo fmt --all --check

lint:
	cargo clippy --locked --all-targets --all-features -- -D warnings
	cargo clippy --locked --all-targets --no-default-features -- -D warnings

doc:
	RUSTDOCFLAGS="-D warnings" cargo doc --locked --no-deps --all-features
	RUSTDOCFLAGS="-D warnings" cargo doc --locked --no-deps --no-default-features

style:
	$(AST_GREP) scan --config $(STYLE_CONFIG) --report-style short src tests

test-style:
	$(AST_GREP) test --config $(STYLE_CONFIG) --skip-snapshot-tests

test:
	@TEST_REPORT_TITLE="Tests (core)" $(CARGO_TEST_REPORT) cargo test --locked --no-default-features
	@TEST_REPORT_TITLE="Tests (core + async-retry)" $(CARGO_TEST_REPORT) cargo test --locked --no-default-features --features async-retry
	@TEST_REPORT_TITLE="Tests (std)" $(CARGO_TEST_REPORT) cargo test --locked --no-default-features --features std
	@TEST_REPORT_TITLE="Tests (all features)" $(CARGO_TEST_REPORT) cargo test --locked --all-features

# Require a satisfiable model followed by an unsatisfiable counterexample.
prove:
	@result=$$(z3 -smt2 proofs/budget.smt2) && \
		printf '%s\n' "$$result" && test "$$result" = "$$(printf 'sat\nunsat')"
