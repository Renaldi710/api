.PHONY: run build test clean

APP_NAME=api
BUILD_DIR=./bin

run:
	go run cmd/server/main.go

build:
	go build -o $(BUILD_DIR)/$(APP_NAME) cmd/server/main.go

test:
	go test ./... -v -cover

clean:
	rm -rf $(BUILD_DIR)
	go clean

tidy:
	go mod tidy

lint:
	golangci-lint run ./...
