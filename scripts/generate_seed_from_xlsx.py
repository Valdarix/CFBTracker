import json
import re
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
XLSX_PATH = ROOT / "tracker.xlsx"
OUTPUT_PATH = ROOT / "data" / "fbs_schools.json"
SHEET_NAMES = {"Rivalry Index", "Team Achievements"}

ABBR_RE = re.compile(r"^[A-Z0-9]{2,5}$")


def col_letters_to_index(letters: str) -> int:
    idx = 0
    for ch in letters:
        idx = idx * 26 + (ord(ch) - 64)
    return idx - 1


def read_shared_strings(z: zipfile.ZipFile):
    if "xl/sharedStrings.xml" not in z.namelist():
        return []
    with z.open("xl/sharedStrings.xml") as f:
        sst = []
        text_parts = []
        for event, elem in ET.iterparse(f, events=("start", "end")):
            tag = elem.tag.split("}")[-1]
            if event == "end" and tag == "t":
                if elem.text:
                    text_parts.append(elem.text)
            elif event == "end" and tag == "si":
                sst.append("".join(text_parts))
                text_parts = []
                elem.clear()
        return sst


def sheet_map(z: zipfile.ZipFile):
    wb = ET.fromstring(z.read("xl/workbook.xml"))
    ns = {"a": wb.tag.split("}")[0].strip("{")}
    sheets = []
    for sheet in wb.findall(".//a:sheet", ns):
        name = sheet.attrib.get("name")
        r_id = sheet.attrib.get(
            "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id"
        )
        sheets.append((name, r_id))

    rels = ET.fromstring(z.read("xl/_rels/workbook.xml.rels"))
    relmap = {
        rel.attrib["Id"]: rel.attrib["Target"]
        for rel in rels.findall(
            ".//{http://schemas.openxmlformats.org/package/2006/relationships}Relationship"
        )
    }

    out = {}
    for name, r_id in sheets:
        target = relmap.get(r_id)
        if not target:
            continue
        if not target.startswith("xl/"):
            target = "xl/" + target
        out[name] = target
    return out


def cell_value(cell, shared_strings):
    t = cell.attrib.get("t")
    v = cell.find("{http://schemas.openxmlformats.org/spreadsheetml/2006/main}v")
    if t == "s":
        if v is None or v.text is None:
            return ""
        idx = int(v.text)
        return shared_strings[idx] if idx < len(shared_strings) else ""
    if t == "b":
        return True if v is not None and v.text == "1" else False
    if t == "inlineStr":
        is_elem = cell.find(
            "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}is"
        )
        if is_elem is not None:
            t_elem = is_elem.find(
                "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}t"
            )
            return t_elem.text if t_elem is not None else ""
        return ""
    if t == "str":
        return v.text if v is not None else ""
    return v.text if v is not None else ""


def main():
    if not XLSX_PATH.exists():
        raise SystemExit(f"Missing {XLSX_PATH}")

    with zipfile.ZipFile(XLSX_PATH) as z:
        shared_strings = read_shared_strings(z)
        sheets = sheet_map(z)

        abbreviations = set()
        for sheet_name in SHEET_NAMES:
            sheet_path = sheets.get(sheet_name)
            if not sheet_path or sheet_path not in z.namelist():
                continue
            with z.open(sheet_path) as f:
                for event, elem in ET.iterparse(f, events=("end",)):
                    if elem.tag.split("}")[-1] != "row":
                        continue
                    for cell in elem.findall(
                        "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}c"
                    ):
                        val = cell_value(cell, shared_strings)
                        if not isinstance(val, str):
                            continue
                        val = val.strip()
                        if ABBR_RE.match(val):
                            abbreviations.add(val)
                    elem.clear()

    # Build seed list with placeholders for names.
    schools = [
        {
            "name": abbr,
            "abbreviation": abbr
        }
        for abbr in sorted(abbreviations)
    ]

    OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT_PATH.write_text(json.dumps(schools, indent=2))
    print(f"Wrote {len(schools)} schools to {OUTPUT_PATH}")


if __name__ == "__main__":
    main()
