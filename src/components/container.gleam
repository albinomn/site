import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

type ContainerProps(a) =
  List(Element(a))

pub fn view(children: ContainerProps(a)) -> Element(a) {
  html.div(
    [
      attribute.class(
        "w-full rounded-2xl px-5 py-4 "
        <> "bg-surface-light dark:bg-surface-dark "
        <> "border border-white/60 dark:border-white/[0.05] "
        <> "shadow-neu dark:shadow-dark-neu "
        <> "text-muted-light dark:text-muted-dark "
        <> "transition-all duration-300",
      ),
    ],
    children,
  )
}
