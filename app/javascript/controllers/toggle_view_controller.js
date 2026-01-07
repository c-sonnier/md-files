import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["rendered", "raw", "renderedBtn", "rawBtn"]

  showRendered() {
    this.renderedTarget.classList.remove("hidden")
    this.rawTarget.classList.add("hidden")
    this.renderedBtnTarget.classList.add("active")
    this.rawBtnTarget.classList.remove("active")
  }

  showRaw() {
    this.renderedTarget.classList.add("hidden")
    this.rawTarget.classList.remove("hidden")
    this.renderedBtnTarget.classList.remove("active")
    this.rawBtnTarget.classList.add("active")
  }
}
