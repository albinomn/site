import gleam/list
import gleam/string
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

pub type CareerDescriptionProps {
  CareerDescriptionProps(
    company: String,
    position: String,
    location: String,
    period: String,
    description: String,
  )
}

pub fn view(
  props: CareerDescriptionProps,
  is_first: Bool,
  is_last: Bool,
) -> Element(a) {
  let company_label = case props.location {
    "" -> props.company
    location -> props.company <> " · " <> location
  }

  let paragraphs =
    props.description
    |> string.split("\n")
    |> list.map(fn(paragraph) {
      html.p([attribute.class("leading-relaxed")], [html.text(paragraph)])
    })

  let top_line = case is_first {
    True -> element.none()
    False ->
      html.span(
        [
          attribute.class(
            "absolute left-[7px] top-0 h-8 w-[2px] bg-brand-deep/35 dark:bg-brand/35",
          ),
        ],
        [],
      )
  }

  let bottom_line = case is_last {
    True -> element.none()
    False ->
      html.span(
        [
          attribute.class(
            "absolute left-[7px] top-8 bottom-0 w-[2px] bg-brand-deep/35 dark:bg-brand/35",
          ),
        ],
        [],
      )
  }

  let dot_classes = case is_first {
    True ->
      "bg-brand-deep dark:bg-brand shadow-emerald-sm ring-4 ring-canvas-light dark:ring-canvas-dark"
    False ->
      "bg-surface-light dark:bg-surface-dark border-2 border-brand-deep dark:border-brand ring-4 ring-canvas-light dark:ring-canvas-dark"
  }

  html.div(
    [
      attribute.class(
        "relative pl-8 sm:pl-9 "
        <> case is_last {
          True -> "pb-0"
          False -> "pb-6"
        },
      ),
    ],
    [
      top_line,
      bottom_line,
      html.span(
        [
          attribute.class(
            "absolute left-0 top-6 z-10 h-4 w-4 rounded-full " <> dot_classes,
          ),
        ],
        [],
      ),
      html.article(
        [
          attribute.class(
            "rounded-2xl p-5 sm:p-6 "
            <> "bg-surface-light dark:bg-surface-dark "
            <> "border border-white/60 dark:border-white/[0.05] "
            <> "shadow-neu dark:shadow-dark-neu "
            <> "transition-all duration-300",
          ),
        ],
        [
          html.div(
            [
              attribute.class(
                "flex flex-wrap items-center justify-between gap-2.5",
              ),
            ],
            [
              html.div([attribute.class("space-y-0.5")], [
                html.h3(
                  [
                    attribute.class(
                      "text-base sm:text-lg font-bold tracking-tight text-ink dark:text-chalk",
                    ),
                  ],
                  [html.text(props.position)],
                ),
                html.p(
                  [
                    attribute.class(
                      "text-xs sm:text-sm font-semibold text-brand-deep dark:text-brand",
                    ),
                  ],
                  [html.text(company_label)],
                ),
              ]),
              html.span(
                [
                  attribute.class(
                    "rounded-full px-3.5 py-1 text-xs font-semibold "
                    <> "bg-recessed-light dark:bg-recessed-dark "
                    <> "text-brand-deep dark:text-brand "
                    <> "border border-brand-deep/25 dark:border-brand/30 "
                    <> "shadow-neu-inner dark:shadow-dark-neu-inner",
                  ),
                ],
                [html.text(props.period)],
              ),
            ],
          ),
          html.div(
            [
              attribute.class(
                "mt-3.5 space-y-2 text-sm text-muted-light dark:text-muted-dark",
              ),
            ],
            paragraphs,
          ),
        ],
      ),
    ],
  )
}
