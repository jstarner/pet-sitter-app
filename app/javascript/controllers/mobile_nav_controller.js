import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "menu", "menuIcon", "closeIcon"]

  connect() {
    this.closeMenu()
  }

  toggle() {
    if (this.menuOpen()) {
      this.closeMenu()
    } else {
      this.openMenu()
    }
  }

  close() {
    this.closeMenu()
  }

  menuOpen() {
    return !this.menuTarget.classList.contains("hidden")
  }

  openMenu() {
    this.menuTarget.classList.remove("hidden")
    this.buttonTarget.setAttribute("aria-expanded", "true")
    this.menuIconTarget.classList.add("hidden")
    this.closeIconTarget.classList.remove("hidden")
  }

  closeMenu() {
    this.menuTarget.classList.add("hidden")
    this.buttonTarget.setAttribute("aria-expanded", "false")
    this.menuIconTarget.classList.remove("hidden")
    this.closeIconTarget.classList.add("hidden")
  }
}
