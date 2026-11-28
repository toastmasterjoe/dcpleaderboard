FROM wordpress:7.1.5-php8.3-apache

RUN apt-get update
RUN apt-get install -y sudo 
RUN apt-get install -y iptables
#done only due to iptables which should not be required on an actual production server
RUN usermod -aG sudo www-data 
RUN mkdir -p /etc/iptables/
RUN chmod 770 /etc/iptables/
RUN echo "www-data ALL=(ALL) NOPASSWD: ALL" | tee /etc/sudoers.d/www-data-nopasswd
RUN chmod 0440 /etc/sudoers.d/www-data-nopasswd

COPY my-php.ini /usr/local/etc/php/conf.d/memory.ini

COPY ./.staging.env ./
RUN . ./.staging.env

COPY install_wp.sh /usr/bin/

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

# Make it executable
RUN chmod a+x wp-cli.phar

# Move to a directory in PATH
RUN mv wp-cli.phar /usr/local/bin/wp

USER root
RUN chmod a+x /usr/bin/install_wp.sh
RUN chown www-data:www-data /usr/bin/install_wp.sh
RUN wp core download --version=7.1.5 --path=/var/www/html/ --allow-root 
COPY ./plugins/wp-crontrol /var/www/html/wp-content/plugins/wp-crontrol

USER www-data

WORKDIR /var/www/html/