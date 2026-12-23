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
  html.main([attribute.class("flex-1 py-7 space-y-8")], [
    html.header(
      [
        attribute.class(
          "rounded-2xl p-6 sm:p-8 "
          <> "bg-surface-light dark:bg-surface-dark "
          <> "border border-white/60 dark:border-white/[0.05] "
          <> "shadow-neu dark:shadow-dark-neu "
          <> "transition-all duration-300",
        ),
      ],
      [
        html.span(
          [
            attribute.class(
              "inline-flex items-center gap-2 rounded-full px-3.5 py-1 text-xs font-semibold "
              <> "bg-recessed-light dark:bg-recessed-dark "
              <> "text-brand-deep dark:text-brand "
              <> "border border-brand-deep/25 dark:border-brand/30 "
              <> "shadow-neu-inner dark:shadow-dark-neu-inner",
            ),
          ],
          [
            html.span(
              [
                attribute.class(
                  "h-1.5 w-1.5 rounded-full bg-brand-deep dark:bg-brand",
                ),
              ],
              [],
            ),
            html.text("Field Notes"),
          ],
        ),
        html.h1(
          [
            attribute.class(
              "mt-4 text-3xl sm:text-4xl font-extrabold tracking-tight text-ink dark:text-chalk",
            ),
          ],
          [html.text("Log")],
        ),
        html.p(
          [
            attribute.class(
              "mt-2 text-sm sm:text-base text-muted-light dark:text-muted-dark",
            ),
          ],
          [
            html.text(
              "Notes on software, side projects, and everything in between.",
            ),
          ],
        ),
      ],
    ),
    html.div([attribute.class("space-y-5")], list.map(posts(), post_view)),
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
        "rounded-2xl p-6 sm:p-7 "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu dark:shadow-dark-neu "
        <> "transition-all duration-300",
      ),
    ],
    [
      html.div(
        [
          attribute.class("flex flex-wrap items-center justify-between gap-3"),
        ],
        [
          html.h2(
            [
              attribute.class(
                "text-xl font-bold tracking-tight text-ink dark:text-chalk",
              ),
            ],
            [html.text(post.title)],
          ),
          html.span(
            [
              attribute.class(
                "rounded-full px-3.5 py-1 text-xs font-semibold uppercase tracking-wide "
                <> "bg-recessed-light dark:bg-recessed-dark "
                <> "text-brand-deep dark:text-brand "
                <> "border border-brand-deep/25 dark:border-brand/30 "
                <> "shadow-neu-inner dark:shadow-dark-neu-inner",
              ),
            ],
            [html.text(post.date)],
          ),
        ],
      ),
      html.div(
        [
          attribute.class(
            "mt-4 space-y-3 text-sm sm:text-[15px] text-muted-light dark:text-muted-dark",
          ),
        ],
        paragraphs,
      ),
    ],
  )
}
