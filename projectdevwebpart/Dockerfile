# Stage 1: Build Flutter Web
FROM debian:bookworm-slim AS builder

ARG FLUTTER_VERSION=3.44.0

RUN apt-get update && apt-get install -y \
    curl git unzip xz-utils zip libglu1-mesa ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch ${FLUTTER_VERSION} \
    https://github.com/flutter/flutter.git /opt/flutter

ENV PATH="/opt/flutter/bin:${PATH}"

RUN flutter precache --web

WORKDIR /app

COPY pubspec.* ./

RUN flutter pub get

COPY . .

ARG API_URL=http://localhost:3000

RUN flutter build web --release \
    --dart-define=API_URL=${API_URL}
# Stage 2: Serve the application with Nginx
FROM nginx:stable-alpine

COPY --from=builder /app/build/web /usr/share/nginx/html

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]