import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["start"]

  connect() {
    if (!this.hasStartTarget) return

    this.element.scrollLeft += this.startTarget.getBoundingClientRect().left - this.element.getBoundingClientRect().left
  }
}
