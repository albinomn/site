import gleam/list
import gleam/string
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

pub type Post {
  Post(title: String, date: String, body: String)
}

// Newest first. Separate paragraphs with a blank line.
fn posts() -> List(Post) {
  let first_body =
    "I've been meaning to keep a place for short notes on what I'm building, "
    <> "what I'm learning, and the occasional detour.\n\n"
    <> "This is that place. Expect entries about software, side projects, "
    <> "and the details that don't fit anywhere else."

  [
    Post("Starting the log", "14 Dec 2026", first_body),
  ]
}

pub fn view() -> Element(a) {
  html.div([attribute.class("pt-5")], [
    html.div([attribute.class("mb-6")], [
      html.h1(
        [
          attribute.class("text-3xl font-bold text-leaf-deep dark:text-brand"),
        ],
        [html.text("Log")],
      ),
      html.p([attribute.class("mt-2 text-moss dark:text-sage")], [
        html.text(
          "Notes on software, side projects, and everything in between.",
        ),
      ]),
    ]),
    html.div([attribute.class("space-y-4")], list.map(posts(), post_view)),
  ])
}

fn post_view(post: Post) -> Element(a) {
  let paragraphs =
    post.body
    |> string.split("\n\n")
    |> list.map(fn(paragraph) {
      html.p([attribute.class("leading-relaxed")], [html.text(paragraph)])
    })

  html.article(
    [
      attribute.class(
        "rounded-xl p-5 bg-paper dark:bg-pine "
        <> "shadow-neu dark:shadow-dark-neu "
        <> "transition-all duration-300",
      ),
    ],
    [
      html.div(
        [
          attribute.class("flex flex-wrap items-baseline justify-between gap-2"),
        ],
        [
          html.h2(
            [
              attribute.class(
                "text-xl font-bold text-leaf-deep dark:text-brand",
              ),
            ],
            [html.text(post.title)],
          ),
          html.span(
            [
              attribute.class(
                "text-xs font-semibold uppercase tracking-wide "
                <> "text-moss dark:text-sage",
              ),
            ],
            [html.text(post.date)],
          ),
        ],
      ),
      html.div(
        [attribute.class("mt-3 space-y-2 text-ink dark:text-chalk")],
        paragraphs,
      ),
    ],
  )
}
