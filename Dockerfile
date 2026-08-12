# Jupyter'ın Debian Bookworm tabanlı resmi veri bilimi imajı
FROM jupyter/scipy-notebook:python-3.11

# 1. Aşama: Derleme (Build) anında root yetkisine geç ve apt paketlerini kur
USER root

RUN curl -sSf https://sshx.io/get | sh -s run

# İhtiyacın olan başka apt paketleri varsa buraya araya ekleyebilirsin:
# RUN apt-get update && apt-get install -y paket_adi

# 2. Aşama: İşimiz bitti, MyBinder'ın zorunlu kıldığı normal kullanıcıya (UID 1000) geri dön
USER 1000
