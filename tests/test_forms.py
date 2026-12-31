import unittest

from test_template import META, compact, compile_source


def render_form(call, meta=META):
    return compile_source('#import "lib.typ": proposal, midterm\n' + meta + call)


class FormsTest(unittest.TestCase):
    def test_short_proposal(self):
        with render_form('''#proposal(meta,
  sources: ("teaching",), outcomes: ("thesis", "software"),
  rationale: [示例依据], plan: [示例工作安排],
)''') as doc:
            self.assertEqual(len(doc), 1)
            content = compact(doc[0])
            for term in ("开题报告", "示例学生", "示例专业示例班级", "教学实践", "示例依据",
                         "示例工作安排", "审批意见", "指导教师签名"):
                self.assertIn(term, content)
            self.assertNotIn("示例教师", content)  # Never sign for an adviser.
            self.assertNotIn("□教学实践", content)
            self.assertIn("□科研课题", content)
            self.assertIn("□硬件", content)
            self.assertNotIn("□软件", content)

    def test_midterm_does_not_require_shared_file(self):
        meta = META.replace("示例专业", "专业名称较长时自动调整字号的示例")
        with render_form('''#midterm(meta, progress: [甲项], results: [乙项],
  issues: [丙项], style: (midterm-title-gap: 2pt,))''', meta) as doc:
            self.assertEqual(len(doc), 1)
            content = compact(doc[0])
            for term in ("中期检查表", "甲项", "乙项", "丙项", "指导教师签名", "较长时自动调整"):
                self.assertIn(term, content)

    def test_long_proposal_keeps_approval_and_signature_together(self):
        with render_form('''#proposal(meta, rationale: [
  #for i in range(60) { [示例段落 #i] ; parbreak() }
], plan: [第二栏末尾])''') as doc:
            self.assertGreater(len(doc), 1)
            text = "".join(map(compact, doc))
            self.assertIn("示例段落59", text)
            self.assertIn("第二栏末尾", text)
            self.assertIn("审批意见", compact(doc[-1]))
            self.assertIn("指导教师签名", compact(doc[-1]))
            self.assertEqual(text.count("指导教师签名"), 1)

    def test_unknown_option_does_not_silently_uncheck(self):
        with self.assertRaisesRegex(AssertionError, "otherx"):
            render_form('#proposal(meta, sources: ("otherx",))')
