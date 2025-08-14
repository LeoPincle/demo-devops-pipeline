import pytest
from app import app as flask_app


@pytest.fixture()
def client():
    flask_app.testing = True
    with flask_app.test_client() as c:
        yield c


def test_root(client):
    rv = client.get("/")
    assert rv.status_code == 200
    assert b"Hello from Kubernetes + kind!" in rv.data


def test_healthz(client):
    rv = client.get("/healthz")
    assert rv.status_code == 200


def test_ready(client):
    rv = client.get("/ready")
    assert rv.status_code == 200
