import { Controller } from "@hotwired/stimulus"

const STORAGE_KEY = "theme"
const DARK_THEME = "dark"
const LIGHT_THEME = "light"

export default class extends Controller {
  static targets = ["sunIcon", "moonIcon"]

  connect() {
    this.applyTheme(this.preferredTheme())
  }

  toggle() {
    const nextTheme = this.currentTheme() === DARK_THEME ? LIGHT_THEME : DARK_THEME
    this.applyTheme(nextTheme)
    this.persistTheme(nextTheme)
  }

  preferredTheme() {
    const storedTheme = this.readStoredTheme()
    if ([LIGHT_THEME, DARK_THEME].includes(storedTheme)) {
      return storedTheme
    }

    return window.matchMedia("(prefers-color-scheme: dark)").matches ? DARK_THEME : LIGHT_THEME
  }

  currentTheme() {
    return document.documentElement.dataset.theme === DARK_THEME ? DARK_THEME : LIGHT_THEME
  }

  applyTheme(theme) {
    document.documentElement.dataset.theme = theme
    document.documentElement.style.colorScheme = theme

    const switchTheme = theme === DARK_THEME ? LIGHT_THEME : DARK_THEME
    this.element.setAttribute("aria-label", `Switch to ${switchTheme} mode`)

    const showSunIcon = theme === LIGHT_THEME
    this.sunIconTarget.classList.toggle("hidden", !showSunIcon)
    this.moonIconTarget.classList.toggle("hidden", showSunIcon)
  }

  readStoredTheme() {
    try {
      return localStorage.getItem(STORAGE_KEY)
    } catch (_) {
      return null
    }
  }

  persistTheme(theme) {
    try {
      localStorage.setItem(STORAGE_KEY, theme)
    } catch (_) {
      // Ignore storage write failures and keep the current in-memory theme.
    }
  }
}
