FROM rust:1.100.1-trixie AS development

ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000
ARG WORKSPACE_DIR

RUN : "${WORKSPACE_DIR:?WORKSPACE_DIR build arg is required}" \
    && rustup component add rustfmt clippy rust-src \
    && groupadd --gid "${USER_GID}" "${USERNAME}" \
    && useradd --uid "${USER_UID}" --gid "${USER_GID}" --create-home --shell /bin/bash "${USERNAME}" \
    && mkdir -p "${WORKSPACE_DIR}" \
    && chown "${USERNAME}:${USERNAME}" "${WORKSPACE_DIR}"

WORKDIR ${WORKSPACE_DIR}
USER ${USERNAME}
CMD ["sleep", "infinity"]
