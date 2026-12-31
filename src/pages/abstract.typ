#import "../styles/page.typ": front-page

#let abstract-page(cfg, lang, first: false, title: "", keywords: (), body) = {
  let english = lang == "en"
  let heading-text = if english { "Abstract" } else { "摘　要" }
  front-page(cfg, heading-text, first: first)[
    #set text(lang: lang)
    #if title != "" {
      align(center, strong(title))
      v(0.6em)
    }
    #body
    #if keywords.len() > 0 {
      v(1.5em)
      let prefix = if english { "Keywords: " } else { "关键词：" }
      let separator = if english { "; " } else { "；" }
      [#strong(prefix)#keywords.join(separator)]
    }
  ]
}
