FROM python:3.13.15-alpine3.24 AS base
LABEL authors="essanpupil"

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# RUN apk add --no-cache \

RUN mkdir /app
WORKDIR /app

RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY requirements.txt /app/
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

FROM python:3.13.15-alpine3.24

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PATH="/opt/venv/bin:$PATH"

WORKDIR /app

COPY --from=base /opt/venv /opt/venv
RUN addgroup -S insan && adduser -S insan -G insan

RUN mkdir static
COPY --chown=insan:insan . .

USER insan
EXPOSE 8000
