FROM php:7.4-apache

# Включаем нужные модули Apache
RUN a2enmod rewrite headers

# Устанавливаем системные зависимости
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    libssl-dev \
    gettext \
    imagemagick \
    libmagickwand-dev \
    unzip \
    git \
    && rm -rf /var/lib/apt/lists/*

# PHP-расширения
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
    mbstring \
    curl \
    gd \
    zip \
    gettext \
    mysqli \
    pdo \
    pdo_mysql \
    opcache

# Imagick (через PECL)
RUN pecl install imagick \
    && docker-php-ext-enable imagick

# Настройки PHP для разработки
RUN { \
    echo "memory_limit=512M"; \
    echo "upload_max_filesize=64M"; \
    echo "post_max_size=64M"; \
    echo "max_execution_time=120"; \
    echo "display_errors=On"; \
    echo "error_reporting=E_ALL"; \
    } > /usr/local/etc/php/conf.d/webasyst-dev.ini

# Рабочая директория
WORKDIR /var/www/html

RUN git clone https://github.com/webasyst/webasyst-framework.git .

# Права (актуально для Linux-хостов)
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
