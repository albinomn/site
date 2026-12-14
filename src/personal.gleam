import components/about
import components/footer
import components/log
import components/navbar
import gleam/list
import lustre
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

pub type Msg {
  ToggleDarkMode
  ToggleMobileMenu
}

pub type Page {
  Home
  Log
}

@external(javascript, "./personal_ffi.mjs", "current_path")
fn current_path() -> String

pub fn page_for_path(path: String) -> Page {
  case list.contains(["/log", "/log/", "/log/index.html"], path) {
    True -> Log
    False -> Home
  }
}

pub type Model {
  Model(page: Page, dark_mode: Bool, open_mobile_menu: Bool)
}

pub fn init(_) -> Model {
  Model(
    page: page_for_path(current_path()),
    dark_mode: True,
    open_mobile_menu: False,
  )
}

pub fn update(model: Model, msg: Msg) -> Model {
  case msg {
    ToggleDarkMode -> Model(..model, dark_mode: !model.dark_mode)
    ToggleMobileMenu ->
      Model(..model, open_mobile_menu: !model.open_mobile_menu)
  }
}

pub fn view(model: Model) -> Element(Msg) {
  let navbar_props =
    navbar.new(
      model.dark_mode,
      model.open_mobile_menu,
      model.page == Log,
      ToggleDarkMode,
      ToggleMobileMenu,
    )

  let page_content = case model.page {
    Home -> [about.view(), footer.view()]
    Log -> [log.view(), footer.view()]
  }

  html.div(
    [
      attribute.class(
        case model.dark_mode {
          True -> "dark bg-forest"
          False -> "light bg-mist"
        }
        <> " transition-all duration-300 min-h-screen",
      ),
    ],
    [
      html.div(
        [
          attribute.class(
            "max-w-[1080px] min-h-screen flex flex-col mx-auto w-full p-4 "
            <> "text-ink dark:text-chalk",
          ),
        ],
        [navbar.view(navbar_props), ..page_content],
      ),
    ],
  )
}

pub fn main() {
  let app = lustre.simple(init, update, view)

  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}
