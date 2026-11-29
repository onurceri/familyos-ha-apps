# Thin wrapper around the FamilyOS image: it turns the app's options into the environment FamilyOS
# reads and hands the root-owned /data of Home Assistant to the image's unprivileged user.
ARG FAMILYOS_VERSION
FROM ghcr.io/onurceri/familyos:${FAMILYOS_VERSION}

USER root
COPY run.sh /run.sh
RUN chmod 755 /run.sh

# The base image's HEALTHCHECK (asks /health) stays as it is.
ENTRYPOINT ["/run.sh"]
CMD []
