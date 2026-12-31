#!/command/with-contenv bashio
# ==============================================================================
# Home Assistant Community App: Bookstack
# This file configures nginx
# ==============================================================================

if bashio::var.is_empty "$(bashio::app.port 80)"; then
    bashio::log.warning "No host port is configured, please ensure a port is"
    bashio::log.warning "set for external access to function"
fi

bashio::config.require.ssl
bashio::var.json \
    certfile "$(bashio::config 'certfile')" \
    keyfile "$(bashio::config 'keyfile')" \
    ssl "^$(bashio::config 'ssl')" \
    | tempio \
        -template /etc/nginx/templates/direct.gtpl \
        -out /etc/nginx/servers/direct.conf

# NGINX doesn't start if it has to listen on IPv6 while the kernel lacks it
if ! bashio::fs.file_exists '/proc/net/if_inet6'; then
    find /etc/nginx/servers -type f -name '*.conf' \
        -exec sed -i '/listen \[::\]/d' {} +
fi
