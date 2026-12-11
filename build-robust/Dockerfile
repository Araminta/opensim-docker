# syntax=docker/dockerfile:1
# docker buildx build -f build-robust/Dockerfile --platform linux/amd64,linux/arm64 --tag opensim-robust:test .

FROM mcr.microsoft.com/dotnet/runtime:8.0

#ARG DOWNLOAD_URL=http://opensimulator.org/dist/opensim-0.9.3.0.zip
ARG FILE_NAME=opensim-0.9.3.0.zip

COPY ${FILE_NAME} /tmp/opensim.zip

RUN apt-get update \
  && apt-get upgrade -y \
  && apt-get install -y --no-install-recommends \
    apt-utils libgdiplus libsqlite3-dev wget unzip screen nano \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/* \
  #
  #&& wget -O /tmp/opensim.zip --user-agent="Mozilla/5.0" ${DOWNLOAD_URL} \
  && unzip -q -o /tmp/opensim.zip -d /opt \
  && rm -rf /tmp/opensim.zip

COPY build-robust/app/start.sh OpenSimSearch.Modules.dll /opt/opensim/bin/
RUN chmod +x /opt/opensim/bin/start.sh

WORKDIR /opt/opensim/bin

CMD ["/opt/opensim/bin/start.sh"]