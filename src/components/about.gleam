import components/timeline
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

@external(javascript, "./about_ffi.mjs", "is_dev")
fn is_dev() -> Bool

pub fn view() -> Element(a) {
  let image_src = case is_dev() {
    True -> "https://albinomn.github.io/site/static/eu.webp"
    False -> "/site/static/eu.webp"
  }

  html.div([], [
    html.div([attribute.class("md:flex pt-5 gap-4")], [
      html.img([
        attribute.class("md:w-72 shadow-neu dark:shadow-dark-neu rounded-xl"),
        attribute.src(image_src),
      ]),
      html.div(
        [
          attribute.class(
            "p-5 mt-3 md:mt-0 md:max-h-72 custom-scrollbar rounded-xl "
            <> "bg-surface dark:bg-surface-dark "
            <> "shadow-neu dark:shadow-dark-neu",
          ),
        ],
        [
          html.h2(
            [
              attribute.class(
                "font-bold text-2xl text-primary-deep dark:text-primary",
              ),
            ],
            [element.text("Hey there!")],
          ),
          html.p([attribute.class("leading-relaxed inline")], [
            html.p(
              [
                attribute.class(
                  "font-bold inline text-lg text-primary-hover dark:text-primary-light",
                ),
              ],
              [element.text("I’m Albino")],
            ),
            html.p([attribute.class("inline")], [
              element.text(
                "—a creator, problem-solver, and speed enthusiast who thrives on precision, performance, and pushing limits. Whether it’s designing seamless digital experiences or shaving seconds off a lap time, I love the thrill of crafting something exceptional.",
              ),
            ]),
            html.p([], [
              element.text(
                "When I’m not deep in creative work, you’ll likely find me behind the wheel at a track day, enjoying the art of speed and control. There's something about the way a well-balanced machine flows through corners that mirrors the elegance of a well-structured idea—it’s all about rhythm, adaptability, and execution. Let’s build something amazing—or talk cars. Either way, I’m in.",
              ),
            ]),
          ]),
        ],
      ),
    ]),
    timeline.view(),
  ])
}
