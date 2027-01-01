.DEFAULT_GOAL := help
.PHONY: help setup tools hooks check build watch sim digits sdk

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

# ---- 文字盤 ----
#
# make watch KEY=鍵の場所             ビルドして、USBでつないだ時計へ転送する
# make watch KEY=鍵の場所 DRY_RUN=1   時計への書き込みだけを省いて、すべて試す
# make watch TIMING=1                 描くのにかかった時間を画面の下に出す(計測用)
# make sim FACE=squall SAMPLE=1       見本の天気と設定を順に見せる(squall、okta、celsiusだけ。時計には入れない)
#
# 文字盤: day heartbeat afterglow luminous contour tracklane ridgeline horizon summit solstice pulse isoline stride
#         squall okta celsius
# 変更できる値: FACE（文字盤のフォルダー）、DEVICE、KEY（署名の鍵）、SDK

HERE    := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
FACE    ?= day
DEVICE  ?= fr170
KEY     ?= $(HERE)/developer_key
SDK     ?= $(shell cat "$$HOME/Library/Application Support/Garmin/ConnectIQ/current-sdk.cfg" 2>/dev/null)
DRY_RUN ?=
TIMING  ?=
SAMPLE  ?=

OUT  := $(HERE)/bin
PRG  := $(OUT)/watchface-$(FACE).prg
COPY := $(OUT)/watch-copy
JUNGLE := $(HERE)/$(FACE)/$(if $(filter-out 0,$(SAMPLE)),sample,$(if $(filter-out 0,$(TIMING)),timing,monkey)).jungle

build: sdk ## 文字盤をビルドする
	@# アイソラインの線は数字5つずつにまとめてあり、8kBを超える。番号を減らす方がメモリーの節約になるので、警告は出さない
	@set -o pipefail; "$(SDK)/bin/monkeyc" -f "$(JUNGLE)" -o "$(PRG)" -y "$(KEY)" -d $(DEVICE) -r -w 2>&1 \
		| grep -v 'serialized form of the <jsonData> record'

watch: build $(COPY) ## ビルドして、USBでつないだ時計へ転送する
	@id=$$(sed -n 's/.*<iq:application.* id="\([^"]*\)".*/\1/p' "$(HERE)/$(FACE)/manifest.xml"); \
	name=$$(sed -n 's/.*<string id="AppName">\([^<]*\)<.*/\1/p' "$(HERE)/$(FACE)/resources/strings/strings.xml"); \
	"$(COPY)" $(if $(filter-out 0,$(DRY_RUN)),--dry-run) "$(PRG)" "$$id" "$$name" "ウォッチフェイスの一覧で選んでください。"

sim: sdk ## 文字盤をシミュレーターで動かす
	@"$(SDK)/bin/monkeyc" -f "$(JUNGLE)" -o "$(OUT)/sim.prg" -y "$(KEY)" -d $(DEVICE) -w
	@open "$(SDK)/bin/ConnectIQ.app"
	@sleep 3
	@"$(SDK)/bin/monkeydo" "$(OUT)/sim.prg" $(DEVICE)

digits: ## 数字の画像を作り直す (PillowとNumPyが必要)
	@python3 "$(HERE)/tools/make_digits.py"
	@python3 "$(HERE)/tools/make_faces.py"
	@python3 "$(HERE)/tools/make_data_icons.py"

sdk:
	@test -x "$(SDK)/bin/monkeyc" || { echo "Connect IQ SDKが見つかりません。SDK ManagerでSDKを選ぶか、SDK=... で場所を指定してください。"; exit 1; }
	@test -r "$(KEY)" || { echo "署名の鍵が見つかりません: $(KEY)"; echo "KEY=... で場所を指定してください。"; exit 1; }
	@mkdir -p "$(OUT)"

$(COPY): $(HERE)/tools/watch-copy/watch-copy.c | sdk
	@test -f "$$(brew --prefix)/include/libmtp.h" || { echo "libmtpがありません。brew install libmtp を実行してください。"; exit 1; }
	@cc -O2 -Wall -o "$@" "$<" -I"$$(brew --prefix)/include" -L"$$(brew --prefix)/lib" -lmtp
