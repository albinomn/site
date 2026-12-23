import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

pub fn view() -> Element(a) {
  html.footer(
    [
      attribute.class(
        "w-full shrink-0 mt-auto pt-3.5 pb-0.5 border-t border-ink/10 dark:border-white/[0.06]",
      ),
    ],
    [
      html.div(
        [
          attribute.class(
            "flex items-center justify-center gap-1.5 flex-wrap text-xs "
            <> "text-muted-light dark:text-muted-dark",
          ),
        ],
        [
          html.span(
            [attribute.class("font-semibold text-ink dark:text-chalk")],
            [element.text("albinomn.dev")],
          ),
          element.text("— Built with"),
          html.span(
            [
              attribute.class("font-semibold text-brand-deep dark:text-brand"),
            ],
            [element.text("Gleam & Lustre")],
          ),
          element.text("· Rhythm & execution."),
        ],
      ),
    ],
  )
}
