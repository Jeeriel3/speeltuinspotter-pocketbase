# Gebruik een kleine alpine linux image
FROM alpine:3.18

# Installeer dependencies
RUN apk add --no-cache libc6-compat

# Kopieer pocketbase binary
WORKDIR /app
COPY pocketbase /app/pocketbase

# Maak data map
RUN mkdir -p /app/pb_data

# Expose standaard port
EXPOSE 8090

# Start PocketBase
CMD ["./pocketbase", "serve", "--http=0.0.0.0:8090"]
