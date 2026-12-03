FROM nextcloud:35.0.3-apache

ADD https://github.com/nextcloud-releases/user_oidc/releases/download/v8.13.0/user_oidc-v8.13.0.tar.gz /tmp/user_oidc-v8.13.0.tar.gz

RUN set -eux; \
    echo "6f13fa0477144a6812d8648626c64cee91807d1d0b60ca41424543086b9e2775  /tmp/user_oidc-v8.13.0.tar.gz" | sha256sum -c -; \
    mkdir -p /tmp/user_oidc /usr/src/nextcloud/custom_apps/user_oidc; \
    tar -xzf /tmp/user_oidc-v8.13.0.tar.gz -C /tmp/user_oidc; \
    app_dir="$(find /tmp/user_oidc -type f -path '*/appinfo/info.xml' -print -quit | sed 's#/appinfo/info.xml$##')"; \
    test -n "$app_dir"; \
    cp -a "$app_dir"/. /usr/src/nextcloud/custom_apps/user_oidc/; \
    test -f /usr/src/nextcloud/custom_apps/user_oidc/appinfo/info.xml; \
    chown -R www-data:www-data /usr/src/nextcloud/custom_apps/user_oidc; \
    rm -rf /tmp/user_oidc /tmp/user_oidc-v8.13.0.tar.gz
