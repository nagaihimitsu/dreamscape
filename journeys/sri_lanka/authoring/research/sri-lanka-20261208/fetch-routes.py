#!/usr/bin/env python3
"""スリランカ編：都市ごとの地点の間の道のりを FOSSGIS の経路計算で取る（2026-12-08）。

使い方（リポジトリの根元から）:
  python3 -I journeys/sri_lanka/authoring/research/sri-lanka-20261208/fetch-routes.py [都市ID ...]

<都市ID>/city-spec.json の宿と地図の地点（ツアー専用の地点を除く）を読み、
routing.openstreetmap.de の routed-foot / routed-car / routed-bike の table API に問い合わせて、
<都市ID>/routing.json に道のり（m）・時間（秒）・点から道までの距離（m）を保存する。
ゲームの分と料金は assemble.py がこのファイルから計算する。
"""
import json
import pathlib
import subprocess
import sys
import time

HERE = pathlib.Path(__file__).resolve().parent
CITIES = ["anuradhapura", "sigiriya", "kandy", "ella", "tissamaharama", "galle"]
PROFILES = {"foot": "routed-foot", "car": "routed-car", "bike": "routed-bike"}
SERVICE = "https://routing.openstreetmap.de"
USER_AGENT = "ContentResearchClient/1.0 (low-volume research script)"
CHECKED_AT = "2026-12-08"


def points(spec):
    hotel = spec["hotel"]
    found = [{"id": hotel["id"], "latitude": hotel["latitude"], "longitude": hotel["longitude"]}]
    for place in spec["places"]:
        if place.get("access") == "tour":
            continue
        found.append({"id": place["id"], "latitude": place["latitude"], "longitude": place["longitude"]})
    return found


def fetch(url):
    for attempt in range(6):
        result = subprocess.run(["curl", "-sS", "-m", "120", "-A", USER_AGENT, "-w", "\n%{http_code}", url],
                                capture_output=True, text=True, check=True)
        body, code = result.stdout.rsplit("\n", 1)
        if code != "429":
            break
        time.sleep(30 * (attempt + 1))  # 混んでいると断られるので、間をあけてやり直す
    if code != "200":
        raise SystemExit(f"HTTP {code}: {url}")
    data = json.loads(body)
    if data.get("code") != "Ok":
        raise SystemExit(f"経路計算の答えが Ok ではありません: {data.get('code')} {url}")
    return data


def main(cities):
    for city in cities:
        spec = json.loads((HERE / city / "city-spec.json").read_text(encoding="utf-8"))
        pts = points(spec)
        coords = ";".join(f"{p['longitude']},{p['latitude']}" for p in pts)
        record = {"schemaVersion": 1, "cityId": city, "checkedAt": CHECKED_AT, "service": SERVICE,
                  "noteJa": "FOSSGIS（routing.openstreetmap.de）の table API の答え。地図は © OpenStreetMap contributors（ODbL）。"
                            "distances は道のり（m）、durations は経路計算の時間（秒）、snapMeters は地点の点から道までの距離（m）。",
                  "points": pts, "profiles": {}}
        for name, profile in PROFILES.items():
            url = f"{SERVICE}/{profile}/table/v1/driving/{coords}?annotations=distance,duration"
            data = fetch(url)
            record["profiles"][name] = {
                "url": url,
                "distances": data["distances"],
                "durations": data["durations"],
                "snapMeters": [round(source.get("distance", 0), 1) for source in data["sources"]],
            }
            time.sleep(1.5)
        (HERE / city / "routing.json").write_text(json.dumps(record, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
        print(city, len(pts), "地点")


if __name__ == "__main__":
    main(sys.argv[1:] or CITIES)
