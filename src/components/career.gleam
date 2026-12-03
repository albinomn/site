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

pub fn view(props: CareerDescriptionProps) -> Element(a) {
  let company_label = case props.location {
    "" -> props.company
    location -> props.company <> " (" <> location <> ")"
  }

  let paragraphs =
    props.description
    |> string.split("\n")
    |> list.map(fn(paragraph) { html.p([], [html.text(paragraph)]) })

  html.div(
    [
      attribute.class(
        "relative rounded-xl p-5 "
        <> "bg-surface dark:bg-surface-dark "
        <> "shadow-neu dark:shadow-dark-neu "
        <> "transition-all duration-300",
      ),
    ],
    [
      html.span(
        [
          attribute.class(
            "absolute -left-[35px] top-6 h-4 w-4 rounded-full "
            <> "bg-primary ring-4 ring-surface dark:ring-surface-dark "
            <> "shadow-slider dark:shadow-dark-slider",
          ),
        ],
        [],
      ),
      html.div(
        [attribute.class("flex flex-wrap items-center justify-between gap-2")],
        [
          html.h3(
            [
              attribute.class(
                "text-xl font-bold text-primary-deep dark:text-primary",
              ),
            ],
            [html.text(props.position)],
          ),
          html.span(
            [
              attribute.class(
                "rounded-full px-3 py-0.5 text-xs font-semibold "
                <> "bg-primary text-ink",
              ),
            ],
            [html.text(props.period)],
          ),
        ],
      ),
      html.p(
        [
          attribute.class(
            "mt-1 font-semibold text-primary-hover dark:text-primary-light",
          ),
        ],
        [html.text(company_label)],
      ),
      html.div([attribute.class("mt-3 space-y-2")], paragraphs),
    ],
  )
}
