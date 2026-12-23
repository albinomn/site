import gleam/list
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

import components/career.{CareerDescriptionProps}

pub fn view() -> Element(a) {
  let experiences = [
    CareerDescriptionProps(
      "Serrabits",
      "Fullstack Developer",
      "",
      "Jan 2026 - Present",
      "Migrated the multi-algorithm optimizer to AWS Step Functions, evolved the Cutting Assistant UX, built CNC machine file scripts, and handled N4 support across CorteCloud.",
    ),
    CareerDescriptionProps(
      "One Portaria",
      "Fullstack Developer",
      "",
      "Mar 2025 - Nov 2025",
      "Maintained and expanded a remote access management platform, fixing bugs and leading a complete frontend rewrite of one of the products.",
    ),
    CareerDescriptionProps(
      "Gazin Tech",
      "Senior Fullstack Developer",
      "Remote",
      "Mar 2021 - Oct 2024",
      "Modernized the e-commerce platform with Laravel and Next.js, architected a modular real-time freight quoting backend, and automated end-to-end commercial workflows.",
    ),
    CareerDescriptionProps(
      "HartB Group - Globo",
      "Fullstack Developer",
      "Remote",
      "Nov 2020 - Dec 2020",
      "Maintained a QR code management system for TV ads, focused on frontend development.",
    ),
    CareerDescriptionProps(
      "Trade Technology",
      "Fullstack Developer",
      "Maringá - Paraná",
      "Oct 2019 - Oct 2020",
      "Built client products in Cognitive Solutions—including Timezer's initial architecture and frontend, an internal rewards platform, and RPA POCs.",
    ),
    CareerDescriptionProps(
      "DevNinjas",
      "Junior Fullstack Developer",
      "Maringá - Paraná",
      "May 2019 - Sep 2019",
      "Maintained Node.js (Adonis/Express) systems and built the API layer for a React Native Bluetooth device-control app.",
    ),
  ]

  let last_index = list.length(experiences) - 1

  html.section(
    [attribute.id("experience"), attribute.class("w-full space-y-5")],
    [
      html.div([attribute.class("flex items-baseline justify-between gap-4")], [
        html.h2(
          [
            attribute.class(
              "text-lg sm:text-xl font-bold tracking-tight text-ink dark:text-chalk",
            ),
          ],
          [element.text("Experience")],
        ),
        html.span(
          [
            attribute.class(
              "text-xs font-semibold uppercase tracking-wider text-brand-deep dark:text-brand",
            ),
          ],
          [element.text("2019 – Present")],
        ),
      ]),
      html.div(
        [attribute.class("relative")],
        list.index_map(experiences, fn(experience, index) {
          career.view(experience, index == 0, index == last_index)
        }),
      ),
    ],
  )
}
