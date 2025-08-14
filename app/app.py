from typing import Tuple
from flask import Flask, Response
from prometheus_client import Counter, generate_latest, CONTENT_TYPE_LATEST

app = Flask(__name__)

# Métricas de ejemplo
REQUESTS = Counter("http_requests_total", "Total HTTP requests", ["endpoint"])


@app.route("/")
def hello() -> str:
    """Root endpoint: simple response."""
    REQUESTS.labels(endpoint="/").inc()
    return "Hello from Kubernetes + kind!"


@app.route("/healthz")
def healthz() -> Tuple[str, int]:
    """Liveness probe."""
    REQUESTS.labels(endpoint="/healthz").inc()
    return "ok", 200


@app.route("/ready")
def ready() -> Tuple[str, int]:
    """Readiness probe."""
    REQUESTS.labels(endpoint="/ready").inc()
    return "ready", 200


@app.route("/metrics")
def metrics() -> Response:
    """Prometheus metrics endpoint."""
    return Response(generate_latest(), mimetype=CONTENT_TYPE_LATEST)


if __name__ == "__main__":
    # Para local dev solamente; en contenedor usaremos gunicorn
    app.run(host="0.0.0.0", port=5000)
