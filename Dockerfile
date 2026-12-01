# Сервер Poker Club для Render (або будь-якого хостингу з Docker).
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY PokerClub.x86_64 /app/PokerClub.x86_64
COPY web /app/web
RUN chmod +x /app/PokerClub.x86_64
# Render передає порт у змінній PORT; база — DATABASE_URL; PIN керування — ADMIN_PIN.
CMD ["/app/PokerClub.x86_64", "--headless", "--", "--server"]
