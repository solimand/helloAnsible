FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y openssh-server python3 sudo netcat-openbsd && \
    mkdir /var/run/sshd

# Create ansible user
RUN useradd -m ansible && echo "ansible:ansible" | chpasswd && \
    usermod -aG sudo ansible

# Enable password SSH (OK for labs)
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

HEALTHCHECK --interval=5s --timeout=3s --retries=5 \
  CMD nc -z localhost 22 || exit 1

CMD ["/usr/sbin/sshd", "-D"]
