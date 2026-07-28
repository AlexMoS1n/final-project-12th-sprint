#Сборка приложения в два этапа

#Первый этап нужен для создания исполняемого файла
FROM golang:1.22 AS builder

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY *.go ./

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /final_task_of_sprint_eleven

#Второй этап нужен для легковесной сборки и запуска уже созданного исполняемого файла из первого этапа
FROM alpine:latest

WORKDIR /app

COPY --from=builder /final_task_of_sprint_eleven .

COPY tracker.db .

CMD ["/app/final_task_of_sprint_eleven"]