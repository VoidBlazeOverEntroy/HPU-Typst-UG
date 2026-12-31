import re
import tomllib
import unittest

from test_template import ROOT, compact, compile_source


class ExampleTest(unittest.TestCase):
    def test_public_example_and_references(self):
        with compile_source((ROOT / "main.typ").read_text("utf-8")) as doc:
            self.assertFalse(doc.metadata.get("author"))
            self.assertIn("示例", doc.metadata["title"])
            contents = list(map(compact, doc))
            self.assertIn("示例学生", contents[0])
            outline = next(p for p in contents if p.startswith("目录目录"))
            for heading in ("参考文献", "致谢", "附录"):
                self.assertIn(heading, outline)
                self.assertTrue(any(p.removeprefix("河南理工大学本科毕业设计（论文）").startswith(heading)
                                    for p in contents), heading)
            text = "".join(contents)
            for term in ("图2-1", "表2-1", "式(2-1)", "续表3-1", "虚构示例"):
                self.assertIn(term, text)
            self.assertNotIn("??", text)
            for p in doc:
                self.assertAlmostEqual(p.rect.width, 595.28, delta=0.1)
                self.assertAlmostEqual(p.rect.height, 841.89, delta=0.1)
                for link in p.get_links():
                    if "page" in link:
                        self.assertIn(link["page"], range(len(doc)))

    def test_ascii_interface_and_paths(self):
        package = tomllib.loads((ROOT / "typst.toml").read_text("utf-8"))["package"]
        self.assertEqual(package["entrypoint"], "lib.typ")
        for path in ROOT.rglob("*.typ"):
            if "build" in path.parts or "dist" in path.parts:
                continue
            self.assertTrue(path.relative_to(ROOT).as_posix().isascii(), path)
            source = path.read_text("utf-8")
            # Check common declaration, import, argument and label positions.
            for line in source.splitlines():
                code = re.sub(r'"(?:\\.|[^"\\])*"', '""', line).split("//")[0]
                self.assertNotRegex(code, r"(?:\b(?:let|for|as)\s+|#|<|@)[\w:-]*[\u3400-\u9fff]", path)
                self.assertNotRegex(code, r"[\u3400-\u9fff][\w-]*\s*:", path)
                self.assertNotRegex(code, r"#import\s+.*[\u3400-\u9fff]", path)
            self.assertNotIn("@preview/", source, path)
