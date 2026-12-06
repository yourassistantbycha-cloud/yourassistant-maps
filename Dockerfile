# Dashboard klien yourassistant by Cha (PocketBase + halaman dashboard)
FROM alpine:3.20
ARG PB_VERSION=0.40.6
RUN apk add --no-cache unzip ca-certificates
ADD https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /pb/ && rm /tmp/pb.zip
COPY dashboard/pb_public /pb/pb_public
COPY dashboard/start.sh /pb/start.sh
RUN chmod +x /pb/start.sh
EXPOSE 8090
# Data klien disimpan di /pb/pb_data: WAJIB dipasang sebagai volume/persistent storage
CMD ["/pb/start.sh"]
