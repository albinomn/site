import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/svg
import lustre/event

pub opaque type NavbarProps(msg) {
  NavbarProps(
    toggle_dark: msg,
    toggle_menu: msg,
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
) -> NavbarProps(msg) {
  NavbarProps(toggle_dark, toggle_menu, dark, open_menu, log_page)
}

pub fn view(props: NavbarProps(msg)) -> Element(msg) {
  html.nav(
    [
      attribute.class(
        "w-full rounded-xl p-4 md:flex md:justify-between md:items-center "
        <> "bg-paper dark:bg-pine "
        <> "shadow-neu dark:shadow-dark-neu "
        <> "transition-all duration-300",
      ),
    ],
    [
      // Logo section
      html.div([attribute.class("flex justify-between items-center gap-4")], [
        html.a(
          [
            attribute.href("/"),
            attribute.class(
              "text-xl font-bold text-leaf-deep dark:text-brand "
              <> "hover:text-forest dark:hover:text-leaf-bright "
              <> "transition-colors",
            ),
          ],
          [element.text("AMN")],
        ),
        html.label(
          [attribute.class("w-10 h-7 cursor-pointer md:hidden relative ")],
          [
            html.input([
              attribute.type_("checkbox"),
              attribute.id("burguer"),
              attribute.class("hidden peer"),
              event.on_click(props.toggle_menu),
            ]),
            html.span(
              [
                attribute.class(
                  "absolute h-[2px] w-full bg-ink dark:bg-chalk rounded-full transition-all duration-300 ease-in-out "
                  <> "origin-[left_center] "
                  <> "peer-checked:rotate-45 peer-checked:-translate-y-[3px]",
                ),
              ],
              [],
            ),
            html.span(
              [
                attribute.class(
                  "absolute h-[2px] w-full bg-ink dark:bg-chalk rounded-full left-0 transition-all rotate-0 duration-300 ease-in-out "
                  <> "top-1/2 -translate-y-1/2 origin-[left_center] "
                  <> "peer-checked:opacity-0 peer-checked:w-0",
                ),
              ],
              [],
            ),
            html.span(
              [
                attribute.class(
                  "absolute h-[2px] w-full bg-ink dark:bg-chalk rounded-full transition-all duration-300 ease-in-out "
                  <> "top-full -translate-y-full origin-[left_center] "
                  <> "peer-checked:-rotate-45 peer-checked:-translate-y-[3px]",
                ),
              ],
              [],
            ),
          ],
        ),
      ]),
      // Links section
      html.div(
        [
          attribute.class(
            "flex-col justify-center items-center md:block md:h-full ",
          ),
        ],
        [
          html.div(
            [
              attribute.class(
                "md:gap-4 md:flex md:h-12 font-medium "
                <> "text-ink "
                <> "dark:text-chalk "
                <> "transition-all duration-300 md:overflow-visible "
                <> case props.open_menu {
                  True -> "h-12"
                  False -> "h-0 overflow-hidden"
                },
              ),
            ],
            [
              // html.button(
              //   [
              //     attribute.class(
              //       "rounded-md py-1 px-3 uppercase "
              //       <> "shadow-neu active:shadow-neu-inner "
              //       <> "dark:shadow-dark-neu dark:active:shadow-dark-neu-inner "
              //       <> "w-full",
              //     ),
              //   ],
              //   [icon.github_logo([attribute.class("w-2")])],
              // ),
              html.a(
                [
                  attribute.href(case props.log_page {
                    True -> "/"
                    False -> "/log"
                  }),
                  attribute.class(
                    "flex items-center justify-center rounded-xl py-1.5 px-5 uppercase mt-5 md:mt-0 cursor-pointer font-semibold "
                    <> "bg-paper dark:bg-pine "
                    <> "text-leaf-deep dark:text-brand "
                    <> "hover:text-forest dark:hover:text-leaf-bright "
                    <> "shadow-neu active:shadow-neu-inner "
                    <> "dark:shadow-dark-neu dark:active:shadow-dark-neu-inner "
                    <> "transition-all w-full",
                  ),
                ],
                [
                  element.text(case props.log_page {
                    True -> "Home"
                    False -> "Log"
                  }),
                ],
              ),
              html.label(
                [
                  attribute.class(
                    "md:flex md:items-center cursor-pointer "
                    <> case props.open_menu {
                      True -> "absolute top-7 left-[70%]"
                      _ -> ""
                    },
                  ),
                ],
                [
                  html.div(
                    [
                      attribute.class(
                        "h-[32px] w-[64px] p-[2px] overflow-hidden rounded-full "
                        <> "bg-paper dark:bg-pine "
                        <> "shadow-neu-switch "
                        <> "dark:shadow-dark-neu-switch",
                      ),
                    ],
                    [
                      html.input([
                        attribute.type_("checkbox"),
                        attribute.name("check"),
                        attribute.value("check"),
                        attribute.checked(props.dark),
                        attribute.class("hidden peer"),
                        event.on_click(props.toggle_dark),
                      ]),
                      html.div(
                        [
                          attribute.class(
                            "top-0 left-0 h-full w-[28px] rounded-full "
                            <> "bg-paper dark:bg-moss "
                            <> "shadow-slider dark:shadow-none "
                            <> "transition-all duration-[350ms] "
                            <> case props.dark {
                              True -> "translate-x-[32px] rotate-[120deg]"
                              False -> "translate-x-0 rotate-0"
                            },
                          ),
                        ],
                        [
                          case props.dark {
                            True ->
                              moon_icon([
                                attribute.class("text-brand p-1 w-full"),
                              ])
                            False ->
                              sun_icon([
                                attribute.class("text-leaf-deep p-1 w-full"),
                              ])
                          },
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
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
          "M2.89998 0.499976C2.89998 0.279062 2.72089 0.0999756 2.49998 0.0999756C2.27906 0.0999756 2.09998 0.279062 2.09998 0.499976V1.09998H1.49998C1.27906 1.09998 1.09998 1.27906 1.09998 1.49998C1.09998 1.72089 1.27906 1.89998 1.49998 1.89998H2.09998V2.49998C2.09998 2.72089 2.27906 2.89998 2.49998 2.89998C2.72089 2.89998 2.89998 2.72089 2.89998 2.49998V1.89998H3.49998C3.72089 1.89998 3.89998 1.72089 3.89998 1.49998C3.89998 1.27906 3.72089 1.09998 3.49998 1.09998H2.89998V0.499976ZM5.89998 3.49998C5.89998 3.27906 5.72089 3.09998 5.49998 3.09998C5.27906 3.09998 5.09998 3.27906 5.09998 3.49998V4.09998H4.49998C4.27906 4.09998 4.09998 4.27906 4.09998 4.49998C4.09998 4.72089 4.27906 4.89998 4.49998 4.89998H5.09998V5.49998C5.09998 5.72089 5.27906 5.89998 5.49998 5.89998C5.72089 5.89998 5.89998 5.72089 5.89998 5.49998V4.89998H6.49998C6.72089 4.89998 6.89998 4.72089 6.89998 4.49998C6.89998 4.27906 6.72089 4.09998 6.49998 4.09998H5.89998V3.49998ZM1.89998 6.49998C1.89998 6.27906 1.72089 6.09998 1.49998 6.09998C1.27906 6.09998 1.09998 6.27906 1.09998 6.49998V7.09998H0.499976C0.279062 7.09998 0.0999756 7.27906 0.0999756 7.49998C0.0999756 7.72089 0.279062 7.89998 0.499976 7.89998H1.09998V8.49998C1.09998 8.72089 1.27906 8.89998 1.49998 8.89998C1.72089 8.89998 1.89998 8.72089 1.89998 8.49998V7.89998H2.49998C2.72089 7.89998 2.89998 7.72089 2.89998 7.49998C2.89998 7.27906 2.72089 7.09998 2.49998 7.09998H1.89998V6.49998ZM9.69665 1.15836C9.53277 1.10665 9.35479 1.1695 9.25918 1.31286C9.16357 1.45622 9.17313 1.64488 9.28268 1.77807C9.99776 2.64733 10.4271 3.76045 10.4271 4.97498C10.4271 7.75251 8.17545 10.0042 5.39792 10.0042C4.18339 10.0042 3.07027 9.57482 2.20101 8.85974C2.06782 8.75019 1.87916 8.74063 1.7358 8.83624C1.59244 8.93185 1.52959 9.10983 1.5813 9.27371C2.39051 11.8384 4.78973 13.7 7.62498 13.7C11.1243 13.7 13.9612 10.8631 13.9612 7.36373C13.9612 4.52849 12.0996 2.12926 9.53495 1.32005L9.69665 1.15836ZM10.471 2.7433C12.028 3.69487 13.0612 5.40844 13.0612 7.36373C13.0612 10.3661 10.6274 12.8 7.62498 12.8C5.66969 12.8 3.95612 11.7668 3.00455 10.2098C3.73896 10.6537 4.59936 10.9042 5.39792 10.9042C8.67252 10.9042 11.3271 8.24958 11.3271 4.97498C11.3271 4.17642 11.0766 3.31602 10.6327 2.58161L10.471 2.7433Z",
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
