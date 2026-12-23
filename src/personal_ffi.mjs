export function current_path() {
  if (typeof window === "undefined") {
    return "/";
  }
  return window.location.pathname;
}

export function push_path(path, title) {
  try {
    if (typeof window !== "undefined" && window.history) {
      if (window.location.pathname !== path) {
        window.history.pushState({}, "", path);
      }
      if (typeof document !== "undefined" && title) {
        document.title = title;
      }
    }
  } catch {
    // Ignore history errors in restricted environments
  }
}

export function set_title(title) {
  try {
    if (typeof document !== "undefined" && title) {
      document.title = title;
    }
  } catch {
    // Ignore document errors in restricted environments
  }
}

export function on_popstate(callback) {
  if (typeof window === "undefined") {
    return;
  }
  window.addEventListener("popstate", () => {
    callback(window.location.pathname);
  });
}

export function load_dark_mode() {
  try {
    if (typeof window === "undefined" || !window.localStorage) {
      return true;
    }
    const saved = window.localStorage.getItem("albinomn-theme");
    if (saved === "light") {
      return false;
    }
    return true;
  } catch {
    return true;
  }
}

export function save_dark_mode(is_dark) {
  try {
    if (typeof window !== "undefined" && window.localStorage) {
      window.localStorage.setItem("albinomn-theme", is_dark ? "dark" : "light");
    }
  } catch {
    // Ignore storage errors in restricted environments
  }
}
