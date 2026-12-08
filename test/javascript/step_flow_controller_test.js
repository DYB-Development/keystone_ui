import { test } from "node:test"
import assert from "node:assert/strict"
import StepFlowController from "../../app/assets/javascripts/keystone_ui/step_flow_controller.js"

test("connecting scrolls the row sideways so the first step not done sits at its left edge", () => {
  const row = { scrollLeft: 40, getBoundingClientRect: () => ({ left: 16 }) }
  const start = { getBoundingClientRect: () => ({ left: 616 }) }
  const controller = new StepFlowController({ scope: { element: row } })
  Object.defineProperty(controller, "hasStartTarget", { value: true })
  Object.defineProperty(controller, "startTarget", { value: start })

  controller.connect()

  assert.equal(row.scrollLeft, 640)
})
