.DEFAULT_GOAL := help
.PHONY: help setup tools hooks check

TOOLS := lefthook gitleaks

help: ## コマンドの一覧を表示する
	@awk -F ':.*## ' '/^[a-z-]+:.*## / { printf "  make %-8s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

setup: hooks ## clone 後に一度実行する (ツールの導入と Git フックの有効化)
	@echo "セットアップが完了しました。"

tools: ## 足りないツールを Homebrew で入れる
	@for tool in $(TOOLS); do \
		if command -v $$tool >/dev/null 2>&1; then \
			echo "$$tool: 導入済み"; \
		elif command -v brew >/dev/null 2>&1; then \
			brew install $$tool || exit 1; \
		else \
			echo "$$tool が必要です。Homebrew (https://brew.sh) を入れるか、手動で導入してください。" >&2; \
			exit 1; \
		fi; \
	done

hooks: tools ## Git フックを有効にする
	@lefthook install

check: ## コミット履歴とステージ済みの変更に秘匿情報がないか調べる
	@gitleaks git --redact --no-banner
	@lefthook run pre-commit --force
