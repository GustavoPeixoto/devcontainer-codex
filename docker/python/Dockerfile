FROM python:3.14.10-slim-trixie AS development

ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000
ARG WORKSPACE_DIR

RUN : "${WORKSPACE_DIR:?WORKSPACE_DIR build arg is required}" \
    && apt-get update \
    && apt-get install -y --no-install-recommends curl libstdc++6 \
    && rm -rf /var/lib/apt/lists/* \
    && python -m pip install --no-cache-dir ruff==0.17.0 \
    && groupadd --gid "${USER_GID}" "${USERNAME}" \
    && useradd --uid "${USER_UID}" --gid "${USER_GID}" --create-home --shell /bin/bash "${USERNAME}" \
    && mkdir -p "${WORKSPACE_DIR}" \
    && chown "${USERNAME}:${USERNAME}" "${WORKSPACE_DIR}"

WORKDIR ${WORKSPACE_DIR}
USER ${USERNAME}
CMD ["sleep", "infinity"]

FROM python:3.14.10-slim-trixie AS production

ARG WORKSPACE_DIR=/app
RUN useradd --system --user-group app
WORKDIR ${WORKSPACE_DIR}
COPY apps/python/src/health.py ./src/health.py
USER app
CMD ["python", "src/health.py"]
