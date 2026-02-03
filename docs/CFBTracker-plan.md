# CFBTracker Implementation Plan & Backlog

## Summary
Build a local‑first, self‑hosted Next.js + Prisma + Postgres application that supports multiple dynasties with separate data. Data entry is season‑totals‑only and optimized for fast, grid‑style editing. NCAA FBS schools/conferences are seeded but fully editable per dynasty. Records and dashboards are auto‑calculated. Initial release is phased for fast delivery and full spreadsheet parity.

## Phase 0 — Project Foundation
1. **Scaffold Next.js + Tailwind + Prisma project**
   - Acceptance:
     - App boots locally (`/` renders).
     - Tailwind configured and usable.
     - Prisma initialized with Postgres connection.

2. **Define Prisma schema (core models)**
   - Acceptance:
     - Core entities defined: Dynasty, Season, School, Conference, ConferenceMembership, TeamSeason, Player, PlayerSeason, Recruit, Game, Award.
     - `dynasty_id` present on dynasty‑scoped entities.
     - Migrations run successfully.

3. **Seed data foundation**
   - Acceptance:
     - Seed scripts for FBS schools, conferences, NCAA baseline records.
     - `prisma db seed` creates initial data.

4. **App layout + navigation shell**
   - Acceptance:
     - Left nav with links: Dynasties, Dashboard, Seasons, Players, Recruiting, Records, Settings.
     - Dynasty selector placeholder.

## Phase 1 — Core MVP (Spreadsheet Parity – Daily Use)
5. **Dynasty CRUD**
   - Acceptance:
     - Create, list, edit, delete dynasties.
     - Selecting a dynasty scopes all data.

6. **Schools + Conferences UI (per‑dynasty editable)**
   - Acceptance:
     - Editable grid for schools and conferences.
     - Add/edit/delete.
     - Changes are dynasty‑scoped.

7. **Conference membership by season**
   - Acceptance:
     - UI to assign schools to conferences per season.
     - Stored in `ConferenceMembership`.

8. **Seasons CRUD**
   - Acceptance:
     - Create/list seasons per dynasty.
     - Season detail page with tabs.

9. **Team Season Entry (grid)**
   - Acceptance:
     - Season tab for team stats entry (mirrors `Team` sheet columns).
     - Inline editable grid with copy/paste.
     - Autosave per row.

10. **Schedule Entry (user team only)**
    - Acceptance:
      - Season tab for schedule (Week, Opponent, Location, Result, Score, Opponent Rank).
      - Derived W/L display for user team.

11. **Player Season Stats (grid)**
    - Acceptance:
      - Season tab for player stats (full stat set from year tabs).
      - Player typeahead + auto‑create if missing.

12. **Recruiting Entry (grid)**
    - Acceptance:
      - Season tab with recruit fields (name, stars, ranks, position, dev, etc).
      - Works for multiple schools.

13. **Awards Entry (grid)**
    - Acceptance:
      - Season tab for awards (Heisman, POY, positional awards, etc).
      - Winner linked to player + school where applicable.

14. **Team/Season Dashboard**
    - Acceptance:
      - W/L, PPG, points allowed, diff.
      - Top passing/rushing/receiving leaders.
      - Season summary for selected dynasty + season.

15. **CSV Export (core tables)**
    - Acceptance:
      - Export TeamSeason, PlayerSeason, Recruiting, Schedule, Awards.

## Phase 2 — Full Spreadsheet Parity
16. **Transfers tracking**
    - Acceptance:
      - Transfers tab for season with from/to school, player, year.

17. **Graduates tracking**
    - Acceptance:
      - Graduates tab for season with class year, draft result.

18. **All‑Americans + All‑Conference**
    - Acceptance:
      - Honors tab for season.
      - Supports offense/defense/ST + team level.

19. **pWAR tracking**
    - Acceptance:
      - Field on PlayerSeason or separate table.
      - Grid entry + leaderboard view.

20. **School + Dynasty Records (auto‑calc)**
    - Acceptance:
      - Records engine computes leaderboards from stats.
      - Record definitions editable.

21. **NCAA baseline records**
    - Acceptance:
      - Baseline NCAA record list included and displayed alongside dynasty records.
      - Baseline is read‑only.

22. **Rivalry Index**
    - Acceptance:
      - Rivalry list with trophy + teams + meeting counts.
      - Dynasty‑specific updates to meetings in dynasty.

## Phase 3 — Quality + Expansion
23. **Bulk data tools**
    - Acceptance:
      - CSV import for at least TeamSeason + PlayerSeason.

24. **Advanced dashboards**
    - Acceptance:
      - Player analytics (career stats, trends, best seasons).
      - Recruiting momentum (stars per class, position group balance).
      - Records highlights.

25. **Prep for multi‑user auth (future‑safe)**
    - Acceptance:
      - Data models include `created_by`/`owner_id` hooks.
      - Auth can be added without migration rewrites.
