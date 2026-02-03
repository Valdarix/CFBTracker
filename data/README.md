# Seed Data

This folder contains starter seed data for the tracker.

- `fbs_conferences.json`: Base FBS conference list. You can edit or expand freely.
- `fbs_schools.json`: FBS schools used for seeding. We recommend generating this from the CFBD API so names/abbreviations/colors are accurate.
- `ncaa_records.json`: Example NCAA baseline records. This file is included for future record seeding once record tables are added.

## Generate FBS schools from CFBD

1. Download the CFBD FBS teams list to `data/cfbd_fbs.json`:

```bash
export CFBD_API_KEY="YOUR_KEY_HERE"
curl -L "https://api.collegefootballdata.com/teams/fbs" \
  -H "Authorization: Bearer $CFBD_API_KEY" \
  -o data/cfbd_fbs.json
```

2. Download the full teams list for city/state and colors:

```bash
curl -L "https://api.collegefootballdata.com/teams" \
  -H "Authorization: Bearer $CFBD_API_KEY" \
  -o data/cfbd_teams.json
```

3. Download GraphQL team data for alt colors + logos:

```bash
curl -L "https://api.collegefootballdata.com/graphql" \\
  -H "Content-Type: application/json" \\
  -H "Authorization: Bearer $CFBD_API_KEY" \\
  --data '{\"query\":\"{ historicalTeams(classification: FBS) { school abbreviation mascot color altColor images } }\"}' \\
  -o data/cfbd_graphql.json
```

4. Build the seed file:

```bash
python3 scripts/build_fbs_schools_from_cfbd.py
```

This writes `data/fbs_schools.json` with:
- name
- abbreviation
- mascot
- city
- state
- primaryColor
- secondaryColor
- logoUrl

If you want a different source than CFBD, drop a JSON with those fields in `data/cfbd_fbs.json` and re-run the script.
