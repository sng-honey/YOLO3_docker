#!/bin/bash
URL="$1"

wget -O input.jpg "$URL"

# darknet 실행
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show