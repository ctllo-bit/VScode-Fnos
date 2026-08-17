.PHONY: amd arm build clean

amd:
	$(MAKE) build ARCH=amd64
arm:
	$(MAKE) build ARCH=arm64

BIN_DIR = app/bin
GO_ENV = CGO_ENABLED=0 GOOS=linux GOARCH=$(ARCH)

build:
	@rm -f coder-*.fpk

	@echo "==> golang编译 linux-$(ARCH)..."
	@cd app/gocmd/installer && \
	$(GO_ENV) go build -o ../../bin/coder-hash .

	@cd app/gocmd/proxy && \
	$(GO_ENV) go build -o ../../bin/coder-proxy .

	@echo "==> 正在打包 fpk..."
	@fnpack build
	@mv coder.fpk coder-$(ARCH).fpk
	@rm -f $(BIN_DIR)/*
	@rm -f /vol1/1000/coder-*.fpk
	@cp coder-$(ARCH).fpk /vol1/1000/

clean:
	@rm -f $(BIN_DIR)/*
	@rm -f coder-*.fpk
