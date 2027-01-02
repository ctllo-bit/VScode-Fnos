 .DEFAULT_GOAL := run

.PHONY: build clean run

# 使用目标用户的登录环境，自动加载 nvm 等配置
SUDO = sudo -u abc -H bash -lc
APP_NAME = vscode
FPK_FILE = $(APP_NAME).fpk

clean:
	@echo "==> 正在清理 fpk..."
	@rm -f $(FPK_FILE)

# 	@$(SUDO) 'cd ../Fygo_Vscode && make build'
build:
#@$(SUDO) 'cd ../Fygo_Vscode && make build'
	@$(SUDO) 'cd "$(CURDIR)" && fnpack build'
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
