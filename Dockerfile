FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y \
    build-essential \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt

RUN git clone https://github.com/pjreddie/darknet.git && \
    cd darknet && \
    make && \
    wget https://pjreddie.com/media/files/yolov3.weights

WORKDIR /opt/darknet

COPY run.sh /opt/darknet/run.sh
RUN chmod +x /opt/darknet/run.sh

ENTRYPOINT ["./run.sh"]
