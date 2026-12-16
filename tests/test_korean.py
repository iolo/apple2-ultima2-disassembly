import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import korean as ko


def read(name):
    return list(map(json.loads, (ko.K / name).read_text().splitlines()))


class Catalog(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows = read("source.jsonl")
        cls.drafts = read("ko.jsonl")
        cls.text = ko.validate(cls.rows, cls.drafts)

    def test_selection(self):
        hits = ko.reconcile(self.rows)
        self.assertIn("MI.SYSTEM/016D", hits)
        self.assertIn("PLY/TLK.21/1", hits)
        self.assertIn("CREATE/6017", hits)
        self.assertNotEqual(self.text["PLY/TLK.32/1"], self.text["SPACE/TLK.32/1"])
        self.assertNotEqual(self.text["PLY/TLK.41/1"], self.text["SPACE/TLK.41/1"])
        self.assertEqual(sum(r["kind"] == "talk" for r in self.rows), 70)
        self.assertEqual(sum(r["kind"] == "item" for r in self.rows), 57)

    def test_page_boundaries(self):
        pages = {}
        for row in self.rows:
            if "/TLK." in row["path"]:
                page = pages.setdefault(row["path"], bytearray())
                self.assertEqual(len(page), row["offset"])
                page.extend(bytes.fromhex(row["raw"]))
        baseline = json.loads((ko.K / "baseline.json").read_text())
        self.assertEqual(len(pages), 17)
        for path, page in pages.items():
            self.assertEqual(len(page), 256)
            self.assertEqual(page[0], 0)
            self.assertEqual(ko.digest(page), baseline["payloads"][path])

    def test_reject_catalog_damage(self):
        first, *rest = self.drafts
        for bad in [
            rest,
            self.drafts + [first],
            *[
                rest + [first | edit]
                for edit in [
                    {"id": "MI.SYSTEM/016D"},
                    {"id": "old"},
                    {"source": "old"},
                    {"ko": "가"},
                    {"ko": "가\r\r"},
                    {"ko": "\u1100\u1161\r"},
                    {"ko": "{name}\r"},
                    {"ko": "가\0\r"},
                    {"ko": "나\t\r"},
                ]
            ],
        ]:
            with self.assertRaises(ValueError):
                ko.validate(self.rows, bad)

    def test_keys_and_quantities(self):
        for key in ("PLY/TLK.11/4", "MI.HELLO/6315", "ULTIMA.II.OBJ/5D0E"):
            d = next(row for row in self.drafts if row["id"] == key)
            with self.assertRaises(ValueError):
                ko.validate(
                    self.rows,
                    [
                        d
                        | {
                            "ko": d["ko"]
                            .replace("9", "8")
                            .replace("P", "K")
                            .replace("100", "10")
                        }
                    ],
                )

    def test_composed_widths(self):
        self.assertGreater(len(ko.previews(self.rows, self.text)), 150)
        for key in (
            "CREATE/60B2",
            "MI.HELLO/633D",
            "STD.SUBS.OBJ/4502",
            "PLY/STARS.OBJ/893E",
            "ULTIMA.II.OBJ/7FD1",
        ):
            with self.assertRaises(ValueError):
                ko.previews(self.rows, self.text | {key: "가" * 41})
        self.assertEqual(
            ko.layout("가나\n다\r라\b마\x07", 4, height=2), (["가나", "  다", "마"], 1)
        )
        self.assertEqual(ko.layout("가" * 39 + "\r나", 40)[0], ["가" * 39 + "나"])
        self.assertEqual(ko.encoded_size("가a\r"), 4)

    def test_estimate(self):
        s = ko.measure(self.rows, self.text)
        self.assertEqual(s, json.loads((ko.K / "estimate.json").read_text()))
        self.assertEqual(s["font_bytes"], 8 * s["live_syllables"])
        self.assertGreater(s["sign_only"], 0)

    def test_review_files(self):
        text = (ko.K / "packet.md").read_text()
        title, _, approval, body = text.split("\n", 3)
        self.assertEqual(approval, "Review SHA-256 " + ko.revision(title + "\n" + body))

    def test_gate(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(ko, "K", Path(tmp)):
            packet = ko.K / "packet.md"
            packet.write_text("body")
            review = ko.K / "review.md"
            for state in ("Pending", "Approved SHA-256 stale"):
                review.write_text(state)
                with self.assertRaises(ValueError):
                    ko.require_approval("test", "body", {})
            review.write_text("Approved SHA-256 test")
            ko.require_approval("test", "body", {})
            packet.write_text("altered")
            with self.assertRaises(ValueError):
                ko.require_approval("test", "body", {})


class Native(unittest.TestCase):
    def test_ordinals(self):
        import korean_build as build

        chars = "".join(chr(0xAC00 + i) for i in range(548))
        for i, encoded in [
            (0, "60"),
            (157, "fd"),
            (158, "fe00"),
            (413, "feff"),
            (414, "ff00"),
            (547, "ff85"),
        ]:
            self.assertEqual(build.encode(chars[i], chars).hex(), encoded)
        text = "ABC 3!\x07\r\n" + chars
        self.assertEqual(build.decode(build.encode(text, chars), chars), text)
        for data in [b"\0", b"\t", b"\xfe", b"\xff", b"\xff\x86"]:
            with self.assertRaises(ValueError):
                build.decode(data, chars)

    def test_extents(self):
        import korean_build as build

        self.assertEqual(build.record(bytes(255))[0], 255)
        self.assertEqual(build.record(bytes(256))[:2], bytes(2))
        for size in (0, 512):
            with self.assertRaises(ValueError):
                build.record(bytes(size))
        for i, p in [
            (0, 0xD400),
            (383, 0xDFF8),
            (384, 0xB300),
            (511, 0xB6F8),
            (512, 0x9500),
            (547, 0x9618),
        ]:
            self.assertEqual(build.glyph_addr(i), p)

    def test_bitmap(self):
        import korean_build as build

        path = ko.BASE / ko.IMAGE
        if not path.exists():
            self.skipTest("Build English baseline for bitmap test")
        data = bytearray(path.read_bytes())
        self.assertEqual(build.inventory(data)["free_blocks"], 856)
        data[3072] ^= 128
        with self.assertRaises(ValueError):
            build.inventory(data)
