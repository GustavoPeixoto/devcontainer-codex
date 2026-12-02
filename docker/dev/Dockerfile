FROM node:26.14.0-bookworm AS tooling

RUN test "$(node --version)" = "v${NODE_VERSION}" \
    && npm install --global corepack@0.36.0 \
    && corepack enable \
    && corepack prepare yarn@1.22.22 --activate \
    && test "$(corepack --version)" = 0.36.0 \
    && test "$(yarn --version)" = 1.22.22

RUN yarn global add @fission-ai/openspec@2.2.0 \
    && test "$(openspec --version)" = 2.2.0

FROM tooling AS development

ARG USERNAME=dev

ARG WORKSPACE_DIR
RUN : "${WORKSPACE_DIR:?WORKSPACE_DIR build arg is required}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        build-essential \
        ca-certificates \
        curl \
        fd-find \
        gh \
        git \
        jq \
        less \
        openssh-client \
        pkg-config \
        python3 \
        python3-pip \
        python3-venv \
        ripgrep \
        sudo \
        tar \
        unzip \
        util-linux \
        xz-utils \
        zip \
    && rm -rf /var/lib/apt/lists/*

# Renomeia o usuário node da imagem base.
RUN usermod --login "${USERNAME}" --move-home --home "/home/${USERNAME}" node \
    && groupmod --new-name "${USERNAME}" node

ENV GH_CONFIG_DIR=/home/${USERNAME}/.config/gh

RUN install -d -o "${USERNAME}" -g "${USERNAME}" "/home/${USERNAME}/.config" \
    && install -d -m 0700 -o "${USERNAME}" -g "${USERNAME}" "${GH_CONFIG_DIR}"

# Habilita sudo sem senha para o usuário de desenvolvimento.
RUN mkdir -p /etc/sudoers.d \
    && echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/${USERNAME}" \
    && chmod 0440 "/etc/sudoers.d/${USERNAME}"

RUN git config --system --add safe.directory "${WORKSPACE_DIR}"

RUN openspec config set profile custom \
    && openspec config set workflows '["propose","explore","apply","update","sync","archive","verify"]'

RUN yarn global add context-mode@2.2.4 \
    && test "$(context-mode --version)" = 2.2.4

COPY docker/dev/bin/ /usr/local/bin/
RUN chmod +x /usr/local/bin/codex /usr/local/bin/setup-codex-context-mode

USER ${USERNAME}

RUN install -d "/home/${USERNAME}/.codex" \
    && install -d -m 0700 "/home/${USERNAME}/.context-mode"

RUN openspec config set profile custom \
    && openspec config set workflows '["propose","explore","apply","update","sync","archive","verify"]'
