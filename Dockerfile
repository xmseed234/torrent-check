# Stage 1 - the build process
from alpine:latest as base
RUN apk add git
RUN apk add build-base
ADD . /torrent-check
WORKDIR /torrent-check
RUN make
# Stage 2 - the deploy process
FROM alpine:latest
COPY --from=base /torrent-check/torrentcheck /usr/local/bin
