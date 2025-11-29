postgres:
	docker run --name postgres17 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=secret -p 5432:5432 -d postgres:17-alpine

pgadmin:
	docker run --name pgadmin -p 5050:80 -e PGADMIN_DEFAULT_EMAIL=user@user.com -e PGADMIN_DEFAULT_PASSWORD=secret -d dpage/pgadmin4

createdb:
	docker exec -it postgres17 createdb --username=root --owner=root greenlight

dropdb:
	docker exec -it postgres17 dropdb simple_bank

migrateup:
	migrate -path ./migrations -database "postgresql://root:secret@localhost:5432/greenlight?sslmode=disable" -verbose up

migratedown:
	migrate -path ./migrations -database "postgresql://root:secret@localhost:5432/greenlight?sslmode=disable" -verbose down

.PHONY: postgres createdb dropdb pgadmin migrateup migratedown
