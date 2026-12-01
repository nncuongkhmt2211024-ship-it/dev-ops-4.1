FROM alpine:3.19
RUN apk add --no-cache postgresql-client
CMD ["sh", "-c", "until pg_isready -h postgres -p 5432 -U postgres; do echo 'Dang cho Postgres...'; sleep 2; done; echo 'Ket noi thanh cong toi postgres:5432!'; tail -f /dev/null"]
