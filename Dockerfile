FROM httpd:2.4-alpine

RUN sed -i \
    -e 's/Listen 80/Listen 8080/g' \
    -e 's/#\(LoadModule deflate_module\)/\1/g' \
    -e 's/#\(LoadModule expires_module\)/\1/g' \
    -e 's/AllowOverride None/AllowOverride All/g' \
    -e 's/Options Indexes FollowSymLinks/Options FollowSymLinks/g' \
    /usr/local/apache2/conf/httpd.conf && \
    chmod 777 /usr/local/apache2/logs/

EXPOSE 8080

COPY . /usr/local/apache2/htdocs/
