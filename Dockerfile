FROM busybox:musl AS downloader

FROM ghcr.io/project-osrm/osrm-backend:v5.27.1
COPY --from=downloader /bin/busybox /bin/busybox

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 5000
CMD ["/start.sh"]
