FROM debian:bookworm
RUN apt-get update && apt-get install -y ca-certificates wget gnupg supervisor bash procps coreutils
RUN wget -O - https://downloads.linux.hpe.com/SDR/repo/mcp/GPG-KEY-mcp |  gpg --dearmor -o /usr/share/keyrings/hpe-mcp-archive-keyring.gpg
RUN echo "deb [signed-by=/usr/share/keyrings/hpe-mcp-archive-keyring.gpg] https://downloads.linux.hpe.com/SDR/repo/mcp bookworm/current non-free" >> /etc/apt/sources.list.d/hpe.list
RUN apt-get update && apt-get -y install amsd hponcfg storcli ssacli ssaducli
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
