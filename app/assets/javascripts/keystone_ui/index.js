import ColorPickerController from "keystone_ui/color_picker_controller"
import MultiSelectController from "keystone_ui/multi_select_controller"
import SearchSelectController from "keystone_ui/search_select_controller"
import SwipeDeckController from "keystone_ui/swipe_deck_controller"
import SortableListController from "keystone_ui/sortable_list_controller"
import ColumnPickerController from "keystone_ui/column_picker_controller"
import FileUploadController from "keystone_ui/file_upload_controller"
import DropdownController from "keystone_ui/dropdown_controller"
import ActionMenuController from "keystone_ui/action_menu_controller"
import DismissController from "keystone_ui/dismiss_controller"
import ReadingHoldController from "keystone_ui/reading_hold_controller"
import ModalController from "keystone_ui/modal_controller"
import ClipboardController from "keystone_ui/clipboard_controller"
import TabSwitcherController from "keystone_ui/tab_switcher_controller"
import AccordionController from "keystone_ui/accordion_controller"
import StatCardInfoController from "keystone_ui/stat_card_info_controller"
import InfoController from "keystone_ui/info_controller"
import AutoSubmitController from "keystone_ui/auto_submit_controller"
import LineChartController from "keystone_ui/line_chart_controller"
import ThemeToggleController from "keystone_ui/theme_toggle_controller"
import RowDetailController from "keystone_ui/row_detail_controller"
import StepFlowController from "keystone_ui/step_flow_controller"
import StepFlowDetailsController from "keystone_ui/step_flow_details_controller"
import { keepPageThemeInStep } from "keystone_ui/page_theme"

export function registerControllers(application) {
  application.register("color-picker", ColorPickerController)
  application.register("multi-select", MultiSelectController)
  application.register("search-select", SearchSelectController)
  application.register("swipe-deck", SwipeDeckController)
  application.register("sortable-list", SortableListController)
  application.register("column-picker", ColumnPickerController)
  application.register("file-upload", FileUploadController)
  application.register("dropdown", DropdownController)
  application.register("action-menu", ActionMenuController)
  application.register("dismiss", DismissController)
  application.register("reading-hold", ReadingHoldController)
  application.register("modal", ModalController)
  application.register("clipboard", ClipboardController)
  application.register("tab-switcher", TabSwitcherController)
  application.register("accordion", AccordionController)
  application.register("stat-card-info", StatCardInfoController)
  application.register("info", InfoController)
  application.register("auto-submit", AutoSubmitController)
  application.register("line-chart", LineChartController)
  application.register("theme-toggle", ThemeToggleController)
  application.register("row-detail", RowDetailController)
  application.register("step-flow", StepFlowController)
  application.register("step-flow-details", StepFlowDetailsController)
  keepPageThemeInStep()
}

export { ColorPickerController, MultiSelectController, SwipeDeckController, SortableListController, ColumnPickerController, FileUploadController, DropdownController, DismissController, ReadingHoldController, ModalController, ClipboardController, TabSwitcherController, AccordionController, StatCardInfoController, InfoController, AutoSubmitController, LineChartController }
