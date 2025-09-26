# 資料庫連線字串
DB_URL = postgres://root:654123999@localhost:5432/simple_bank5?sslmode=disable
MIGRATIONS_PATH = ./db/migration

# migrate up
up:
	migrate -path $(MIGRATIONS_PATH) -database "$(DB_URL)" up

# migrate down
down:
	migrate -path $(MIGRATIONS_PATH) -database "$(DB_URL)" down


install:
	go install github.com/sqlc-dev/sqlc/cmd/sqlc@latest
	go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
	go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
	go install -tags 'postgres mysql' github.com/golang-migrate/migrate/v4/cmd/migrate@latest
	go get github.com/spf13/viper


sqlc:
	sqlc generate