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
    location -> props.company <> " (" <> location <> ")"
  }

  let paragraphs =
    props.description
    |> string.split("\n")
    |> list.map(fn(paragraph) { html.p([], [html.text(paragraph)]) })

  let top_line = case is_first {
    True -> element.none()
    False ->
      html.span(
        [attribute.class("absolute left-[6px] top-0 h-8 w-1 bg-brand")],
        [],
      )
  }

  let bottom_line = case is_last {
    True -> element.none()
    False ->
      html.span(
        [attribute.class("absolute left-[6px] top-8 bottom-0 w-1 bg-brand")],
        [],
      )
  }

  html.div(
    [
      attribute.class(
        "relative pl-8 "
        <> case is_last {
          True -> "pb-0"
          False -> "pb-8"
        },
      ),
    ],
    [
      top_line,
      bottom_line,
      html.span(
        [
          attribute.class(
            "absolute left-0 top-6 z-10 h-4 w-4 rounded-full "
            <> "bg-brand ring-4 ring-mist dark:ring-forest "
            <> "shadow-slider dark:shadow-none",
          ),
        ],
        [],
      ),
      html.div(
        [
          attribute.class(
            "rounded-xl p-5 "
            <> "bg-paper dark:bg-pine "
            <> "shadow-neu dark:shadow-dark-neu "
            <> "transition-all duration-300",
          ),
        ],
        [
          html.div(
            [
              attribute.class(
                "flex flex-wrap items-center justify-between gap-2",
              ),
            ],
            [
              html.h3(
                [
                  attribute.class(
                    "text-xl font-bold text-leaf-deep dark:text-brand",
                  ),
                ],
                [html.text(props.position)],
              ),
              html.span(
                [
                  attribute.class(
                    "rounded-full px-3 py-0.5 text-xs font-semibold "
                    <> "bg-brand text-forest",
                  ),
                ],
                [html.text(props.period)],
              ),
            ],
          ),
          html.p(
            [
              attribute.class(
                "mt-1 font-semibold text-moss dark:text-leaf-bright",
              ),
            ],
            [html.text(company_label)],
          ),
          html.div([attribute.class("mt-3 space-y-2")], paragraphs),
        ],
      ),
    ],
  )
}
