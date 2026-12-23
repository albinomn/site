import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/svg
import lustre/event

pub opaque type NavbarProps(msg) {
  NavbarProps(
    toggle_dark: msg,
    toggle_menu: msg,
    go_home: msg,
    go_log: msg,
    dark: Bool,
    open_menu: Bool,
    log_page: Bool,
  )
}

pub fn new(
  dark: Bool,
  open_menu: Bool,
  log_page: Bool,
  toggle_dark: msg,
  toggle_menu: msg,
  go_home: msg,
  go_log: msg,
) -> NavbarProps(msg) {
  NavbarProps(
    toggle_dark,
    toggle_menu,
    go_home,
    go_log,
    dark,
    open_menu,
    log_page,
  )
}

pub fn view(props: NavbarProps(msg)) -> Element(msg) {
  html.nav(
    [
      attribute.class(
        "w-full shrink-0 rounded-2xl px-5 py-2.5 "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu dark:shadow-dark-neu "
        <> "transition-all duration-300",
      ),
    ],
    [
      html.div([attribute.class("flex items-center justify-between gap-4")], [
        // Brand wordmark
        html.a(
          [
            attribute.href("/"),
            event.on_click(props.go_home) |> event.prevent_default,
            attribute.class(
              "text-lg font-bold tracking-tight whitespace-nowrap "
              <> "text-ink dark:text-chalk "
              <> "hover:opacity-85 transition-opacity",
            ),
          ],
          [
            html.span([], [element.text("albinomn")]),
            html.span([attribute.class("text-brand-deep dark:text-brand")], [
              element.text(".dev"),
            ]),
          ],
        ),
        // Desktop center navigation links (neumorphic buttons, pressed when active/clicked)
        html.div([attribute.class("hidden md:flex items-center gap-2.5")], [
          nav_link("/", "Home", !props.log_page, props.go_home),
          nav_link("/log", "Log", props.log_page, props.go_log),
        ]),
        // Desktop right controls
        html.div([attribute.class("hidden md:flex items-center")], [
          theme_toggle(props),
        ]),
        // Mobile right controls
        html.div([attribute.class("flex items-center gap-3 md:hidden")], [
          theme_toggle(props),
          mobile_menu_button(props),
        ]),
      ]),
      // Mobile collapsible drawer
      html.div(
        [
          attribute.class(
            "md:hidden overflow-hidden transition-all duration-300 "
            <> case props.open_menu {
              True ->
                "max-h-72 mt-3 pt-3 border-t border-ink/10 dark:border-white/[0.06]"
              False -> "max-h-0"
            },
          ),
        ],
        [
          html.div([attribute.class("flex flex-col gap-3 px-2 pt-1 pb-2.5")], [
            mobile_nav_link("/", "Home", !props.log_page, props.go_home),
            mobile_nav_link("/log", "Log", props.log_page, props.go_log),
          ]),
        ],
      ),
    ],
  )
}

fn nav_link(
  href: String,
  label: String,
  active: Bool,
  on_navigate: msg,
) -> Element(msg) {
  let state_classes = case active {
    True ->
      "text-brand-deep dark:text-brand font-semibold "
      <> "bg-recessed-light dark:bg-recessed-dark "
      <> "shadow-neu-inner dark:shadow-dark-neu-inner"
    False ->
      "text-ink/80 dark:text-chalk/85 font-semibold "
      <> "bg-surface-light dark:bg-surface-dark "
      <> "shadow-neu-sm dark:shadow-dark-neu-sm "
      <> "hover:text-brand-deep dark:hover:text-brand "
      <> "active:translate-y-[0.5px] "
      <> "active:bg-recessed-light dark:active:bg-recessed-dark "
      <> "active:text-brand-deep dark:active:text-brand "
      <> "active:shadow-neu-inner dark:active:shadow-dark-neu-inner"
  }

  html.a(
    [
      attribute.href(href),
      event.on_click(on_navigate) |> event.prevent_default,
      attribute.class(
        "inline-flex items-center justify-center rounded-xl px-4 py-1.5 text-xs uppercase tracking-wider "
        <> "transition-all duration-150 select-none "
        <> state_classes,
      ),
    ],
    [element.text(label)],
  )
}

fn mobile_nav_link(
  href: String,
  label: String,
  active: Bool,
  on_navigate: msg,
) -> Element(msg) {
  let state_classes = case active {
    True ->
      "text-brand-deep dark:text-brand bg-recessed-light dark:bg-recessed-dark "
      <> "shadow-neu-inner dark:shadow-dark-neu-inner"
    False ->
      "text-ink dark:text-chalk bg-surface-light dark:bg-surface-dark "
      <> "shadow-neu-sm dark:shadow-dark-neu-sm "
      <> "active:bg-recessed-light dark:active:bg-recessed-dark "
      <> "active:text-brand-deep dark:active:text-brand "
      <> "active:shadow-neu-inner dark:active:shadow-dark-neu-inner"
  }

  html.a(
    [
      attribute.href(href),
      event.on_click(on_navigate) |> event.prevent_default,
      attribute.class(
        "w-full text-center rounded-xl py-2.5 px-4 text-xs uppercase tracking-wider font-semibold "
        <> "transition-all duration-200 select-none "
        <> state_classes,
      ),
    ],
    [element.text(label)],
  )
}

fn mobile_menu_button(props: NavbarProps(msg)) -> Element(msg) {
  html.button(
    [
      attribute.type_("button"),
      attribute.attribute("aria-label", "Toggle navigation menu"),
      attribute.attribute("aria-expanded", case props.open_menu {
        True -> "true"
        False -> "false"
      }),
      event.on_click(props.toggle_menu),
      attribute.class(
        "flex h-9 w-9 items-center justify-center rounded-xl cursor-pointer "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu-sm dark:shadow-dark-neu-sm "
        <> "active:shadow-neu-inner dark:active:shadow-dark-neu-inner "
        <> "transition-all duration-200",
      ),
    ],
    [
      html.div([attribute.class("relative w-4 h-3.5")], [
        html.span(
          [
            attribute.class(
              "absolute left-0 h-[2px] w-full rounded-full bg-brand-deep dark:bg-brand "
              <> "transition-all duration-300 "
              <> case props.open_menu {
                True -> "top-1/2 -translate-y-1/2 rotate-45"
                False -> "top-0"
              },
            ),
          ],
          [],
        ),
        html.span(
          [
            attribute.class(
              "absolute left-0 top-1/2 -translate-y-1/2 h-[2px] w-full rounded-full "
              <> "bg-brand-deep dark:bg-brand transition-all duration-300 "
              <> case props.open_menu {
                True -> "opacity-0 scale-x-0"
                False -> "opacity-100"
              },
            ),
          ],
          [],
        ),
        html.span(
          [
            attribute.class(
              "absolute left-0 h-[2px] w-full rounded-full bg-brand-deep dark:bg-brand "
              <> "transition-all duration-300 "
              <> case props.open_menu {
                True -> "top-1/2 -translate-y-1/2 -rotate-45"
                False -> "bottom-0"
              },
            ),
          ],
          [],
        ),
      ]),
    ],
  )
}

fn theme_toggle(props: NavbarProps(msg)) -> Element(msg) {
  html.button(
    [
      attribute.type_("button"),
      attribute.attribute("aria-label", "Toggle color theme"),
      event.on_click(props.toggle_dark),
      attribute.class(
        "flex items-center cursor-pointer h-[30px] w-[56px] p-[3px] rounded-full "
        <> "bg-recessed-light dark:bg-recessed-dark "
        <> "border border-white/40 dark:border-white/[0.04] "
        <> "shadow-neu-switch dark:shadow-dark-neu-switch "
        <> "transition-all duration-300",
      ),
    ],
    [
      html.div(
        [
          attribute.class(
            "flex items-center justify-center h-[24px] w-[24px] rounded-full "
            <> "bg-surface-light dark:bg-surface-dark "
            <> "shadow-slider dark:shadow-dark-neu-sm "
            <> "transition-all duration-[350ms] ease-in-out "
            <> case props.dark {
              True -> "translate-x-[26px] rotate-[120deg]"
              False -> "translate-x-0 rotate-0"
            },
          ),
        ],
        [
          case props.dark {
            True -> moon_icon([attribute.class("text-brand w-3.5 h-3.5")])
            False -> sun_icon([attribute.class("text-brand-deep w-3.5 h-3.5")])
          },
        ],
      ),
    ],
  )
}

fn moon_icon(attrs: List(Attribute(msg))) -> Element(msg) {
  html.svg(
    [
      attribute.attribute("viewBox", "0 0 15 15"),
      attribute.attribute("fill", "none"),
      attribute.attribute("xmlns", "http://www.w3.org/2000/svg"),
      ..attrs
    ],
    [
      svg.path([
        attribute.attribute(
          "d",
          "M2.89998 0.499976C2.89998 0.279062 2.72089 0.0999756 2.49998 0.0999756C2.27906 0.0999756 2.09998 0.279062 2.09998 0.499976V1.09998H1.49998C1.27906 1.09998 1.09998 1.27906 1.09998 1.49998C1.09998 1.72089 1.27906 1.89998 1.49998 1.89998H2.09998V2.49998C2.09998 2.72089 2.27906 2.89998 2.49998 2.89998C2.72089 2.89998 2.89998 2.72089 2.89998 2.49998V1.89998H3.49998C3.72089 1.89998 3.89998 1.72089 3.89998 1.49998C3.89998 1.27906 3.72089 1.09998 3.49998 1.09998H2.89998V0.499976ZM9.69665 1.15836C9.53277 1.10665 9.35479 1.1695 9.25918 1.31286C9.16357 1.45622 9.17313 1.64488 9.28268 1.77807C9.99776 2.64733 10.4271 3.76045 10.4271 4.97498C10.4271 7.75251 8.17545 10.0042 5.39792 10.0042C4.18339 10.0042 3.07027 9.57482 2.20101 8.85974C2.06782 8.75019 1.87916 8.74063 1.7358 8.83624C1.59244 8.93185 1.52959 9.10983 1.5813 9.27371C2.39051 11.8384 4.78973 13.7 7.62498 13.7C11.1243 13.7 13.9612 10.8631 13.9612 7.36373C13.9612 4.52849 12.0996 2.12926 9.53495 1.32005L9.69665 1.15836ZM10.471 2.7433C12.028 3.69487 13.0612 5.40844 13.0612 7.36373C13.0612 10.3661 10.6274 12.8 7.62498 12.8C5.66969 12.8 3.95612 11.7668 3.00455 10.2098C3.73896 10.6537 4.59936 10.9042 5.39792 10.9042C8.67252 10.9042 11.3271 8.24958 11.3271 4.97498C11.3271 4.17642 11.0766 3.31602 10.6327 2.58161L10.471 2.7433Z",
        ),
        attribute.attribute("fill", "currentColor"),
        attribute.attribute("fill-rule", "evenodd"),
        attribute.attribute("clip-rule", "evenodd"),
      ]),
    ],
  )
}

fn sun_icon(attrs: List(Attribute(msg))) -> Element(msg) {
  html.svg(
    [
      attribute.attribute("viewBox", "0 0 15 15"),
      attribute.attribute("fill", "none"),
      attribute.attribute("xmlns", "http://www.w3.org/2000/svg"),
      ..attrs
    ],
    [
      svg.path([
        attribute.attribute(
          "d",
          "M7.5 0C7.77614 0 8 0.223858 8 0.5V2.5C8 2.77614 7.77614 3 7.5 3C7.22386 3 7 2.77614 7 2.5V0.5C7 0.223858 7.22386 0 7.5 0ZM2.1967 2.1967C2.39196 2.00144 2.70854 2.00144 2.90381 2.1967L4.31802 3.61091C4.51328 3.80617 4.51328 4.12276 4.31802 4.31802C4.12276 4.51328 3.80617 4.51328 3.61091 4.31802L2.1967 2.90381C2.00144 2.70854 2.00144 2.39196 2.1967 2.1967ZM0.5 7C0.223858 7 0 7.22386 0 7.5C0 7.77614 0.223858 8 0.5 8H2.5C2.77614 8 3 7.77614 3 7.5C3 7.22386 2.77614 7 2.5 7H0.5ZM2.1967 12.8033C2.00144 12.608 2.00144 12.2915 2.1967 12.0962L3.61091 10.682C3.80617 10.4867 4.12276 10.4867 4.31802 10.682C4.51328 10.8772 4.51328 11.1938 4.31802 11.3891L2.90381 12.8033C2.70854 12.9986 2.39196 12.9986 2.1967 12.8033ZM12.5 7C12.2239 7 12 7.22386 12 7.5C12 7.77614 12.2239 8 12.5 8H14.5C14.7761 8 15 7.77614 15 7.5C15 7.22386 14.7761 7 14.5 7H12.5ZM10.682 4.31802C10.4867 4.12276 10.4867 3.80617 10.682 3.61091L12.0962 2.1967C12.2915 2.00144 12.608 2.00144 12.8033 2.1967C12.9986 2.39196 12.9986 2.70854 12.8033 2.90381L11.3891 4.31802C11.1938 4.51328 10.8772 4.51328 10.682 4.31802ZM8 12.5C8 12.2239 7.77614 12 7.5 12C7.22386 12 7 12.2239 7 12.5V14.5C7 14.7761 7.22386 15 7.5 15C7.77614 15 8 14.7761 8 14.5V12.5ZM10.682 10.682C10.8772 10.4867 11.1938 10.4867 11.3891 10.682L12.8033 12.0962C12.9986 12.2915 12.9986 12.608 12.8033 12.8033C12.608 12.9986 12.2915 12.9986 12.0962 12.8033L10.682 11.3891C10.4867 11.1938 10.4867 10.8772 10.682 10.682ZM5.5 7.5C5.5 6.39543 6.39543 5.5 7.5 5.5C8.60457 5.5 9.5 6.39543 9.5 7.5C9.5 8.60457 8.60457 9.5 7.5 9.5C6.39543 9.5 5.5 8.60457 5.5 7.5ZM7.5 4.5C5.84315 4.5 4.5 5.84315 4.5 7.5C4.5 9.15685 5.84315 10.5 7.5 10.5C9.15685 10.5 10.5 9.15685 10.5 7.5C10.5 5.84315 9.15685 4.5 7.5 4.5Z",
        ),
        attribute.attribute("fill", "currentColor"),
        attribute.attribute("fill-rule", "evenodd"),
        attribute.attribute("clip-rule", "evenodd"),
      ]),
    ],
  )
}
