import gleam/list
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/svg

@external(javascript, "./about_ffi.mjs", "is_dev")
fn is_dev() -> Bool

type CompactRole {
  CompactRole(company: String, role: String, summary: String)
}

type ProjectItem {
  ProjectItem(name: String, description: String, url: String)
}

pub fn view() -> Element(a) {
  let image_src = case is_dev() {
    True -> "https://albinomn.github.io/site/static/eu.webp"
    False -> "/static/eu.webp"
  }

  html.main(
    [
      attribute.class(
        "flex-1 min-h-0 flex flex-col justify-start lg:justify-center "
        <> "pt-6 pb-4 lg:py-2",
      ),
    ],
    [
      hero_split(image_src),
    ],
  )
}

fn hero_split(image_src: String) -> Element(a) {
  html.section(
    [
      attribute.id("about"),
      attribute.class("flex flex-col gap-4"),
    ],
    [
      // Top section: stacked on mobile, photo (150px) & text block side by side from sm+
      html.div(
        [
          attribute.class(
            "flex flex-col sm:flex-row items-center gap-4 md:gap-7",
          ),
        ],
        [
          html.div(
            [
              attribute.class(
                "shrink-0 w-[150px] h-[150px] rounded-full p-[3px] "
                <> "bg-canvas-light dark:bg-canvas-dark "
                <> "ring-[3px] ring-brand-deep dark:ring-brand "
                <> "shadow-emerald",
              ),
            ],
            [
              html.img([
                attribute.src(image_src),
                attribute.alt("Albino"),
                attribute.class("w-full h-full object-cover rounded-full"),
              ]),
            ],
          ),
          html.div(
            [
              attribute.class(
                "min-w-0 w-full flex-1 flex flex-col items-center sm:items-stretch gap-2.5 text-center sm:text-left",
              ),
            ],
            [
              html.div(
                [
                  attribute.class(
                    "flex flex-col sm:flex-row sm:flex-wrap items-center sm:justify-between gap-2.5",
                  ),
                ],
                [
                  html.div([attribute.class("space-y-0.5")], [
                    html.h1(
                      [
                        attribute.class(
                          "text-2xl sm:text-[28px] font-extrabold tracking-tight leading-tight "
                          <> "text-ink dark:text-chalk",
                        ),
                      ],
                      [element.text("Hey there! I’m Albino")],
                    ),
                    html.p(
                      [
                        attribute.class(
                          "text-xs sm:text-sm font-medium text-muted-light dark:text-muted-dark",
                        ),
                      ],
                      [element.text("Fullstack Developer & Speed Enthusiast")],
                    ),
                    html.p(
                      [
                        attribute.class(
                          "text-xs font-medium text-brand-deep dark:text-brand",
                        ),
                      ],
                      [
                        element.text(
                          "High-performance execution and AI orchestration.",
                        ),
                      ],
                    ),
                  ]),
                  // Raised role pill
                  html.div(
                    [
                      attribute.class(
                        "inline-flex items-center gap-2 self-center sm:self-start rounded-xl px-3.5 py-2 text-xs sm:text-sm font-semibold "
                        <> "bg-surface-light dark:bg-surface-dark "
                        <> "text-ink dark:text-chalk "
                        <> "border border-white/60 dark:border-white/[0.05] "
                        <> "shadow-neu-sm dark:shadow-dark-neu-sm",
                      ),
                    ],
                    [
                      html.span(
                        [
                          attribute.class(
                            "h-2 w-2 rounded-full bg-brand-deep dark:bg-brand shadow-emerald-sm",
                          ),
                        ],
                        [],
                      ),
                      element.text("Serrabits · Fullstack Developer"),
                    ],
                  ),
                ],
              ),
              // Bio prose directly on canvas
              html.p(
                [
                  attribute.class(
                    "text-sm leading-relaxed text-muted-light dark:text-muted-dark",
                  ),
                ],
                [
                  element.text(
                    "A creator, problem-solver, and speed enthusiast who thrives on precision, performance, and pushing limits. Whether crafting seamless digital experiences, orchestrating AI agent workflows, or shaving seconds off a lap time, it’s all about rhythm, adaptability, and execution.",
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      // Bottom section: Unified elevated bento panel containing Tech Engine + Gauge (left) & Compact Timeline (right)
      html.div(
        [
          attribute.class(
            "rounded-2xl p-4 "
            <> "bg-surface-light dark:bg-surface-dark "
            <> "border border-white/60 dark:border-white/[0.05] "
            <> "shadow-neu dark:shadow-dark-neu "
            <> "grid grid-cols-1 md:grid-cols-12 gap-3.5",
          ),
        ],
        [
          // Inner left: Tech Engine + Performance Gauge
          html.div([attribute.class("md:col-span-6 flex flex-col gap-3")], [
            tech_engine_panel(),
            performance_panel(),
          ]),
          // Inner right: Compact Professional Experience Timeline
          html.div([attribute.class("md:col-span-6 flex flex-col")], [
            compact_experience_panel(),
          ]),
        ],
      ),
      // Separate outer Projects card below the bento card
      projects_card(),
    ],
  )
}

fn tech_engine_panel() -> Element(a) {
  let stack = [
    "Next.js",
    "React",
    "Node.js",
    "Laravel",
    "AWS",
    "TypeScript",
    "Gleam",
    "Tailwind",
  ]

  html.div(
    [
      attribute.class(
        "rounded-xl p-3.5 "
        <> "bg-recessed-light/60 dark:bg-recessed-dark/65 "
        <> "border border-white/50 dark:border-white/[0.04] "
        <> "shadow-neu-inner dark:shadow-dark-neu-inner",
      ),
    ],
    [
      html.h2(
        [
          attribute.class(
            "text-xs font-semibold tracking-wide text-ink dark:text-chalk mb-2.5",
          ),
        ],
        [element.text("Tech Engine")],
      ),
      html.div(
        [attribute.class("grid grid-cols-2 gap-1.5")],
        list.map(stack, tech_chip),
      ),
    ],
  )
}

fn tech_chip(label: String) -> Element(a) {
  html.div(
    [
      attribute.class(
        "flex items-center gap-2 rounded-lg px-2.5 py-1.5 text-xs font-medium "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "text-ink dark:text-chalk "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu-sm dark:shadow-dark-neu-sm",
      ),
    ],
    [
      html.span(
        [
          attribute.class(
            "h-1.5 w-1.5 shrink-0 rounded-full bg-brand-deep dark:bg-brand",
          ),
        ],
        [],
      ),
      html.span([attribute.class("truncate")], [element.text(label)]),
    ],
  )
}

fn performance_panel() -> Element(a) {
  html.div(
    [
      attribute.class(
        "flex-1 flex flex-col sm:flex-row items-start sm:items-center gap-3 rounded-xl p-3 "
        <> "bg-recessed-light/60 dark:bg-recessed-dark/65 "
        <> "border border-white/50 dark:border-white/[0.04] "
        <> "shadow-neu-inner dark:shadow-dark-neu-inner",
      ),
    ],
    [
      html.div([attribute.class("shrink-0")], [gauge_icon()]),
      html.div([attribute.class("space-y-1")], [
        html.h3(
          [
            attribute.class(
              "text-xs font-bold leading-snug text-ink dark:text-chalk",
            ),
          ],
          [element.text("Performance / Speed Optimization")],
        ),
        html.p(
          [
            attribute.class(
              "text-[11px] leading-snug text-muted-light dark:text-muted-dark",
            ),
          ],
          [
            element.text(
              "Shaving seconds off, distributed optimization & AWS Step Functions.",
            ),
          ],
        ),
      ]),
    ],
  )
}

fn projects_card() -> Element(a) {
  let projects = [
    ProjectItem(
      "Delta Racing",
      "Track day telemetry & lap timing platform.",
      "https://delta-racing.tech",
    ),
    ProjectItem(
      "Pyxis Memory",
      "Graph-based persistent memory for AI agents.",
      "https://github.com/albinomn/pyxis-agy",
    ),
  ]

  html.div(
    [
      attribute.class(
        "rounded-2xl p-3.5 "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu dark:shadow-dark-neu",
      ),
    ],
    [
      html.div(
        [
          attribute.class(
            "rounded-xl p-3 "
            <> "bg-recessed-light/60 dark:bg-recessed-dark/65 "
            <> "border border-white/50 dark:border-white/[0.04] "
            <> "shadow-neu-inner dark:shadow-dark-neu-inner",
          ),
        ],
        [
          html.div(
            [attribute.class("flex items-center justify-between mb-2.5")],
            [
              html.h2(
                [
                  attribute.class(
                    "text-xs font-semibold tracking-wide text-ink dark:text-chalk",
                  ),
                ],
                [element.text("Projects")],
              ),
              html.span(
                [
                  attribute.class(
                    "text-[10px] font-semibold uppercase tracking-wider text-brand-deep dark:text-brand",
                  ),
                ],
                [element.text("Featured")],
              ),
            ],
          ),
          html.div(
            [attribute.class("grid grid-cols-1 sm:grid-cols-2 gap-2.5")],
            list.map(projects, project_chip),
          ),
        ],
      ),
    ],
  )
}

fn project_chip(item: ProjectItem) -> Element(a) {
  html.a(
    [
      attribute.href(item.url),
      attribute.target("_blank"),
      attribute.rel("noopener noreferrer"),
      attribute.class(
        "group flex items-center justify-between gap-3 rounded-lg px-3 py-2 cursor-pointer "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu-sm dark:shadow-dark-neu-sm "
        <> "hover:border-brand-deep/35 dark:hover:border-brand/35 "
        <> "active:shadow-neu-inner dark:active:shadow-dark-neu-inner "
        <> "transition-all duration-200",
      ),
    ],
    [
      html.div([attribute.class("min-w-0 space-y-0.5")], [
        html.div([attribute.class("flex items-center gap-2")], [
          html.span(
            [
              attribute.class(
                "h-1.5 w-1.5 shrink-0 rounded-full bg-brand-deep dark:bg-brand shadow-emerald-sm",
              ),
            ],
            [],
          ),
          html.span(
            [
              attribute.class(
                "text-xs font-bold text-ink dark:text-chalk group-hover:text-brand-deep dark:group-hover:text-brand transition-colors truncate",
              ),
            ],
            [element.text(item.name)],
          ),
        ]),
        html.p(
          [
            attribute.class(
              "text-[11px] leading-snug text-muted-light dark:text-muted-dark truncate",
            ),
          ],
          [element.text(item.description)],
        ),
      ]),
      external_arrow_icon(),
    ],
  )
}

fn external_arrow_icon() -> Element(a) {
  html.svg(
    [
      attribute.attribute("viewBox", "0 0 16 16"),
      attribute.attribute("fill", "none"),
      attribute.attribute("xmlns", "http://www.w3.org/2000/svg"),
      attribute.class(
        "w-3.5 h-3.5 shrink-0 text-muted-light dark:text-muted-dark "
        <> "group-hover:text-brand-deep dark:group-hover:text-brand "
        <> "group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all duration-200",
      ),
    ],
    [
      svg.path([
        attribute.attribute("d", "M4.5 11.5L11.5 4.5M11.5 4.5H6M11.5 4.5V10"),
        attribute.attribute("stroke", "currentColor"),
        attribute.attribute("stroke-width", "1.6"),
        attribute.attribute("stroke-linecap", "round"),
        attribute.attribute("stroke-linejoin", "round"),
      ]),
    ],
  )
}

fn gauge_icon() -> Element(a) {
  html.svg(
    [
      attribute.attribute("viewBox", "0 0 64 64"),
      attribute.attribute("fill", "none"),
      attribute.attribute("xmlns", "http://www.w3.org/2000/svg"),
      attribute.class("w-11 h-11"),
    ],
    [
      svg.path([
        attribute.attribute("d", "M10 46 A24 24 0 1 1 54 46"),
        attribute.attribute("stroke", "currentColor"),
        attribute.attribute("stroke-opacity", "0.18"),
        attribute.attribute("stroke-width", "5"),
        attribute.attribute("stroke-linecap", "round"),
      ]),
      svg.path([
        attribute.attribute("d", "M10 46 A24 24 0 0 1 50 22"),
        attribute.attribute("stroke", "#2ecc71"),
        attribute.attribute("stroke-width", "5"),
        attribute.attribute("stroke-linecap", "round"),
      ]),
      svg.line([
        attribute.attribute("x1", "32"),
        attribute.attribute("y1", "40"),
        attribute.attribute("x2", "45"),
        attribute.attribute("y2", "24"),
        attribute.attribute("stroke", "#2ecc71"),
        attribute.attribute("stroke-width", "2.5"),
        attribute.attribute("stroke-linecap", "round"),
      ]),
      svg.circle([
        attribute.attribute("cx", "32"),
        attribute.attribute("cy", "40"),
        attribute.attribute("r", "4"),
        attribute.attribute("fill", "#2ecc71"),
      ]),
    ],
  )
}

fn compact_experience_panel() -> Element(a) {
  let roles = [
    CompactRole(
      "Serrabits",
      "Fullstack Developer",
      "2026 – Present · AWS, UX & CNC optimization",
    ),
    CompactRole(
      "One Portaria",
      "Fullstack Developer",
      "2025 · Remote Access & Frontend rewrite",
    ),
    CompactRole(
      "Gazin Tech",
      "Sr. Fullstack",
      "2021 – 2024 · E-commerce & Freight Engine",
    ),
    CompactRole(
      "HartB / Globo",
      "Fullstack Developer",
      "2020 · TV QR Code management",
    ),
    CompactRole(
      "Trade Technology",
      "Fullstack Developer",
      "2019 – 2020 · Cognitive & RPA Solutions",
    ),
    CompactRole(
      "DevNinjas",
      "Jr. Fullstack",
      "2019 · Node.js & React Native IoT",
    ),
  ]

  let last_index = list.length(roles) - 1

  html.div(
    [
      attribute.class(
        "flex-1 rounded-xl p-3.5 "
        <> "bg-recessed-light/60 dark:bg-recessed-dark/65 "
        <> "border border-white/50 dark:border-white/[0.04] "
        <> "shadow-neu-inner dark:shadow-dark-neu-inner",
      ),
    ],
    [
      html.div([attribute.class("flex items-center justify-between mb-2.5")], [
        html.h2(
          [
            attribute.class(
              "text-xs font-semibold tracking-wide text-ink dark:text-chalk",
            ),
          ],
          [element.text("Professional Experience")],
        ),
        html.span(
          [
            attribute.class(
              "text-[10px] font-semibold uppercase tracking-wider text-brand-deep dark:text-brand",
            ),
          ],
          [element.text("2019 – Present")],
        ),
      ]),
      html.div(
        [attribute.class("relative")],
        list.index_map(roles, fn(item, index) {
          compact_role_row(item, index == 0, index == last_index)
        }),
      ),
    ],
  )
}

fn compact_role_row(
  item: CompactRole,
  is_first: Bool,
  is_last: Bool,
) -> Element(a) {
  let connector = case is_last {
    True -> element.none()
    False ->
      html.span(
        [
          attribute.class(
            "absolute left-[4px] top-2.5 bottom-0 w-[1.5px] bg-brand-deep/30 dark:bg-brand/30",
          ),
        ],
        [],
      )
  }

  let dot_class = case is_first {
    True -> "bg-brand-deep dark:bg-brand shadow-emerald-sm"
    False -> "bg-brand-deep/70 dark:bg-brand/75"
  }

  html.div(
    [
      attribute.class(
        "relative pl-4 "
        <> case is_last {
          True -> "pb-0"
          False -> "pb-2"
        },
      ),
    ],
    [
      connector,
      html.span(
        [
          attribute.class(
            "absolute left-0 top-1 h-2.5 w-2.5 rounded-full " <> dot_class,
          ),
        ],
        [],
      ),
      html.div([attribute.class("leading-tight")], [
        html.div([attribute.class("flex flex-wrap items-baseline gap-1")], [
          html.span(
            [attribute.class("text-xs font-bold text-ink dark:text-chalk")],
            [element.text(item.company)],
          ),
          html.span(
            [
              attribute.class(
                "text-[11px] font-medium text-muted-light dark:text-muted-dark",
              ),
            ],
            [element.text("– " <> item.role)],
          ),
        ]),
        html.p(
          [
            attribute.class(
              "mt-0.5 text-[11px] leading-tight text-muted-light dark:text-muted-dark/90",
            ),
          ],
          [element.text(item.summary)],
        ),
      ]),
    ],
  )
}
