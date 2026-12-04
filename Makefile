 .DEFAULT_GOAL := run

.PHONY: build clean run

APP_NAME = coder
APP_ARCH = amd64
FPK_FILE = $(APP_NAME).fpk
GO_ENV = CGO_ENABLED=0 GOOS=linux GOARCH=$(APP_ARCH)

clean:
	@echo "==> 正在清理 fpk..."
	@rm -f $(FPK_FILE)

# 打包 → 清理go编译产物
build:
	@echo "==> golang编译 linux-$(APP_ARCH)..."
	@cd app/gocmd/installer && \
	$(GO_ENV) go build -o ../../bin/coder-hash .

	@echo "==> 正在打包 fpk..."
	@fnpack build --nosign

	@rm -f app/bin/coder-hash
	@echo "==> 打包完成!"

# 打包 → 卸载旧版本 → 安装新版本 → 清理安装包
run: build
	@echo "==> 正在卸载旧版本..."
	@sudo appcenter-cli uninstall $(APP_NAME) || true
	@echo "==> 正在安装新版本..."
	@sudo appcenter-cli install-fpk $(FPK_FILE) --env config.env
	@echo "==> 安装完成!"
	@$(MAKE) clean
	@echo "==> 全部完成!"
