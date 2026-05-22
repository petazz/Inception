FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
mariadb-server \
&& rm -rf /var/lib/apt/lists/*

COPY tools/script.sh /tmp/script.sh
RUN chmod +x /tmp/script.sh

EXPOSE 3306

CMD ["/tmp/script.sh"]
