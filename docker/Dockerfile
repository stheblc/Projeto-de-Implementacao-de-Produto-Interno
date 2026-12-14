# Imagem de nó MPI para o cluster de teste (3 hospedeiros).
# Cada container desta imagem é um "nó" independente com OpenMPI + SSH
# preparado para login sem senha entre os nós.

FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        openmpi-bin \
        libopenmpi-dev \
        openssh-server \
        openssh-client \
    && rm -rf /var/lib/apt/lists/*

# A imagem base já traz o usuário "ubuntu" (UID 1000), que casa com o UID do
# usuário do WSL (dono dos arquivos montados em /workspace).
RUN mkdir -p /workspace && chown ubuntu:ubuntu /workspace

# Chave SSH compartilhada: o par público/privado é idêntico em todos os nós
# (mesma imagem), de modo que `ssh ubuntu@<node>` funciona sem senha.
RUN mkdir -p /home/ubuntu/.ssh \
    && ssh-keygen -q -t rsa -b 2048 -N '' -f /home/ubuntu/.ssh/id_rsa \
    && cp /home/ubuntu/.ssh/id_rsa.pub /home/ubuntu/.ssh/authorized_keys \
    && printf 'Host *\n  StrictHostKeyChecking no\n  UserKnownHostsFile /dev/null\n' \
         > /home/ubuntu/.ssh/config \
    && chmod 700 /home/ubuntu/.ssh \
    && chmod 600 /home/ubuntu/.ssh/id_rsa /home/ubuntu/.ssh/authorized_keys /home/ubuntu/.ssh/config \
    && chown -R ubuntu:ubuntu /home/ubuntu/.ssh

EXPOSE 22

# sshd é iniciado via linha de comando do `docker run` (mkdir -p /run/sshd && sshd -D).
