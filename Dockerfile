FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt ./requirements.txt
RUN python -m pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && python -c "import yt_dlp; print('Installed yt-dlp:', yt_dlp.version.__version__)"

COPY bot.py ./bot.py
RUN mkdir -p /tmp/youtube-bale-data/tmp

CMD ["python", "-u", "bot.py"]
