import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "panel"]

  peek() {
    this.show()
  }

  show() {
    Object.assign(this.panelTarget.style, { position: "fixed" })
    this.panelTarget.classList.remove("hidden")
    const button = this.buttonTarget.getBoundingClientRect()
    Object.assign(this.panelTarget.style, {
      top: `${button.bottom}px`,
      left: `${Math.max(8, button.left)}px`
    })
  }
}
