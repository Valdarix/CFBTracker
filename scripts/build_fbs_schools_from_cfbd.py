import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INPUT_PATH = ROOT / "data" / "cfbd_fbs.json"
TEAMS_PATH = ROOT / "data" / "cfbd_teams.json"
GRAPHQL_PATH = ROOT / "data" / "cfbd_graphql.json"
OUTPUT_PATH = ROOT / "data" / "fbs_schools.json"


def normalize(value):
    if not value:
        return ""
    return str(value).strip().lower()


def load_teams_index():
    if not TEAMS_PATH.exists():
        return {}
    raw = json.loads(TEAMS_PATH.read_text())
    if not isinstance(raw, list):
        return {}
    index = {}
    for item in raw:
        school = item.get("school")
        abbr = item.get("abbreviation")
        if school:
            index[normalize(school)] = item
        if abbr:
            index[normalize(abbr)] = item
    return index


def load_graphql_index():
    if not GRAPHQL_PATH.exists():
        return {}
    raw = json.loads(GRAPHQL_PATH.read_text())
    if not isinstance(raw, dict):
        return {}
    data = raw.get("data", {})
    teams = data.get("historicalTeams") or data.get("teams") or []
    if not isinstance(teams, list):
        return {}
    index = {}
    for item in teams:
        school = item.get("school")
        abbr = item.get("abbreviation")
        if school:
            index[normalize(school)] = item
        if abbr:
            index[normalize(abbr)] = item
    return index


def main():
    if not INPUT_PATH.exists():
        raise SystemExit(
            f"Missing {INPUT_PATH}.\n"
            "Download CFBD FBS teams JSON first (see data/README.md)."
        )

    raw = json.loads(INPUT_PATH.read_text())
    if not isinstance(raw, list):
        hint = ""
        if isinstance(raw, dict) and raw.get("message"):
            hint = f"\\nCFBD message: {raw.get('message')}"
        raise SystemExit(
            "Expected a JSON list of teams in data/cfbd_fbs.json."
            " It looks like the file is not a list."
            + hint
        )

    teams_index = load_teams_index()
    graphql_index = load_graphql_index()

    schools = []
    for item in raw:
        school_name = item.get("school")
        abbr = item.get("abbreviation")
        mascot = item.get("mascot")
        primary = item.get("color")
        secondary = item.get("alt_color")

        lookup = None
        if school_name:
            lookup = teams_index.get(normalize(school_name))
        if lookup is None and abbr:
            lookup = teams_index.get(normalize(abbr))

        gql_lookup = None
        if school_name:
            gql_lookup = graphql_index.get(normalize(school_name))
        if gql_lookup is None and abbr:
            gql_lookup = graphql_index.get(normalize(abbr))

        city = None
        state = None
        if lookup and isinstance(lookup.get("location"), dict):
            city = lookup["location"].get("city")
            state = lookup["location"].get("state")

        if not primary and lookup:
            primary = lookup.get("color")
        if not secondary and lookup:
            secondary = lookup.get("alt_color")
        if not mascot and lookup:
            mascot = lookup.get("mascot")

        if not primary and gql_lookup:
            primary = gql_lookup.get("color")
        if not secondary and gql_lookup:
            secondary = gql_lookup.get("altColor")
        if not mascot and gql_lookup:
            mascot = gql_lookup.get("mascot")

        logo_url = None
        if gql_lookup and isinstance(gql_lookup.get("images"), list):
            images = [img for img in gql_lookup["images"] if isinstance(img, str)]
            if images:
                logo_url = images[0]

        schools.append(
            {
                "name": school_name,
                "abbreviation": abbr,
                "mascot": mascot,
                "city": city,
                "state": state,
                "primaryColor": primary,
                "secondaryColor": secondary,
                "logoUrl": logo_url,
                "isActive": True
            }
        )

    # Filter out any invalid entries
    schools = [s for s in schools if s["name"]]

    OUTPUT_PATH.write_text(json.dumps(schools, indent=2))
    print(f"Wrote {len(schools)} schools to {OUTPUT_PATH}")


if __name__ == "__main__":
    main()
