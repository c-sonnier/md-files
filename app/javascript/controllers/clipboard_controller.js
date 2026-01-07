import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["source", "button"]
  static values = { content: String }

  copy() {
    const content = this.hasContentValue ? this.contentValue : this.sourceTarget.textContent
    navigator.clipboard.writeText(content).then(() => {
      const originalText = this.buttonTarget.textContent
      this.buttonTarget.textContent = "Copied!"
      setTimeout(() => {
        this.buttonTarget.textContent = originalText
      }, 2000)
    })
  }
}
