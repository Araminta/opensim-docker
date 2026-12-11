# syntax=docker/dockerfile:1
# docker buildx build -f build-osgrid/Dockerfile --platform linux/amd64,linux/arm64 --tag opensim-osgrid:test .

FROM mcr.microsoft.com/dotnet/runtime:8.0

#ARG DOWNLOAD_URL=https://download.osgrid.org/osgrid-opensim-04172026.v0.9.3.ef8a36b.zip
ARG FILE_NAME=osgrid-opensim-04172026.v0.9.3.ef8a36b.zip

COPY build-osgrid/app/${FILE_NAME} /tmp/opensim.zip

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

WORKDIR /opt/opensim/bin

CMD [ "screen", "-DmS", "opensim", "dotnet",  "OpenSim.dll" ]