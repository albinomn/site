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
        <> "bg-clouds dark:bg-midnight-blue "
        <> "shadow-neu dark:shadow-dark-neu text-asbestos dark:text-concrete "
        <> "transition-all duration-300",
      ),
    ],
    children,
  )
}
