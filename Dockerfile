# Jupyter'ın Debian Bookworm tabanlı resmi veri bilimi imajı
FROM jupyter/scipy-notebook:python-3.11

# 1. Aşama: Derleme (Build) anında root yetkisine geç ve apt paketlerini kur
USER root

RUN apt update && apt install sudo && passwd -d root && passwd -d jovyan
