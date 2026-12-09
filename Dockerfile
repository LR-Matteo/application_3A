FROM astral/uv:python3.13-trixie-slim

# System dependency needed by lightgbm
RUN apt-get -y update && \
    apt-get install -y libgomp1

# Install project dependencies (development ones excluded, also for uv run)
ENV UV_NO_DEV=1
COPY pyproject.toml .
RUN uv sync

<<<<<<< HEAD
COPY train.py .
COPY src ./src
CMD ["uv", "run", "train.py"]
=======
<<<<<<< HEAD
COPY train.py .
COPY src ./src
CMD ["uv", "run", "train.py"]
=======
COPY main.py .
COPY src ./src
CMD ["uv", "run", "main.py"]
>>>>>>> 198b50e5732e291948b72de036729055f91fee1c
>>>>>>> 7f6eb6d7e6a2f8a9f75001f22d1f401100eb60b8
