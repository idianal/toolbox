FROM debian
LABEL maintainer="Al Idian <al.idian@acm.org>"

ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

RUN apt update && \
    apt install -y curl git locales sudo tmux vim wget && \
    locale-gen en_CA.UTF-8 && \
    adduser --quiet --disabled-password --gecos "Al Idian" idianal && \
    echo "idianal:idianal" | chpasswd && \
    usermod -aG sudo idianal && \
    git clone https://github.com/idianal/dotfiles.git /home/idianal/dotfiles && \
    chown -R idianal:idianal /home/idianal

COPY --chmod=755 entrypoint /usr/local/bin/entrypoint

USER idianal
WORKDIR /home/idianal
RUN /home/idianal/dotfiles/dotfiles --tag unix --file /home/idianal/dotfiles/config

ENTRYPOINT ["/usr/local/bin/entrypoint"]
CMD ["bash"]
