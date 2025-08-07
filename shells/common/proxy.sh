create_default_proxy_conf()
{
  if [ ! -f "$HOME/.proxy.conf" ]; then
    echo "Proxy configuration file not found. Creating new configuration..."

    read -p "Enter HTTP proxy URL (e.g., http://example.com:8080): " http_proxy_url
    read -p "Enter HTTPS proxy URL (leave blank to use same as HTTP): " https_proxy_url

    if [ -z "$https_proxy_url" ]; then
      https_proxy_url="$http_proxy_url"
    fi

    read -p "Enter NO_PROXY hosts (comma-separated, leave blank for default): " no_proxy_hosts

    if [ -z "$no_proxy_hosts" ]; then
      no_proxy_hosts="localhost,127.0.0.1,192.168.*.*,172.19.*.*"
    fi

    cat > "$HOME/.proxy.conf" << EOF
# Proxy configuration file
# Generated on $(date)
# HTTP and HTTPS proxy settings
http_proxy="$http_proxy_url"
HTTP_PROXY="$http_proxy_url"
https_proxy="$https_proxy_url"
HTTPS_PROXY="$https_proxy_url"

# No proxy settings
no_proxy="$no_proxy_hosts"
NO_PROXY="$no_proxy_hosts"
EOF

    echo "Proxy configuration saved to $HOME/.proxy.conf"
  fi
}

read_proxy_conf()
{
  create_default_proxy_conf
  if [ -f "$HOME/.proxy.conf" ]; then
    source "$HOME/.proxy.conf"
  fi
}

read_proxy_conf
