import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["darkIcon", "lightIcon"]

  connect() {
    this.updateTheme(this.storedTheme || this.systemTheme)
  }

  toggle() {
    const isDark = this.element.classList.contains("dark")
    const newTheme = isDark ? "light" : "dark"
    this.updateTheme(newTheme)
  }

  updateTheme(theme) {
    if (theme === "dark") {
      this.element.classList.add("dark")
      this.darkIconTarget?.classList.remove("hidden")
      this.lightIconTarget?.classList.add("hidden")
    } else {
      this.element.classList.remove("dark")
      this.darkIconTarget?.classList.add("hidden")
      this.lightIconTarget?.classList.remove("hidden")
    }

    localStorage.setItem("theme", theme)
  }

  get storedTheme() {
    return localStorage.getItem("theme")
  }

  get systemTheme() {
    return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light"
  }
}
