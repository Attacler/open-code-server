docker run -d \
  --name=code-server \
  -e PUID=1000 \
  -e PGID=1000 \
  -e TZ=Etc/UTC \
  -e PASSWORD=password `#optional` \
  -e HASHED_PASSWORD= `#optional` \
  -e SUDO_PASSWORD=password `#optional` \
  -e SUDO_PASSWORD_HASH= `#optional` \
  -e PROXY_DOMAIN=code-server.my.domain `#optional` \
  -e DEFAULT_WORKSPACE=/config/workspace `#optional` \
  -e PWA_APPNAME=code-server `#optional` \
  -e GITHUB_TOKEN=ghp_your_token_here \
  -e GITHUB_REPOSITORY=username/repository \
  -e GIT_USERNAME=Your Name \
  -e GIT_EMAIL=your.email@example.com \
  -p 8443:8443 \
  -v ./config:/config \
  --restart unless-stopped \
  open-code-server