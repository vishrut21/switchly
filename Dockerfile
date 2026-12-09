FROM ubuntu:latest
LABEL authors="vishr"

ENTRYPOINT ["top", "-b"]