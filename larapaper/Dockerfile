ARG BUILD_FROM
FROM ${BUILD_FROM}

USER root

RUN apk add --no-cache jq

# Run the Laravel queue worker and scheduler as www-data (like php-fpm), so the
# compiled views and files they create aren't owned by root. Root-owned compiled
# views make renders from the web side fail with
# "touch(): Utime failed: Operation not permitted".
# Fails the build if upstream changes these service files, instead of silently
# running the workers as root again.
RUN for svc in laravel-queue laravel-scheduler; do \
      f="/etc/s6-overlay/user-bundles.d/${svc}/run"; \
      grep -q 's6-setuidgid www-data' "$f" && continue; \
      grep -q '^php /var/www/html/artisan' "$f" || { echo "Unexpected ${f}:"; cat "$f"; exit 1; }; \
      sed -i 's#^php /var/www/html/artisan#/command/s6-setuidgid www-data php /var/www/html/artisan#' "$f"; \
    done

COPY 99-storage-owner.sh /etc/entrypoint.d/99-storage-owner.sh
RUN sed -i 's/\r$//' /etc/entrypoint.d/99-storage-owner.sh && chmod +x /etc/entrypoint.d/99-storage-owner.sh

COPY run.sh /ha-run.sh
RUN sed -i 's/\r$//' /ha-run.sh && chmod +x /ha-run.sh

ENTRYPOINT ["/bin/sh", "/ha-run.sh"]
