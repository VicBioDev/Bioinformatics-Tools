FROM oraclelinux:8-slim
# singularity exec --bind logs:/var/log/bcl-convert bcl-convert.sif bcl-convert --help

RUN --mount=type=bind,source=bcl-convert-4.4.6-2.el8.x86_64.rpm,target=/tmp/bcl-convert.rpm \
    microdnf install -y bzip2-libs systemd-libs && \
    rpm -i --nodeps /tmp/bcl-convert.rpm && \
    microdnf clean all

ENTRYPOINT ["/usr/bin/bcl-convert"]
