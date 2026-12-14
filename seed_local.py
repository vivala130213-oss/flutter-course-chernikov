"""Загрузка учебных данных только в локальный эмулятор Firestore."""
from pathlib import Path
import json
from urllib.request import Request, build_opener, ProxyHandler

endpoint = "http://127.0.0.1:8080/v1/projects/demo-innofish/databases/(default)/documents/fishes"
opener = build_opener(ProxyHandler({}))


def request(url, payload=None):
    data = None if payload is None else json.dumps(payload).encode()
    req = Request(url, data, {"Content-Type": "application/json", "Authorization": "Bearer owner"})
    with opener.open(req, timeout=5) as response:
        return json.load(response)


def seed():
    items = json.loads(Path(__file__).with_name("fish.json").read_text(encoding="utf-8"))
    current = request(endpoint)
    known = {doc["name"].split("/")[-1] for doc in current.get("documents", [])}
    if current.get("nextPageToken") or known - {str(item["id"]) for item in items}:
        raise SystemExit("Уже есть другие карточки. Загрузка отменена.")
    for item in items:
        if str(item["id"]) not in known:
            fields = {key: {"stringValue": item[key]} for key in ("title", "description")}
            request(endpoint + "?documentId=" + str(int(item["id"])), {"fields": fields})
    print("Карточек в эмуляторе", len(request(endpoint)["documents"]))


if __name__ == "__main__":
    seed()
