import components/about
import components/footer
import components/log
import components/navbar
import gleam/list
import lustre
import lustre/attribute
import lustre/effect.{type Effect}
import lustre/element.{type Element}
import lustre/element/html

pub type Msg {
  ToggleDarkMode
  ToggleMobileMenu
  Navigate(Page)
  PathChanged(String)
}

pub type Page {
  Home
  Log
}

@external(javascript, "./personal_ffi.mjs", "current_path")
fn current_path() -> String

@external(javascript, "./personal_ffi.mjs", "push_path")
fn push_path(path: String, title: String) -> Nil

@external(javascript, "./personal_ffi.mjs", "set_title")
fn set_title(title: String) -> Nil

@external(javascript, "./personal_ffi.mjs", "on_popstate")
fn on_popstate(callback: fn(String) -> Nil) -> Nil

@external(javascript, "./personal_ffi.mjs", "load_dark_mode")
fn load_dark_mode() -> Bool

@external(javascript, "./personal_ffi.mjs", "save_dark_mode")
fn save_dark_mode(is_dark: Bool) -> Nil

pub fn page_for_path(path: String) -> Page {
  case list.contains(["/log", "/log/", "/log/index.html"], path) {
    True -> Log
    False -> Home
  }
}

fn route_meta(page: Page) -> #(String, String) {
  case page {
    Home -> #("/", "albinomn.dev")
    Log -> #("/log", "Log · albinomn.dev")
  }
}

pub type Model {
  Model(page: Page, dark_mode: Bool, open_mobile_menu: Bool)
}

pub fn init(_) -> Model {
  Model(
    page: page_for_path(current_path()),
    dark_mode: load_dark_mode(),
    open_mobile_menu: False,
  )
}

fn init_app(flags: Nil) -> #(Model, Effect(Msg)) {
  let listen_popstate =
    effect.from(fn(dispatch) {
      on_popstate(fn(path) { dispatch(PathChanged(path)) })
    })

  #(init(flags), listen_popstate)
}

pub fn update(model: Model, msg: Msg) -> Model {
  case msg {
    ToggleDarkMode -> {
      let next_dark = !model.dark_mode
      save_dark_mode(next_dark)
      Model(..model, dark_mode: next_dark)
    }
    ToggleMobileMenu ->
      Model(..model, open_mobile_menu: !model.open_mobile_menu)
    Navigate(page) -> {
      let #(path, title) = route_meta(page)
      push_path(path, title)
      Model(..model, page: page, open_mobile_menu: False)
    }
    PathChanged(path) -> {
      let page = page_for_path(path)
      let #(_, title) = route_meta(page)
      set_title(title)
      Model(..model, page: page, open_mobile_menu: False)
    }
  }
}

fn update_app(model: Model, msg: Msg) -> #(Model, Effect(Msg)) {
  #(update(model, msg), effect.none())
}

pub fn view(model: Model) -> Element(Msg) {
  let navbar_props =
    navbar.new(
      model.dark_mode,
      model.open_mobile_menu,
      model.page == Log,
      ToggleDarkMode,
      ToggleMobileMenu,
      Navigate(Home),
      Navigate(Log),
    )

  let track_position = case model.page {
    Home -> "translate-x-0"
    Log -> "-translate-x-1/2"
  }

  let home_slide_classes =
    "w-1/2 shrink-0 px-3 flex flex-col lg:h-full lg:overflow-y-auto custom-scrollbar "
    <> case model.page {
      Home -> ""
      Log -> "max-h-0 overflow-hidden lg:max-h-none"
    }

  let log_slide_classes =
    "w-1/2 shrink-0 px-3 flex flex-col lg:h-full lg:overflow-y-auto custom-scrollbar "
    <> case model.page {
      Log -> ""
      Home -> "max-h-0 overflow-hidden lg:max-h-none"
    }

  html.div(
    [
      attribute.class(
        case model.dark_mode {
          True -> "dark bg-canvas-dark"
          False -> "light bg-canvas-light"
        }
        <> " transition-colors duration-300 font-sans min-h-screen lg:h-dvh lg:overflow-hidden",
      ),
    ],
    [
      html.div(
        [
          attribute.class(
            "max-w-[1140px] flex flex-col mx-auto w-full px-4 sm:px-6 lg:px-8 "
            <> "min-h-screen lg:min-h-0 lg:h-full py-4 sm:py-5 lg:py-5 "
            <> "text-ink dark:text-chalk",
          ),
        ],
        [
          navbar.view(navbar_props),
          // Horizontal sliding viewport for Home <-> Log
          html.div(
            [
              attribute.class("flex-1 min-h-0 -mx-3 overflow-x-hidden"),
            ],
            [
              html.div(
                [
                  attribute.class(
                    "flex w-[200%] h-full will-change-transform "
                    <> "transition-transform duration-500 ease-[cubic-bezier(0.22,1,0.36,1)] "
                    <> track_position,
                  ),
                ],
                [
                  html.div(
                    [
                      attribute.class(home_slide_classes),
                      attribute.attribute("aria-hidden", case model.page {
                        Home -> "false"
                        Log -> "true"
                      }),
                    ],
                    [about.view()],
                  ),
                  html.div(
                    [
                      attribute.class(log_slide_classes),
                      attribute.attribute("aria-hidden", case model.page {
                        Log -> "false"
                        Home -> "true"
                      }),
                    ],
                    [log.view()],
                  ),
                ],
              ),
            ],
          ),
          footer.view(),
        ],
      ),
    ],
  )
}

pub fn main() {
  let app = lustre.application(init_app, update_app, view)

  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}
