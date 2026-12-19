# Quiet & Token-Safe Command Filters

| Stack | Avoid (Noisy) | Prefer (Compact) |
|---|---|---|
| Git | `git log`, `git diff` | `git log -n 10 --oneline`, `git diff --stat`, `git diff -- path/file` |
| Node / npm | `npm test`, `npm install` | `npm test -- --bail 1 --silent 2>&1 \| tail -n 60`, `npm ci --no-audit --no-fund --loglevel=error` |
| pnpm / yarn | `pnpm build` | `pnpm --silent build 2>&1 \| tail -n 60` |
| Jest / Vitest | `npx vitest` | `npx vitest run path/to/test --reporter=dot 2>&1 \| tail -n 50` |
| Python / pytest | `pytest -vv` | `pytest -q --tb=short --maxfail=3 path/to/test.py` |
| Ruff / mypy | full trace | `ruff check --output-format=concise path/`, `mypy --no-error-summary path/` |
| Java / Gradle | `./gradlew build --info` | `./gradlew test --tests pkg.Cls -q --console=plain 2>&1 \| tail -n 80` |
| Maven | `mvn test` | `mvn -q -B test -Dtest=MyTest 2>&1 \| tail -n 80` |
| Go | `go test ./...` | `go test -run TestName ./pkg/... 2>&1 \| tail -n 50` |
| Rust / Cargo | `cargo build` | `cargo test -q name 2>&1 \| tail -n 60`, `cargo check -q --message-format=short` |
| Docker | `docker logs app` | `docker logs --tail 80 app` |
| File search | `find .` | `rg --files -g '!node_modules' -g '!build' -g '!.gradle'` |
| Log trimming | raw file paste | `grep -nE 'error\|fail\|exception\|panic\|fatal' app.log \| head -n 60` |
