# Use a lightweight official Python 3.14 image compatible with .python-version
FROM python:3.14-slim

# Set environment variables for clean Python execution and venv PATH
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    VIRTUAL_ENV="/app/.venv" \
    PATH="/app/.venv/bin:$PATH"

# Set the working directory inside the container so relative paths (models/, pages/) work
WORKDIR /app

# Install libgomp1 (OpenMP runtime required by xgboost on Linux) and clean apt lists
RUN apt-get update \
    && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Copy the uv binary from the official Astral image for fast dependency installation
COPY --from=ghcr.io/astral-sh/uv:0.12.7 /uv /uvx /bin/

# Create a non-root user and group with a writable home directory for Streamlit
RUN groupadd --system appgroup \
    && useradd --system --gid appgroup --create-home --home-dir /home/appuser appuser \
    && chown -R appuser:appgroup /app

# Switch to non-root user
USER appuser

# Copy requirements.txt first for efficient Docker layer caching
COPY --chown=appuser:appgroup requirements.txt ./

# Create virtualenv and install dependencies from requirements.txt
RUN uv venv /app/.venv \
    && uv pip install --no-cache -r requirements.txt

# Copy the actual Streamlit entry file, multipage scripts, and saved models/data
COPY --chown=appuser:appgroup Homepage.py ./
COPY --chown=appuser:appgroup pages/ ./pages/
COPY --chown=appuser:appgroup models/ ./models/

# Expose Streamlit's port
EXPOSE 8501

# Verify Streamlit is alive inside the container
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8501/_stcore/health')" || exit 1

# Start Streamlit on 0.0.0.0:8501 using the actual entry file Homepage.py
CMD ["streamlit", "run", "Homepage.py", "--server.address=0.0.0.0", "--server.port=8501", "--server.headless=true"]
