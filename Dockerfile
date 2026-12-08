FROM debian:bookworm-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY Navigator.h Navigator.cpp testserver.cpp httplib.h json.hpp ./
RUN g++ -std=c++17 -O2 -pthread testserver.cpp Navigator.cpp -o /ipn-server

FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends libstdc++6 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=build /ipn-server ./ipn-server
COPY frontend ./frontend
COPY stops.txt routes.txt feedback.json ./

ENV PORT=8080 IPN_DATA_DIR=/var/data
EXPOSE 8080
CMD ["sh", "-c", "set -eu; mkdir -p \"$IPN_DATA_DIR\"; for file in stops.txt routes.txt feedback.json; do if [ ! -f \"$IPN_DATA_DIR/$file\" ]; then cp \"$file\" \"$IPN_DATA_DIR/$file\"; fi; done; exec ./ipn-server"]
