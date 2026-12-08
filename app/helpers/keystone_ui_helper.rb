# frozen_string_literal: true

module KeystoneUiHelper
  def ui_accordion(**args)
    render Keystone::Ui::AccordionComponent.new(**args)
  end

  def ui_tab_switcher(**args, &block)
    render Keystone::Ui::TabSwitcherComponent.new(**args), &block
  end

  def ui_stat_card(**args)
    render Keystone::Ui::StatCardComponent.new(**args)
  end

  def ui_chart_card(**args, &block)
    render Keystone::Ui::ChartCardComponent.new(**args), &block
  end

  def ui_line_chart(**args)
    render Keystone::Ui::LineChartComponent.new(**args)
  end

  def ui_bar_chart(**args)
    render Keystone::Ui::BarChartComponent.new(**args)
  end

  def ui_stacked_bar(**args)
    render Keystone::Ui::StackedBarComponent.new(**args)
  end

  def ui_timeline(**args)
    render Keystone::Ui::TimelineComponent.new(**args)
  end

  def ui_step_flow(**args)
    render Keystone::Ui::StepFlowComponent.new(**args)
  end

  def ui_cta_banner(**args, &block)
    render Keystone::Ui::CtaBannerComponent.new(**args), &block
  end

  def ui_feature_grid(**args)
    render Keystone::Ui::FeatureGridComponent.new(**args)
  end

  def ui_hero(**args, &block)
    render Keystone::Ui::HeroComponent.new(**args), &block
  end

  def ui_modal(**args, &block)
    render Keystone::Ui::ModalComponent.new(**args), &block
  end

  def ui_badge(**args)
    render Keystone::Ui::BadgeComponent.new(**args)
  end

  def ui_theme_toggle
    render Keystone::Ui::ThemeToggleComponent.new
  end

  def keystone_theme_attributes
    keystone_theme_choice.html_attributes.merge(keystone_look_choice.html_attributes).map { |name, value| %(#{name}="#{value}") }.join(" ").html_safe
  end

  def ui_copy_button(**args)
    render Keystone::Ui::CopyButtonComponent.new(**args)
  end

  def ui_card(**args)
    render Keystone::Ui::CardComponent.new(**args)
  end

  def ui_review_card(**args)
    render Keystone::Ui::ReviewCardComponent.new(**args)
  end

  def ui_review_card_grid(&block)
    render Keystone::Ui::ReviewCardGridComponent.new, &block
  end

  def ui_button(**args)
    render Keystone::Ui::ButtonComponent.new(**args)
  end

  def ui_button_row(**args, &block)
    render Keystone::Ui::ButtonRowComponent.new(**args), &block
  end

  def ui_data_table(**args, &block)
    render Keystone::Ui::DataTableComponent.new(**args), &block
  end

  def ui_page(**args, &block)
    render Keystone::Ui::PageComponent.new(**args), &block
  end

  def ui_section(**args, &block)
    render Keystone::Ui::SectionComponent.new(**args), &block
  end

  def ui_grid(**args, &block)
    render Keystone::Ui::GridComponent.new(**args), &block
  end

  def ui_list_detail(**args, &block)
    render Keystone::Ui::ListDetailComponent.new(**args), &block
  end

  def ui_panel(**args, &block)
    render Keystone::Ui::PanelComponent.new(**args), &block
  end

  def ui_card_link(**args, &block)
    render Keystone::Ui::CardLinkComponent.new(**args), &block
  end

  def ui_input(**args)
    render Keystone::Ui::InputComponent.new(**args)
  end

  def ui_textarea(**args)
    render Keystone::Ui::TextareaComponent.new(**args)
  end

  def ui_select(**args)
    render Keystone::Ui::SelectComponent.new(**args)
  end

  def ui_form_field(**args)
    render Keystone::Ui::FormFieldComponent.new(**args)
  end

  def ui_page_header(**args, &block)
    render Keystone::Ui::PageHeaderComponent.new(**args), &block
  end

  def ui_alert(**args)
    render Keystone::Ui::AlertComponent.new(**args)
  end

  def ui_empty_state(**args)
    render Keystone::Ui::EmptyStateComponent.new(**args)
  end

  def ui_link_list(**args)
    render Keystone::Ui::LinkListComponent.new(**args)
  end

  def ui_action_list(**args)
    render Keystone::Ui::ActionListComponent.new(**args)
  end

  def ui_form_page(**args)
    render Keystone::Ui::FormPageComponent.new(**args)
  end

  def ui_show_page(**args)
    render Keystone::Ui::ShowPageComponent.new(**args)
  end

  def ui_breadcrumbs(**args)
    render Keystone::Ui::BreadcrumbsComponent.new(**args)
  end

  def ui_mobile_header(**args)
    render Keystone::Ui::MobileHeaderComponent.new(**args)
  end

  def ui_action_menu(**args, &block)
    render Keystone::Ui::ActionMenuComponent.new(**args), &block
  end

  def ui_action_menu_item(**args)
    render Keystone::Ui::ActionMenuItemComponent.new(**args)
  end

  def ui_mobile_actions(**args, &block)
    render Keystone::Ui::MobileActionsComponent.new(**args), &block
  end

  def ui_mobile_action
    render Keystone::Ui::MobileActionComponent.new
  end

  def ui_bottom_action(**args)
    render Keystone::Ui::BottomActionComponent.new(**args)
  end

  def ui_decision_bar(**args)
    render Keystone::Ui::DecisionBarComponent.new(**args)
  end

  def ui_navbar(**args, &block)
    render Keystone::Ui::NavbarComponent.new(**args), &block
  end

  def ui_navigation(&block)
    render Keystone::Ui::NavigationComponent.new, &block
  end

  def ui_nav_item(**args)
    render Keystone::Ui::NavItemComponent.new(**args)
  end

  def ui_nav_dropdown(**args, &block)
    render Keystone::Ui::NavDropdownComponent.new(**args), &block
  end

  def ui_bottom_nav(**args, &block)
    render Keystone::Ui::BottomNavComponent.new(**args), &block
  end

  def ui_bottom_nav_item(**args)
    render Keystone::Ui::BottomNavItemComponent.new(**args)
  end

  def ui_option_card(**args, &block)
    render Keystone::Ui::OptionCardComponent.new(**args), &block
  end

  def ui_radio_card(**args)
    render Keystone::Ui::RadioCardComponent.new(**args)
  end

  def ui_checkbox_row(**args)
    render Keystone::Ui::CheckboxRowComponent.new(**args)
  end

  def ui_progress(**args)
    render Keystone::Ui::ProgressComponent.new(**args)
  end

  def ui_status_dot(**args)
    render Keystone::Ui::StatusDotComponent.new(**args)
  end

  def ui_status_line(**args)
    render Keystone::Ui::StatusLineComponent.new(**args)
  end

  def ui_settings_link(**args)
    render Keystone::Ui::SettingsLinkComponent.new(**args)
  end

  def ui_color_picker(**args)
    render Keystone::Ui::ColorPickerComponent.new(**args)
  end

  def ui_multi_select(**args)
    render Keystone::Ui::MultiSelectComponent.new(**args)
  end

  def ui_search_select(**args, &block)
    render Keystone::Ui::SearchSelectComponent.new(**args), &block
  end

  def ui_swipe_deck(**args, &block)
    render Keystone::Ui::SwipeDeckComponent.new(**args), &block
  end

  def ui_sortable_list(**args)
    render Keystone::Ui::SortableListComponent.new(**args)
  end

  def ui_column_picker(**args)
    render Keystone::Ui::ColumnPickerComponent.new(**args)
  end

  def ui_form(**args, &block)
    render Keystone::Ui::FormComponent.new(**args), &block
  end

  def ui_file_upload(**args)
    render Keystone::Ui::FileUploadComponent.new(**args)
  end

  def ui_funnel(**args)
    render Keystone::Ui::FunnelComponent.new(**args)
  end

  def ui_bucket(**args)
    render Keystone::Ui::BucketComponent.new(**args)
  end

  def ui_bucket_series(**args)
    render Keystone::Ui::BucketSeriesComponent.new(**args)
  end

  def ui_pipeline(**args)
    render Keystone::Ui::PipelineComponent.new(**args)
  end

  def ui_code(**args, &block)
    render Keystone::Ui::CodeComponent.new(**args), &block
  end

  def ui_text_diff(**args)
    render Keystone::Ui::TextDiffComponent.new(**args)
  end

  def ui_disclosure(**args, &block)
    render Keystone::Ui::DisclosureComponent.new(**args), &block
  end

  def ui_reading_hold(**args, &block)
    render Keystone::Ui::ReadingHoldComponent.new(**args), &block
  end

  def ui_calculation(**args)
    render Keystone::Ui::CalculationComponent.new(**args)
  end

  def ui_figure(**args)
    render Keystone::Ui::FigureComponent.new(**args)
  end

  def ui_picture(**args)
    render Keystone::Ui::PictureComponent.new(**args)
  end

  def ui_chip_row(**args)
    render Keystone::Ui::ChipRowComponent.new(**args)
  end

  def ui_heading(**args)
    render Keystone::Ui::HeadingComponent.new(**args)
  end

  def ui_caption(**args, &block)
    render Keystone::Ui::CaptionComponent.new(**args), &block
  end

  def ui_link(**args)
    render Keystone::Ui::LinkComponent.new(**args)
  end

  def ui_facts(**args)
    render Keystone::Ui::FactsComponent.new(**args)
  end

  def ui_paragraph(**args)
    render Keystone::Ui::ParagraphComponent.new(**args)
  end

  def ui_value_list(**args)
    render Keystone::Ui::ValueListComponent.new(**args)
  end

  def ui_info(**args, &block)
    render(Keystone::Ui::InfoComponent.new(**args), &block)
  end

  def ui_breakdown(**args)
    render Keystone::Ui::BreakdownComponent.new(**args)
  end

  private

  def keystone_theme_choice
    KeystoneUi::ThemeChoice.new(cookies[KeystoneUi::ThemeChoice::COOKIE], supplied: KeystoneUi.configuration.supplied_theme_mode(self))
  end

  def keystone_look_choice
    config = KeystoneUi.configuration
    KeystoneUi::LookChoice.new(looks: config.looks.keys, default: config.default_look, supplied: config.supplied_look(self))
  end
end
