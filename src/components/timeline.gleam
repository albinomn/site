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
      "Migrated the multi-algorithm optimizer's serverless architecture to AWS Step Functions, reducing costs and improving flow orchestration.\n"
        <> "Evolved the Cutting Assistant, delivering feature and UX improvements.\n"
        <> "Handled N4 support, accounting for ~27% of tickets, resolving escalated incidents requiring deep platform knowledge.\n"
        <> "Performed evolutionary maintenance and production bug fixes across the CorteCloud platforms.\n"
        <> "Implemented scripts to generate drilling and cutting machine files.",
    ),
    CareerDescriptionProps(
      "One Portaria",
      "Fullstack Developer",
      "",
      "Mar 2025 - Nov 2025",
      "Maintenance and expansion of a remote gatehouse/access management platform. Fixed bugs and led a complete frontend rewrite of one of the products.",
    ),
    CareerDescriptionProps(
      "Gazin Tech",
      "Senior Fullstack Developer",
      "Remote",
      "Mar 2021 - Oct 2024",
      "Worked on the development and modernization of the e-commerce platform, covering both backend and frontend. Participated in the legacy code rewrite using Laravel and Next.js, adding new features throughout the process.\n"
        <> "Architected and developed a modular backend system for carrier integration, handling real-time freight calculation and quoting across multiple regions — a solution that eliminated the need for continuous refactoring in the main system.\n"
        <> "Built an internal platform that automated the end-to-end commercial flow: payment link generation, financial pre-approval, sending orders to manufacturing, customer-specific catalog generation, and quotes. Processes that previously required manual intervention between systems became fully automated.",
    ),
    CareerDescriptionProps(
      "HartB Group - Globo",
      "Fullstack Developer",
      "Remote",
      "Nov 2020 - Dec 2020",
      "Maintenance of a QR code management system for TV ads, focused on frontend work.",
    ),
    CareerDescriptionProps(
      "Trade Technology",
      "Fullstack Developer",
      "Maringá - Paraná",
      "Oct 2019 - Oct 2020",
      "Worked in the Cognitive Solutions area developing products for external clients, including participating in requirements-gathering phases directly with clients. Worked on the initial architecture and frontend development of Timezer, a time management product that originated from a demand identified at a client in the region. Also developed an internal points-tracking platform with redemption for physical products. Ran POCs with RPA tools (UiPath and Automation Anywhere).",
    ),
    CareerDescriptionProps(
      "DevNinjas",
      "Junior Fullstack Developer",
      "Maringá - Paraná",
      "May 2019 - Sep 2019",
      "First job as a developer, hired after a selection process that started as an internship. Worked on maintaining internal and client systems, mainly focused on backend using Node.js with Adonis and Express. Participated in developing a React Native mobile app for controlling a physical device via Bluetooth, responsible for the API layer integrated with the app. Worked in a lean team with code review conducted by the CTO.",
    ),
  ]

  html.div([attribute.class("max-w-4xl mx-auto p-6")], [
    html.div(
      [attribute.class("relative border-l-4 border-primary pl-6 space-y-8")],
      list.map(experiences, fn(experience) { career.view(experience) }),
    ),
  ])
}
