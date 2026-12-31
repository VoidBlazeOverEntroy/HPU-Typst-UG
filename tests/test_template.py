"""Black-box tests for the public Typst API. Requires PyMuPDF for PDF checks."""
from pathlib import Path
from tempfile import TemporaryDirectory
import re
import subprocess
import unittest

import pymupdf

ROOT = Path(__file__).resolve().parents[1]
META = '''#let meta = (
  title: "排版练习", author: "示例学生", major: "示例专业",
  college: "示例学院", class-name: "示例班级", advisor: "示例教师",
  date: "20XX 年 X 月",
)
'''


def compile_source(source):
    with TemporaryDirectory() as folder:
        output = Path(folder) / "sample.pdf"
        command = ["typst", "compile", "--root", ".", "--diagnostic-format", "short",
                   "--package-path", folder, "--package-cache-path", folder, "-", str(output)]
        result = subprocess.run(command, cwd=ROOT, capture_output=True, input=source.encode("utf-8"))
        if result.returncode or result.stderr:
            raise AssertionError(result.stderr.decode("utf-8", errors="replace"))
        return pymupdf.open(stream=output.read_bytes(), filetype="pdf")


def compact(page):
    return re.sub(r"\s+", "", page.get_text())


def thesis_doc(body, options="", meta=META):
    return compile_source('#import "lib.typ": *\n' + meta +
        '#show: thesis.with(meta, abstract: [内容摘要], abstract-en: [Sample abstract], '
        'keywords: ("样例", "排版"), keywords-en: ("example", "layout"), ' + options + ')\n' + body)


class ThesisTest(unittest.TestCase):
    def test_front_matter_and_page_numbers(self):
        with thesis_doc("= 起点\n正文开头\n#pagebreak()\n第二页内容\n= 新章\n结尾") as doc:
            pages = list(map(compact, doc))
            self.assertEqual(len(pages), 11, pages)
            self.assertIn("示例学生", pages[0])
            self.assertEqual([i for i, s in enumerate(pages) if not s], [1, 3, 5, 7])
            self.assertIn("样例；排版", pages[2])
            self.assertIn("example;layout", pages[4])
            for pos, label in [(2, "I"), (4, "II"), (6, "III"), (8, "1"), (9, "2"), (10, "3")]:
                foot = doc[pos].get_text(clip=pymupdf.Rect(0, 780, 596, 842)).strip()
                self.assertEqual(foot, label)
            for entry in ("摘要", "Abstract", "起点", "新章"):
                self.assertIn(entry, pages[6])
            self.assertEqual(pages[6].count("目录"), 2)  # header and title only
            for pos, heading in [(8, "起点"), (9, "河南理工大学"), (10, "新章")]:
                self.assertIn(heading, re.sub(r"\s+", "", doc[pos].get_text(
                    clip=pymupdf.Rect(0, 0, 596, 70))))
            self.assertFalse(doc.metadata.get("author"))
            self.assertEqual(doc.metadata["title"], "排版练习")

    def test_without_blank_pages_and_long_fields(self):
        major = "专业名称换行测试" * 4
        title = "长标题换行演示" * 5
        meta = META.replace("示例专业", major).replace("排版练习", title)
        with thesis_doc("= 开始\n样例", "style: (blank-pages: false),", meta) as doc:
            self.assertEqual(len(doc), 5)
            self.assertIn(major, compact(doc[0]))
            self.assertIn(title, compact(doc[0]))
            self.assertIn("示例教师", compact(doc[0]))
            # Ignore dot leaders and the non-breaking word joiner in PDF text.
            outline = re.sub(r"[.\u2060]+", "", compact(doc[3]))
            self.assertIn("摘要I", outline)
            self.assertIn("AbstractII", outline)

    def test_optional_abstracts_and_minimal_metadata(self):
        with compile_source('''#import "lib.typ": thesis
#show: thesis.with((title: "单页示例"), style: (blank-pages: false))
= 起点
正文''') as doc:
            self.assertEqual(len(doc), 3)
            self.assertIn("目录", compact(doc[1]))
            self.assertNotIn("Abstract", compact(doc[1]))
            self.assertTrue(compact(doc[-1]).endswith("1"))

    def test_body_without_first_heading_has_no_outline_header(self):
        with thesis_doc("引导文字\n= 正文\n第一个章节", "style: (blank-pages: false),") as doc:
            first = compact(doc[-2])
            self.assertNotIn("目录", first)
            self.assertTrue(first.startswith("本科毕业设计（论文）引导文字"), first)

    def test_first_english_abstract_can_span_pages(self):
        with compile_source('''#import "lib.typ": thesis
#show: thesis.with((title: "示例"), abstract-en: [First page #pagebreak() Second page])
= 正文
内容''') as doc:
            self.assertIn("FirstpageI", compact(doc[2]))
            self.assertIn("SecondpageII", compact(doc[3]))
            self.assertEqual(compact(doc[4]), "")
            self.assertTrue(compact(doc[5]).endswith("III"))
            self.assertTrue(compact(doc[-1]).endswith("1"))

    def test_unknown_setting_is_reported(self):
        with self.assertRaisesRegex(AssertionError, "blank-pags"):
            thesis_doc("= 章", "style: (blank-pags: false),")
