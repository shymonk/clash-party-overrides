# Route interactive Antigravity CLI sessions through the local Clash mixed port.
agy() {
  local proxy_url=http://127.0.0.1:7890
  local bypass=localhost,127.0.0.1,::1
  HTTP_PROXY="$proxy_url" HTTPS_PROXY="$proxy_url" ALL_PROXY="$proxy_url" \
  http_proxy="$proxy_url" https_proxy="$proxy_url" all_proxy="$proxy_url" \
  NO_PROXY="$bypass" no_proxy="$bypass" command agy "$@"
}
