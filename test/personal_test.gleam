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
