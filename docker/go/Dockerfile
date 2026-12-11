FROM golang:1.27.5-trixie AS base

FROM base AS tools
ENV GOBIN=/tools
RUN go install golang.org/x/tools/gopls@v0.24.0 \
    && go install honnef.co/go/tools/cmd/staticcheck@v0.8.2 \
    && go install github.com/go-delve/delve/cmd/dlv@v1.27.2

FROM base AS development

ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000
ARG WORKSPACE_DIR

COPY --from=tools /tools/ /usr/local/bin/

RUN : "${WORKSPACE_DIR:?WORKSPACE_DIR build arg is required}" \
    && groupadd --gid "${USER_GID}" "${USERNAME}" \
    && useradd --uid "${USER_UID}" --gid "${USER_GID}" --create-home --shell /bin/bash "${USERNAME}" \
    && mkdir -p "${WORKSPACE_DIR}" \
    && chown "${USERNAME}:${USERNAME}" "${WORKSPACE_DIR}"

WORKDIR ${WORKSPACE_DIR}
USER ${USERNAME}
CMD ["sleep", "infinity"]
