import unittest

from test_template import compact, thesis_doc


class NumberingTest(unittest.TestCase):
    def test_cross_chapter_links_and_plain_equations(self):
        with thesis_doc('''= 样本
#figure(rect(width: 1cm), kind: image, caption: [第一幅图]) <fig:first>
#figure(three-line-table(columns: 2, header: ([列一], [列二]), [甲], [乙]),
  kind: table, caption: [第一份表]) <tbl:first>
$ a = 1 $ <eq:first>
$ b = 2 $ <->
$ c = 3 $ <eq:second>
= 复核
#figure(rect(width: 1cm), kind: image, caption: [第二幅图]) <fig:next>
#figure(table(columns: 2, [A], [B]), caption: [第二份表]) <tbl:next>
$ d = 4 $ <eq:next>
跨章核对 @fig:first 、@tbl:first 、@eq:second 。

同章核对 @fig:next 、@tbl:next 、@eq:next 。

简写 #ref(<eq:first>, supplement: none) 。''') as doc:
            first, last = list(map(compact, [doc[-2], doc[-1]]))
            self.assertIn("图1-1第一幅图", first)
            self.assertIn("表1-1第一份表", first)
            self.assertIn("(1-2)", first)
            self.assertNotIn("(1-3)", first)
            self.assertIn("跨章核对图1-1、表1-1、式(1-2)", last)
            self.assertIn("同章核对图2-1、表2-1、式(2-1)", last)
            self.assertIn("简写(1-1)", last)
            self.assertGreaterEqual(sum(link.get("page") == len(doc) - 2
                                        for link in doc[-1].get_links()), 4)

    def test_numbering_override_and_forward_ref(self):
        with thesis_doc('''= 第一章
下章见 @fig:future 与 @eq:future 。
= 第二章
#figure(rect(width: 1cm), kind: image, caption: [图片]) <fig:future>
$ y = 2 $ <eq:future>''',
            'style: (figure-numbering: "1.1", equation-numbering: "(1.1)"),') as doc:
            self.assertIn("下章见图2.1与式(2.1)", compact(doc[-2]))
            self.assertIn("图2.1图片", compact(doc[-1]))
            self.assertIn("(2.1)", compact(doc[-1]))

    def test_explicit_numbering_function_is_preserved(self):
        with thesis_doc('''= 变体
#figure(rect(width: 1cm), kind: image, caption: [自定义],
  numbering: n => [F#n]) <fig:custom>
核对 @fig:custom 。''') as doc:
            self.assertIn("图F1自定义", compact(doc[-1]))
            self.assertIn("核对图F1", compact(doc[-1]))

    def test_continuation_and_row_order(self):
        with thesis_doc('''= 表格
#figure(table([基准]), caption: [短表]) <tbl:short>
#long-table(
  caption: [跨页示例], columns: (1fr, 1fr),
  header: ([序号], [结果]),
  ..range(80).map(i => ([R#i;X], [值])),
) <tbl:long>
表格编号 @tbl:long 。''') as doc:
            pages = [compact(p) for p in doc if "序号" in compact(p)]
            self.assertGreaterEqual(len(pages), 3)
            self.assertIn("表1-2跨页示例", pages[0])
            self.assertNotIn("续表", pages[0])
            for page in pages[1:]:
                self.assertIn("续表1-2", page)
                self.assertNotIn("跨页示例", page)
            # The rule below a repeated caption must not touch the glyphs.
            for p in doc:
                if "续表" not in compact(p):
                    continue
                label = p.search_for("续表")[0]
                top = min(d["rect"].y0 for d in p.get_drawings()
                          if d["rect"].width > 300 and d["rect"].y0 > label.y0)
                self.assertGreater(top - label.y1, 2)
            self.assertIn("表格编号表1-2", compact(doc[-1]))
            import re
            self.assertEqual(re.findall(r"R(\d+)X", "".join(pages)), list(map(str, range(80))))
