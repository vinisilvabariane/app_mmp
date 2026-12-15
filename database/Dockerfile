FROM mysql:8.0

# Scripts executados em ordem alfabetica na primeira subida (volume vazio).
COPY docker/mysql/init/ /docker-entrypoint-initdb.d/

CMD ["mysqld", "--character-set-server=utf8mb4", "--collation-server=utf8mb4_unicode_ci"]
