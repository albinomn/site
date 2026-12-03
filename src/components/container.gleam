import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

type ContainerProps(a) =
  List(Element(a))

pub fn view(children: ContainerProps(a)) -> Element(a) {
  html.div(
    [
      attribute.class(
        "mt-3 min-h-12 w-full rounded-xl p-4 "
        <> "bg-surface dark:bg-surface-dark "
        <> "shadow-neu dark:shadow-dark-neu text-ink-muted dark:text-ink-dark-muted "
        <> "transition-all duration-300",
      ),
    ],
    children,
  )
}
