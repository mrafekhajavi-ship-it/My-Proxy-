FROM alpine:latest

# نصب پیش‌نیازها
RUN apk add --no-cache ca-certificates curl

# دانلود نسخه مخصوص v2ray
RUN curl -L https://github.com/v2fly/v2ray-core/releases/download/v5.14.1/v2ray-linux-64.zip -o v2ray.zip \
    && unzip v2ray.zip \
    && mv v2ray /usr/local/bin/v2ray \
    && chmod +x /usr/local/bin/v2ray \
    && rm v2ray.zip

# کپی کردن فایل تنظیمات
COPY config.json /etc/v2ray/config.json

# اجرای v2ray
CMD ["v2ray", "run", "-c", "/etc/v2ray/config.json"]
