FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
	php-fpm \
	php-mysql \
	curl \
	wget \
	&& rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN wget https://wordpress.org/latest.tar.gz && \
	tar -xzf latest.tar.gz && \
	rm latest.tar.gz && \
	mv wordpress/* . && \
	rmdir wordpress && \
	chown -R www-data:www-data /var/www/html

COPY tools/setup.sh /tmp/setup.sh
RUN chmod +x /tmp/setup.sh

EXPOSE 9000

CMD ["/tmp/setup.sh"]
