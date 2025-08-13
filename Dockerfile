FROM nvidia/cuda:12.9.0-base-ubuntu24.04

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    python3-venv \
    git \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/* # Очистка кэша apt

ENV VIRTUAL_ENV=/opt/venv
RUN python3 -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

WORKDIR /python-docker

COPY requirements.txt requirements.txt

RUN pip install -r requirements.txt

RUN pip install "git+https://github.com/openai/whisper.git"

COPY . .

EXPOSE 8000

CMD [ "uvicorn", "whisper_api:app", "--host", "0.0.0.0", "--port", "8000" ]