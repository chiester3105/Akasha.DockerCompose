FROM cm2network/steamcmd:root AS steamcmd

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    unzip wget file jq && \
    rm -rf /var/lib/apt/lists/*

USER steam
WORKDIR /home/steam/steamcmd


ENV SERVER_DIR=/home/steam/Steam/steamapps/common/NuclearOptionServer

RUN mkdir -p "$SERVER_DIR" && \
    ./steamcmd.sh \
        +force_install_dir "$SERVER_DIR" \
        +login anonymous \
        +app_info_update 1 \
        +app_info_print 3930080 \
        +app_update 3930080 validate +quit && \
        ./steamcmd.sh +force_install_dir "$SERVER_DIR" +login anonymous \
        +app_update 3930080 validate +quit


FROM steamcmd AS bepinex
WORKDIR /home/steam
RUN set -eux; \
    BEPINEX_URL=$(wget -qO- https://api.github.com/repos/BepInEx/BepInEx/releases/latest \
        | jq -r '.assets[] | select(.name | test("^BepInEx_linux_x64_.*\\.zip$")) | .browser_download_url'); \
    wget -O /tmp/bepinex.zip "$BEPINEX_URL"; \
    unzip /tmp/bepinex.zip -d "$SERVER_DIR"; \
    rm /tmp/bepinex.zip
RUN chmod +x "$SERVER_DIR/run_bepinex.sh"


FROM bepinex
USER root
COPY --chown=steam:steam ./plugins/ "$SERVER_DIR/BepInEx/plugins/"

COPY entry.sh /home/steam/entry.sh
RUN chmod +x /home/steam/entry.sh && chown steam:steam /home/steam/entry.sh

EXPOSE 7777/udp 7778/udp

WORKDIR "$SERVER_DIR"
USER steam
CMD ["/home/steam/entry.sh"]