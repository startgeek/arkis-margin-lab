FROM alpine:3.22

RUN apk upgrade --no-cache

WORKDIR /app

COPY margin-engine.txt .

USER 10001:10001

CMD ["sh", "-c", "cat margin-engine.txt; exec sleep 3600"]
