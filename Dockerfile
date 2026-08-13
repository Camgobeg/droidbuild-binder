FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Temel paketleri, sudo'yu ve JupyterLab'i kur
RUN apt-get update && apt-get install -y \
    sudo \
    python3-pip \
    curl \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install --no-cache-dir jupyterlab notebook

# 2. Binder'ın beklediği jovyan kullanıcısını aç ve ŞİFRESİZ SUDO ver
ARG NB_USER=jovyan
ARG NB_UID=1000
ENV USER ${NB_USER}
ENV HOME /home/${NB_USER}

RUN useradd -m -s /bin/bash -N -u ${NB_UID} ${NB_USER} && \
    echo "${NB_USER} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# 3. Çalışma ortamını ayarla
USER ${NB_USER}
WORKDIR ${HOME}

EXPOSE 8888
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--AllowRoot"]
