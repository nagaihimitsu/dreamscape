#!/usr/bin/env python3
"""スリランカ編：調査の記録からゲームのデータファイルを作る（2026-12-08）。

使い方（リポジトリの根元から。先に fetch-routes.py で <都市ID>/routing.json を作る）:
  python3 -I journeys/sri_lanka/authoring/research/sri-lanka-20261208/assemble.py

読むもの: <都市ID>/city-spec.json（調査の担当が書いた地点・出典・写真・観察・ツアー）と <都市ID>/routing.json。
書くもの（journeys/sri_lanka/ の下。前のものは上書き）:
  content/manifest.json, content/journey.data.json, content/cities/<都市ID>/<都市ID>.data.json,
  authoring/drafts/observation-cards.json, authoring/date_destinations.md（デートの行き先の下書き）
地図の出来事に種類（category）は書かず、地点の写真は地点の photoAssetId に書く（docs/17 段階5）。
デートの行き先は、台本の欄や地点の destinationIds にせず、下書きに書く（docs/17 段階4c）。
数の出し方は authoring/drafts/README.md の「数の出し方」と、この下の式のとおり。
"""
import hashlib
import json
import math
import pathlib

from PIL import Image

HERE = pathlib.Path(__file__).resolve().parent
JOURNEY_DIR = HERE.parents[2]
CONTENT = JOURNEY_DIR / "content"
JOURNEY = "sri_lanka"
PREFIX = "lk"
CHECKED = "2026-12-08"
CITIES = ["anuradhapura", "sigiriya", "kandy", "ella", "tissamaharama", "galle"]

# 開始の旅行予算（ルピー）。balance:report で数えて決めた値（drafts/README.md の「予算」）。
INITIAL_BUDGET = 600000

# 街歩きの背景にする写真（都市ごとに本筋の地点1つ）。
BACKDROP = {
    "anuradhapura": "anuradhapura_ruwanwelisaya",
    "sigiriya": "sigiriya_rock",
    "kandy": "kandy_lake",
    "ella": "ella_nine_arch_bridge",
    "tissamaharama": "tissamaharama_dagoba",
    "galle": "galle_ramparts",
}

# 貸し自転車を置かない都市の自転車の判断（調査の記録の事実の出典 transitSources.bicycle とあわせて台帳に書く）。
NON_RENTAL_BIKE = {
    "kandy": {"status": "not_applicable",
              "reasonJa": "キャンディには貸し自転車を置かない（ゲームの設計）。旅行案内の町の回り方に貸し自転車の案内がなく、町は山に囲まれた丘の中にある。借りられる店が一つもないという意味ではない。"},
    "ella": {"status": "not_applicable",
             "reasonJa": "エラには貸し自転車を置かない（ゲームの設計）。旅行案内はスクーターを借りるのをすすめ、貸し自転車の案内がない。町は海抜1,000mを超える丘の中にある。借りられる店が一つもないという意味ではない。"},
    "tissamaharama": {"status": "not_applicable",
                      "reasonJa": "ティッサマハーラーマには貸し自転車を置かない（ゲームの設計）。旅行案内に貸し自転車の店や宿の貸し出しの記載がなく、ほかの資料も見つからなかった。借りられる店が一つもないという意味ではない。"},
    "galle": {"status": "not_applicable",
              "reasonJa": "ゴールには貸し自転車を置かない（ゲームの設計）。旅行案内に貸し自転車の記載がなく、町の回り方はトゥクトゥクか歩きをすすめ、砦の中は歩いて回れる。借りられる店が一つもないという意味ではない。"},
}

WALK_LIMIT_M = 5000
WALK_M_PER_MIN = 75
TUK_MIN_M = 1000
BIKE_LIMIT_M = 15000
BIKE_MIN_GAIN = 10

WV_THREE_WHEELER = {
    "publisher": "Wikivoyage",
    "title": "Sri Lanka（版 oldid=5450494）",
    "url": "https://en.wikivoyage.org/w/index.php?title=Sri_Lanka&oldid=5450494",
    "checkedAt": "2026-12-07",
    "claimType": "documented_fact",
    "claimJa": "旅行案内（ウィキボヤージュ）では、三輪タクシー（スリーウィーラー。ほかの国ではトゥクトゥクと呼ぶ）はスリランカのどの通りにもいて、タクシーのように使える。外国人は高く言われることが多く、交渉してよくて1kmあたり Rs 70〜100。メーターがあれば入れてもらう。PickMe や Uber のアプリでも呼べる。",
}
NEWSFIRST_FARE = {
    "publisher": "News 1st（NewsFirst）",
    "title": "First Kilometer Fare for Three-Wheelers Raised to Rs. 110/-（2026-03-23）",
    "url": "https://english.newsfirst.lk/2026/3/23/first-kilometer-fare-for-three-wheelers-raised-to-rs-110",
    "checkedAt": "2026-12-07",
    "claimType": "documented_fact",
    "claimJa": "2026-03-23の記事。西部州の道路旅客輸送局の議長によると、燃料の値上がりに合わせた一時的な改定で、翌日から三輪タクシーの運賃を、最初の1km Rs 110、2km目からは1kmごとに Rs 90 にする。",
}
MODEL_PUBLISHER = "Dreamscape ゲーム編集"

# 出典の種類の書き方（デートの行き先の下書き）。
CLAIM_JA = {"documented_fact": "記録された事実", "interpretation": "解釈", "legend": "伝説", "hypothesis": "仮説"}
DESTINATIONS_HEAD = """# デートの行き先の下書き

段階4c（2026-12-09。[場面を1つにする](../../../docs/17_ONE_SCENE.md)）で行き先の欄（`::: destination`）と地点の `destinationIds` をなくしたとき、
この旅行編の台本とデータファイルから移した下書き。デートは、地図から行く場面（`# at:` のない `# scene`。地図の出来事と同じID）に書く。
ここの説明はその場面の台本の材料に、出典はデータファイルの場面の出典（`scenes` の `sources`）に使う。地図の予定のデート（`pending_content`）は、地点ごとにデータファイルに残してある。
"""


def fossgis(profile, label, city, count):
    return {
        "publisher": "FOSSGIS e.V.（routing.openstreetmap.de）／地図 © OpenStreetMap contributors（ODbL）",
        "title": f"{label}の経路計算 {profile}/table/v1（{city['nameJa']}の{count}地点）",
        "url": f"https://routing.openstreetmap.de/{profile}/table/v1/driving/",
        "checkedAt": CHECKED,
        "claimType": "hypothesis",
        "claimJa": f"地点の代表点どうしの{label}の道のりと時間を2026-12-08に計算した値。入口の位置・通行の規則・坂・混雑は考えていない。",
    }


WALK_MODEL = {
    "publisher": MODEL_PUBLISHER, "title": "徒歩の時間（ゲーム用の推定）",
    "url": "https://routing.openstreetmap.de/routed-foot/table/v1/driving/", "checkedAt": CHECKED, "claimType": "hypothesis",
    "claimJa": "徒歩の分は、FOSSGIS の徒歩の経路計算の道のりに、両端の点から道までの距離を足し、分速75mで割って1分単位で切り上げたゲーム用の推定。信号・坂・暑さ・入口からの歩きは考えていない。道のりが5kmを超える組には徒歩の経路を置かない。",
}
TUK_MODEL = {
    "publisher": MODEL_PUBLISHER, "title": "トゥクトゥク（三輪タクシー）の時間と料金（ゲーム用の推定）",
    "url": "https://english.newsfirst.lk/2026/3/23/first-kilometer-fare-for-three-wheelers-raised-to-rs-110", "checkedAt": CHECKED,
    "claimType": "hypothesis",
    "claimJa": "料金は、FOSSGIS の車の経路計算の道のりに、2026年3月の西部州の改定運賃（最初の1km Rs 110、その後1kmごとに Rs 90）を当て、Rs 10 単位で切り上げた1台（2人）分のゲーム用の値。ほかの州の運賃、外国人に高く言う値段、交渉は考えていない。時間は、車を探して値段を決める5分（仮定）に、道のり10kmまでを時速20km、10kmを超える部分を時速35km（どちらも仮定）で走る時間と、両端の地点の点から車の道までを歩く時間（分速75m）を足し、5分単位で切り上げた値。道のりが1km未満の組には置かない。",
}
BIKE_MODEL = {
    "publisher": MODEL_PUBLISHER, "title": "貸し自転車の時間（ゲーム用の推定）",
    "url": "https://routing.openstreetmap.de/routed-bike/table/v1/driving/", "checkedAt": CHECKED, "claimType": "hypothesis",
    "claimJa": "自転車の分は、FOSSGIS の自転車の経路計算の時間に、止めて鍵をかける5分を足し、5分単位で切り上げたゲーム用の推定。暑さ・坂・道の状態は考えていない。道のりが15kmを超える組と、歩くより10分以上早くならない組には置かない。",
}


def ceil_to(value, unit):
    return int(math.ceil(value / unit - 1e-9) * unit)


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def write_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def short(city_id, place_id):
    assert place_id.startswith(city_id + "_"), place_id
    return place_id[len(city_id) + 1:]


def photo_file(city_id, place_id):
    return CONTENT / "cities" / city_id / "photos" / "tourism" / JOURNEY / f"{place_id}.webp"


def tuk_fare(meters):
    km = meters / 1000
    return ceil_to(110 + 90 * max(0.0, km - 1), 10)


def tuk_minutes(meters, snap_meters):
    km = meters / 1000
    drive = min(km, 10) / 20 * 60 + max(0.0, km - 10) / 35 * 60
    return ceil_to(5 + drive + snap_meters / WALK_M_PER_MIN, 5)


def coordinate_source(place):
    lat, lon = place["latitude"], place["longitude"]
    return {
        "publisher": "OpenStreetMap", "title": f"{place['nameEn']} の地図の点",
        "url": f"https://www.openstreetmap.org/?mlat={lat}&mlon={lon}#map=17/{lat}/{lon}",
        "checkedAt": CHECKED, "claimType": "hypothesis",
        "claimJa": f"ゲームの地図の点。{place['coordinateNoteJa']} 入口や経路を測った点ではない。",
    }


class City:
    def __init__(self, city_id, index):
        self.id = city_id
        self.index = index
        self.spec = read_json(HERE / city_id / "city-spec.json")
        self.routing = read_json(HERE / city_id / "routing.json")
        assert self.spec["cityId"] == city_id
        self.hotel = self.spec["hotel"]
        self.places = self.spec["places"]
        self.map_ids = [p["id"] for p in self.routing["points"]]
        expected = [self.hotel["id"]] + [p["id"] for p in self.places if p.get("access") != "tour"]
        assert self.map_ids == expected, f"{city_id}: routing.json の地点が city-spec.json と違います。fetch-routes.py をやり直してください。"
        for p, place in zip(self.routing["points"], [self.hotel] + [p for p in self.places if p.get("access") != "tour"]):
            assert (p["latitude"], p["longitude"]) == (place["latitude"], place["longitude"]), f"{city_id}: {p['id']} の座標が変わりました。fetch-routes.py をやり直してください。"
        mains = [p for p in self.places if p["role"] == "main"]
        dates = [p for p in self.places if p["role"] == "date"]
        assert len(mains) == 4 and len(dates) == 6, f"{city_id}: 本筋4・デート6 ではありません"
        self.mains, self.dates = mains, dates
        self.tour_places = [p for p in self.places if p.get("access") == "tour"]
        self.source_refs = {}

    # --- 出典の台帳 -------------------------------------------------------
    def ref(self, key, source):
        if key in self.source_refs:
            assert self.source_refs[key] == source, key
        self.source_refs[key] = source
        return key

    def fact_refs(self, mode):
        refs = []
        for n, source in enumerate(self.spec["transitSources"].get(mode, []), 1):
            refs.append(self.ref(f"{mode}_{n}", source))
        return refs

    # --- 経路 ---------------------------------------------------------------
    def build_routes(self):
        n = len(self.map_ids)
        foot = self.routing["profiles"]["foot"]
        car = self.routing["profiles"]["car"]
        bike = self.routing["profiles"]["bike"]
        foot_src = fossgis("routed-foot", "徒歩", self.spec, n)
        car_src = fossgis("routed-car", "車", self.spec, n)
        bike_src = fossgis("routed-bike", "自転車", self.spec, n)
        walk_facts = self.fact_refs("walk")
        tuk_facts = self.fact_refs("tuk_tuk")
        bike_facts = self.fact_refs("bicycle")
        rental = self.spec.get("rental")
        routes, decisions = [], []
        self.walk_table = {}
        all_ids = [self.hotel["id"]] + [p["id"] for p in self.places]
        for place_id in all_ids:
            routes.append({"fromPlaceId": place_id, "toPlaceId": place_id, "mode": "walk", "minutes": 0, "cost": 0,
                           "estimation": "game_model", "sources": [WALK_MODEL]})
        sources_of = lambda refs: [self.source_refs[r] for r in refs]
        for i, a in enumerate(self.map_ids):
            for j, b in enumerate(self.map_ids):
                if i == j:
                    continue
                walk_m = foot["distances"][i][j]
                walk_minutes = None
                if walk_m is not None:
                    total = walk_m + foot["snapMeters"][i] + foot["snapMeters"][j]
                    if total <= WALK_LIMIT_M:
                        walk_minutes = max(1, ceil_to(total / WALK_M_PER_MIN, 1))
                        refs = [self.ref("walk_model", WALK_MODEL), self.ref("fossgis_foot", foot_src)] + walk_facts
                        routes.append({"fromPlaceId": a, "toPlaceId": b, "mode": "walk", "minutes": walk_minutes, "cost": 0,
                                       "estimation": "game_model", "sources": sources_of(refs)})
                self.walk_table[(a, b)] = walk_minutes
                # トゥクトゥク
                car_m = car["distances"][i][j]
                base = tuk_facts + [self.ref("wv_three_wheeler", WV_THREE_WHEELER)]
                if car_m is None:
                    decisions.append(self.decision(a, b, "tuk_tuk", "inconclusive",
                                                   "車の経路計算で道が見つからなかった。トゥクトゥクで行けないという意味ではない。", base + [self.ref("fossgis_car", car_src)]))
                elif car_m < TUK_MIN_M:
                    decisions.append(self.decision(a, b, "tuk_tuk", "not_suitable",
                                                   f"車の道のりが1km未満（約{round(car_m, -1):.0f}m）で、歩いて行ける。トゥクトゥクが走っていないという意味ではない。",
                                                   base + [self.ref("fossgis_car", car_src), self.ref("tuk_model", TUK_MODEL)]))
                else:
                    refs = base + [self.ref("newsfirst_fare", NEWSFIRST_FARE), self.ref("fossgis_car", car_src), self.ref("tuk_model", TUK_MODEL)]
                    routes.append({"fromPlaceId": a, "toPlaceId": b, "mode": "tuk_tuk", "minutes": tuk_minutes(car_m, car["snapMeters"][i] + car["snapMeters"][j]), "cost": tuk_fare(car_m),
                                   "estimation": "game_model", "sources": sources_of(refs)})
                    decisions.append(self.decision(a, b, "tuk_tuk", "available",
                                                   f"町のどこでも拾える乗り物。車の道のり約{car_m / 1000:.1f}km。時間と料金はゲーム用の推定（メーターの運賃の式）。", refs))
                # 自転車
                if rental:
                    bike_m = bike["distances"][i][j]
                    refs = bike_facts + [self.ref("fossgis_bike", bike_src), self.ref("bike_model", BIKE_MODEL)]
                    if bike_m is None:
                        decisions.append(self.decision(a, b, "bicycle", "inconclusive", "自転車の経路計算で道が見つからなかった。", refs))
                        continue
                    bike_minutes = ceil_to(bike["durations"][i][j] / 60 + 5, 5)
                    if bike_m > BIKE_LIMIT_M:
                        decisions.append(self.decision(a, b, "bicycle", "not_suitable",
                                                       f"自転車の道のりが15kmを超える（約{bike_m / 1000:.1f}km）。ゲームではトゥクトゥクで行く。", refs))
                    elif walk_minutes is not None and bike_minutes > walk_minutes - BIKE_MIN_GAIN:
                        decisions.append(self.decision(a, b, "bicycle", "not_suitable",
                                                       "歩くのとの差が10分未満（ゲームの時間で比べた結果）。自転車で行けないという意味ではない。", refs))
                    else:
                        routes.append({"fromPlaceId": a, "toPlaceId": b, "mode": "bicycle", "minutes": bike_minutes, "cost": 0,
                                       "estimation": "game_model", "sources": sources_of(refs)})
                        decisions.append(self.decision(a, b, "bicycle", "available",
                                                       f"宿で借りた自転車で走る。道のり約{bike_m / 1000:.1f}km。時間はゲーム用の推定。", refs))
                else:
                    policy = NON_RENTAL_BIKE[self.id]
                    decisions.append(self.decision(a, b, "bicycle", policy["status"], policy["reasonJa"], bike_facts))
        self.routes, self.decisions = routes, decisions

    def decision(self, a, b, mode, status, reason, refs):
        assert refs, (a, b, mode)
        return {"fromPlaceId": a, "toPlaceId": b, "mode": mode, "status": status, "checkedAt": CHECKED, "reasonJa": reason,
                "sourceRefs": list(dict.fromkeys(refs))}

    # --- 地点・出来事 -------------------------------------------------------
    def event_id(self, place):
        kind = "main" if place["role"] == "main" else "date"
        return f"{PREFIX}_{self.id}_{kind}_{short(self.id, place['id'])}"

    def build_places(self):
        hotel = self.hotel
        places = [{
            "id": hotel["id"], "cityId": self.id, "nameJa": hotel["nameJa"], "nameEn": hotel["nameEn"],
            "latitude": hotel["latitude"], "longitude": hotel["longitude"], "backgroundId": f"{PREFIX}_bg_{self.id}_hotel",
            "sources": hotel["sources"],
        }]
        events = []
        for place in self.places:
            entry = {"id": place["id"], "cityId": self.id, "nameJa": place["nameJa"], "nameEn": place["nameEn"],
                     "descriptionJa": place["descriptionJa"], "latitude": place["latitude"], "longitude": place["longitude"],
                     "backgroundId": f"{PREFIX}_bg_{place['id']}", "photoAssetId": f"{PREFIX}_img_{place['id']}"}
            if place.get("openingWindows"):
                entry["openingWindows"] = place["openingWindows"]
            if place.get("closedWeekdays"):
                entry["closedWeekdays"] = place["closedWeekdays"]
            if place.get("access") == "tour":
                entry["access"] = "tour"
            entry["sources"] = [coordinate_source(place)] + place["sources"]
            places.append(entry)
            event = place["event"]
            events.append({"id": self.event_id(place), "cityId": self.id, "placeId": place["id"], "titleJa": event["titleJa"],
                           "activityMinutes": event["activityMinutes"], "contentStatus": "pending_content",
                           "admissionCost": event["admissionCost"]})
        self.travel_places, self.events = places, events

    def build_tour(self):
        tour = self.spec.get("tour")
        if not tour:
            assert not self.tour_places, f"{self.id}: ツアー専用の地点があるのにツアーがない"
            return None
        assert len(self.tour_places) == 1
        event_ids = {self.event_id(p) for p in self.places}
        for step in tour["steps"]:
            if step["kind"] == "event":
                assert step["eventId"] in event_ids, step["eventId"]
            else:
                assert step["toPlaceId"] in {self.hotel["id"]} | {p["id"] for p in self.tour_places}, step["toPlaceId"]
        return {"schemaVersion": 1, "id": tour["id"], "cityId": self.id, "titleJa": tour["titleJa"], "summaryJa": tour["summaryJa"],
                "steps": tour["steps"], "offers": tour["offers"]}

    def settings(self):
        notes = ["準備中の都市。"]
        if self.index == 0:
            notes.append("開始の旅行予算は旅の初めに一度だけで、都市の間で残りを引き継ぐ。")
        else:
            notes.append("前の都市の旅行予算を引き継ぎ、新しいお金は足さない。")
        notes.append(f"宿は架空で、宿泊費0はゲームの仕様（{self.hotel['noteJa']}）。")
        notes.append("徒歩・トゥクトゥク・自転車の時間と料金は、OpenStreetMap の経路計算からのゲーム用の推定（出典は経路と交通判断台帳 transit）。")
        notes.append("入場料は外国人2人分（ドル建ての券は1ドル＝Rs 333で換算し、Rs 100 単位で切り上げ）。")
        settings = {"initialBudget": INITIAL_BUDGET if self.index == 0 else 0, "hotelPlaceId": self.hotel["id"], "lodgingCost": 0,
                    "retryMinutes": 15}
        if self.tour_places:
            settings["tourPhotoAssetId"] = f"{PREFIX}_img_{self.tour_places[0]['id']}"
        rental = self.spec.get("rental")
        if rental:
            settings["rentals"] = [{"modeId": "bicycle", "placeIds": rental["placeIds"], "cost": rental["cost"], "sources": rental["sources"]}]
            notes.append(f"自転車は宿で2台借りる（{self.spec['nameJa']}にいる間、Rs {rental['cost']:,}）。")
        settings["notes"] = "".join(notes)
        return settings

    def data_file(self):
        self.build_places()
        self.build_routes()
        data = {
            "schemaVersion": 1,
            "city": {"schemaVersion": 1, "id": self.id, "countryCode": "LK", "nameJa": self.spec["nameJa"], "themeJa": self.spec["themeJa"],
                     "landmarkIdsPlanned": [p["id"] for p in self.mains], "productionStatus": "prototype",
                     "backdropAssetId": f"{PREFIX}_img_{BACKDROP[self.id]}"},
            "travel": {"cityId": self.id, "places": self.travel_places, "routes": self.routes, "events": self.events},
            "travelSettings": self.settings(),
            "transit": {"schemaVersion": 2, "cityId": self.id, "sourceRefs": self.source_refs, "decisions": self.decisions},
        }
        tour = self.build_tour()
        if tour:
            data["tours"] = [tour]
        return data

    def destination_notes(self):
        """この都市のデートの行き先の下書き（場面の台本の材料と出典）。"""
        lines = [f"## {self.spec['nameJa']}（`{self.id}`）", ""]
        for p in self.dates:
            d = p["destination"]
            lines += [f"### {d['nameJa']}（{p['nameEn']}）", "", f"- ID：`{p['id']}`", f"- 地点：`{p['id']}`（{p['nameJa']}）",
                      f"- 背景：`{PREFIX}_bg_{p['id']}`", f"- 説明：{d['descriptionJa']}", "- 出典："]
            lines += [f"  - {f['publisher']}「{f['title']}」<{f['url']}>（確認 {f['checkedAt']}・{CLAIM_JA[f['claimType']]}）：{f['claimJa']}"
                      for f in p["facts"]]
            lines.append("")
        return lines

    # --- 写真・観察 -----------------------------------------------------------
    def assets_and_backgrounds(self):
        assets, backgrounds = [], {}
        for p in self.places:
            photo = p["photo"]
            file = photo_file(self.id, p["id"])
            with Image.open(file) as image:
                width, height = image.size
                assert image.format == "WEBP", file
            if (width, height) != (photo["width"], photo["height"]):
                print(f"  注意: {p['id']} の写真の大きさを {photo['width']}×{photo['height']} から実物の {width}×{height} に直した")
            asset_id = f"{PREFIX}_img_{p['id']}"
            assets.append({"id": asset_id, "path": f"assets/tourism/{JOURNEY}/{p['id']}.webp", "width": width, "height": height,
                           "altJa": photo["altJa"], "isPlaceholder": False, "sourceUrl": photo["sourceUrl"], "licenseName": photo["licenseName"],
                           "licenseUrl": photo["licenseUrl"], "creditJa": photo["creditJa"], "modificationJa": photo["modificationJa"],
                           "checkedAt": photo["checkedAt"]})
            backgrounds[f"{PREFIX}_bg_{p['id']}"] = {"nameJa": p["nameJa"], "captionJa": photo["captionJa"], "fallback": "neutral",
                                                     "imageAssetId": asset_id}
        backgrounds[f"{PREFIX}_bg_{self.id}_hotel"] = {"nameJa": self.hotel["nameJa"], "captionJa": f"{self.spec['nameJa']} ／ 架空の宿",
                                                       "fallback": "neutral"}
        return assets, backgrounds

    def observations(self):
        clues, images, provenance = [], {}, {}
        for p in self.mains:
            file = photo_file(self.id, p["id"])
            images[p["id"]] = {"path": f"assets/tourism/{JOURNEY}/{p['id']}.webp",
                               "sha256": hashlib.sha256(file.read_bytes()).hexdigest()}
            assert 2 <= len(p["observations"]) <= 4, p["id"]
            for n, obs in enumerate(p["observations"], 1):
                region = obs["region"]
                assert 0 <= region["x"] and 0 <= region["y"] and region["width"] > 0 and region["height"] > 0
                assert region["x"] + region["width"] <= 1.0001 and region["y"] + region["height"] <= 1.0001, (p["id"], n)
                clue_id = f"{PREFIX}_obs_{p['id']}_{n:02d}"
                fact_id = f"{PREFIX}_fact_{p['id']}_{n:02d}"
                clues.append({"id": clue_id, "landmarkId": p["id"], "kind": "hotspot", "titleJa": obs["titleJa"],
                              "descriptionJa": obs["descriptionJa"], "factId": fact_id, "relatedQuestionIds": [], "region": region,
                              "sources": obs["sources"]})
                provenance[clue_id] = {"cityId": self.id, "sourceFactId": fact_id, "reliability": obs["reliability"],
                                       "needsFurtherResearch": False, "visualEvidence": obs["visualEvidenceJa"]}
        return clues, images, provenance


def manifest(cities):
    return {
        "schemaVersion": 1, "order": 60, "id": JOURNEY, "nameJa": "スリランカ編", "status": "preparing",
        "cities": [{"id": c.id, "nameJa": c.spec["nameJa"]} for c in cities],
        "currency": {"code": "LKR", "symbol": "Rs ", "unitJa": "スリランカ・ルピー", "unit": "whole"},
        "initialBudget": INITIAL_BUDGET, "startWeekday": 0,
        "initialState": {"affection": 0, "trust": 0, "spark": 0, "romanceStage": 1, "confessionStatus": "none"},
        "cityPlan": {"lodgingCost": 0, "mainTourismCount": 4, "dateCount": 6},
        "cityTransition": "manual", "farePartySize": 2, "intercityModes": ["train", "car"],
        "transportModes": [
            {"id": "tuk_tuk", "nameJa": "トゥクトゥク", "movingJa": "トゥクトゥクで移動中", "kind": "three_wheeler"},
            {"id": "bicycle", "nameJa": "自転車", "movingJa": "自転車で移動中", "kind": "bicycle", "rental": True},
        ],
        "authoring": {"eventPrefix": PREFIX, "observationFile": f"journeys/{JOURNEY}/authoring/drafts/observation-cards.json",
                      "imageDirectory": f"assets/tourism/{JOURNEY}"},
    }


def main():
    cities = [City(city_id, index) for index, city_id in enumerate(CITIES)]
    all_assets, all_backgrounds = [], {}
    all_clues, all_images, all_provenance = [], {}, {}
    for city in cities:
        write_json(CONTENT / "cities" / city.id / f"{city.id}.data.json", city.data_file())
        assets, backgrounds = city.assets_and_backgrounds()
        all_assets += assets
        all_backgrounds.update(backgrounds)
        clues, images, provenance = city.observations()
        all_clues += clues
        all_images.update(images)
        all_provenance.update(provenance)
        counts = {}
        for d in city.decisions:
            counts.setdefault(d["mode"], {}).setdefault(d["status"], 0)
            counts[d["mode"]][d["status"]] += 1
        walks = sum(1 for r in city.routes if r["mode"] == "walk" and r["fromPlaceId"] != r["toPlaceId"])
        print(city.id, "徒歩", walks, counts)
    write_json(CONTENT / "manifest.json", manifest(cities))
    write_json(CONTENT / "journey.data.json", {"schemaVersion": 1, "catalogs": {
        "romance/presentation.json": {"schemaVersion": 1, "backgrounds": all_backgrounds},
        "tourism/catalog.json": {"schemaVersion": 1, "assets": all_assets},
    }})
    write_json(JOURNEY_DIR / "authoring" / "drafts" / "observation-cards.json",
               {"schemaVersion": 1, "clues": all_clues, "images": all_images, "provenance": all_provenance})
    # 都市はIDの順。
    notes = [DESTINATIONS_HEAD] + [line for city in sorted(cities, key=lambda c: c.id) for line in city.destination_notes()]
    (JOURNEY_DIR / "authoring" / "date_destinations.md").write_text("\n".join(notes).rstrip("\n") + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
