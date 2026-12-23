import gleeunit
import gleeunit/should
import personal

pub fn main() {
  gleeunit.main()
}

pub fn home_path_test() {
  personal.page_for_path("/")
  |> should.equal(personal.Home)
}

pub fn unknown_path_falls_back_to_home_test() {
  personal.page_for_path("/unknown")
  |> should.equal(personal.Home)
}

pub fn log_path_test() {
  personal.page_for_path("/log")
  |> should.equal(personal.Log)
}

pub fn log_trailing_slash_test() {
  personal.page_for_path("/log/")
  |> should.equal(personal.Log)
}

pub fn log_index_path_test() {
  personal.page_for_path("/log/index.html")
  |> should.equal(personal.Log)
}

pub fn toggle_dark_mode_test() {
  let model = personal.Model(personal.Home, True, False)
  let updated = personal.update(model, personal.ToggleDarkMode)
  updated.dark_mode
  |> should.equal(False)
}

pub fn toggle_mobile_menu_test() {
  let model = personal.Model(personal.Home, True, False)
  let updated = personal.update(model, personal.ToggleMobileMenu)
  updated.open_mobile_menu
  |> should.equal(True)
}

pub fn navigate_to_log_keeps_menu_open_test() {
  let model = personal.Model(personal.Home, True, True)
  let updated = personal.update(model, personal.Navigate(personal.Log))
  updated.page
  |> should.equal(personal.Log)
  updated.open_mobile_menu
  |> should.equal(True)
}

pub fn path_changed_updates_page_test() {
  let model = personal.Model(personal.Log, True, False)
  let updated = personal.update(model, personal.PathChanged("/"))
  updated.page
  |> should.equal(personal.Home)
}
