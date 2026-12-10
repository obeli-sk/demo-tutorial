serve:
	obelisk server run --dev --server-config server.toml --app-config app.toml --deployment deployment.toml

verify:
	obelisk server verify --skip-db --server-config server.toml --app-config app.toml --deployment deployment.toml

test-e2e:
	./scripts/e2e.sh

# Rust-based example (requires Rust toolchain)
build-rust:
	(cd rust/activity-sleepy && env -u CARGO_TARGET_DIR cargo build --release)
	(cd rust/workflow-tutorial && env -u CARGO_TARGET_DIR cargo build --profile=workflow)
	(cd rust/webhook-tutorial && env -u CARGO_TARGET_DIR cargo build --profile=webhook)

serve-rust:
	obelisk server run --dev --server-config rust/server.toml --app-config rust/app.toml --deployment rust/deployment.toml

verify-rust:
	obelisk server verify --skip-db --server-config rust/server.toml --app-config rust/app.toml --deployment rust/deployment.toml
