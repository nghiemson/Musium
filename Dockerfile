# Chọn base image phù hợp
FROM ubuntu:20.04

# Cài đặt các dependencies cần thiết
RUN apt-get update && \
    apt-get install -y curl git unzip xz-utils zip libglu1-mesa openjdk-8-jdk wget && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Thêm biến môi trường cho Flutter SDK
ENV FLUTTER_HOME=/usr/local/flutter
ENV PATH=$FLUTTER_HOME/bin:$FLUTTER_HOME/bin/cache/dart-sdk/bin:$PATH

# Tải và cài đặt Flutter SDK
RUN git clone https://github.com/flutter/flutter.git $FLUTTER_HOME && \
    flutter config --no-analytics && \
    flutter precache && \
    flutter doctor -v

# Sao chép tất cả các tệp cần thiết từ repository vào image Docker
WORKDIR /app
COPY . /app

# Chạy các lệnh để build ứng dụng Flutter và kiểm tra
RUN flutter pub get && \
    flutter test
