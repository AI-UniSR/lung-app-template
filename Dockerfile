# The starting point: a small Linux image with Python 3.12 and uv already installed
FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim

# The folder inside the container where the app lives
WORKDIR /app

# Install the packages first: this layer is reused if pyproject.toml and uv.lock do not change
COPY pyproject.toml uv.lock .python-version ./
RUN uv sync --locked

# Copy the rest of the project (app.py, model.py, your model, the samples)
COPY . .

# Streamlit listens on port 8501
EXPOSE 8501

# The command that runs when the container starts
CMD ["uv", "run", "--no-sync", "streamlit", "run", "app.py", "--server.address=0.0.0.0", "--server.port=8501"]
