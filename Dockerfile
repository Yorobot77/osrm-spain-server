FROM ghcr.io/project-osrm/osrm-backend:v5.27.1

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 5000
CMD ["/start.sh"]
