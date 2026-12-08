import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "panel"]

  peek() {
    this.show()
  }

  leave() {
    if (!this.pinned) this.panelTarget.classList.add("hidden")
  }

  toggle(event) {
    event.stopPropagation()
    this.pinned = !this.pinned
    this.pinned ? this.show() : this.panelTarget.classList.add("hidden")
  }

  blur(event) {
    if (!this.element.contains(event.relatedTarget)) this.close()
  }

  hide(event) {
    if (!this.element.contains(event.target)) this.close()
  }

  close() {
    this.pinned = false
    this.panelTarget.classList.add("hidden")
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
