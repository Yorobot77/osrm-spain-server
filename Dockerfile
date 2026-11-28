FROM osrm/osrm-backend

RUN apt-get update && apt-get install -y curl tar && rm -rf /var/lib/apt/lists/*

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 5000
CMD ["/start.sh"]
