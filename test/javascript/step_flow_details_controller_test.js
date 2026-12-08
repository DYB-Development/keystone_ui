import { test } from "node:test"
import assert from "node:assert/strict"
import StepFlowDetailsController from "../../app/assets/javascripts/keystone_ui/step_flow_details_controller.js"

function panelElement() {
  const classes = new Set(["hidden"])
  return {
    style: {},
    offsetWidth: 256,
    classList: {
      add: (name) => classes.add(name),
      remove: (name) => classes.delete(name),
      contains: (name) => classes.has(name)
    }
  }
}

function doneStepAt(button, inside = () => false) {
  const panel = panelElement()
  const controller = new StepFlowDetailsController({ scope: { element: { contains: inside } } })
  Object.defineProperty(controller, "buttonTarget", { value: { getBoundingClientRect: () => button } })
  Object.defineProperty(controller, "panelTarget", { value: panel })
  return { controller, panel }
}

test("hovering a done step shows its details on the screen just under its button, lined up with its left edge", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 })

  controller.peek()

  assert.deepEqual([panel.classList.contains("hidden"), panel.style.position, panel.style.top, panel.style.left], [false, "fixed", "300px", "120px"])
})

test("moving the pointer off a done step hides its details again", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 })
  controller.peek()

  controller.leave()

  assert.equal(panel.classList.contains("hidden"), true)
})

test("tapping a done step keeps its details shown after the pointer leaves it", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 })

  controller.toggle({ stopPropagation() {} })
  controller.leave()

  assert.equal(panel.classList.contains("hidden"), false)
})

test("tapping an open done step again hides its details", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 })
  controller.toggle({ stopPropagation() {} })

  controller.toggle({ stopPropagation() {} })

  assert.equal(panel.classList.contains("hidden"), true)
})

test("tapping outside an open done step hides its details", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 })
  controller.toggle({ stopPropagation() {} })

  controller.hide({ target: {} })

  assert.equal(panel.classList.contains("hidden"), true)
})

test("moving keyboard focus out of an open done step hides its details", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 })
  controller.toggle({ stopPropagation() {} })

  controller.blur({ relatedTarget: {} })

  assert.equal(panel.classList.contains("hidden"), true)
})

test("moving keyboard focus from a done step's button to its action keeps its details shown", () => {
  const { controller, panel } = doneStepAt({ bottom: 300, left: 120 }, () => true)
  controller.peek()

  controller.blur({ relatedTarget: {} })

  assert.equal(panel.classList.contains("hidden"), false)
})
