// ─────────────────────────────────────────────────────────────────────────────
// copel_ds — Barrel file
// Único ponto de importação do Design System Copel.
// Uso: import 'package:copel_ds/copel_ds.dart';
// ─────────────────────────────────────────────────────────────────────────────

// 📦 Third-party re-exports
export 'package:skeletonizer/skeletonizer.dart';

export 'gen/assets.gen.dart';
// ⚛️  Atoms — Widgets indivisíveis
export 'src/components/atoms/divider/copel_divider.dart';
export 'src/components/atoms/illustration/copel_illustration.dart';
export 'src/components/atoms/progress_indicator/copel_animated_progress_indicator.dart';
export 'src/components/atoms/spinner/copel_spinner.dart';
export 'src/components/atoms/switch/copel_switch.dart';
export 'src/components/atoms/vector/copel_vector.dart';
// 🔗 Molecules — Composições simples
export 'src/components/molecules/accordion/copel_accordion.dart';
export 'src/components/molecules/accordion/copel_icon_accordion.dart';
export 'src/components/molecules/action_dock/single_action_dock.dart';
export 'src/components/molecules/appbar/copel_app_bar.dart';
export 'src/components/molecules/appbar/copel_appbar_ser.dart';
export 'src/components/molecules/appbar/copel_chat_assistance_app_bar.dart';
export 'src/components/molecules/appbar/copel_logo_app_bar.dart';
export 'src/components/molecules/badge/copel_badge.dart';
export 'src/components/molecules/banner/copel_banner.dart';
export 'src/components/molecules/banner/copel_system_banner.dart';
export 'src/components/molecules/button/copel_buttons.dart';
export 'src/components/molecules/dropdown/copel_dropdown.dart';
export 'src/components/molecules/progress_indicator/copel_linear_progress_indicator.dart';
export 'src/components/molecules/slider/copel_slider.dart';
export 'src/components/molecules/tab/copel_tabs.dart';
export 'src/components/molecules/tag/copel_tag.dart';
export 'src/components/molecules/textfield/copel_chat_assistance_text_field.dart';
export 'src/components/molecules/textfield/copel_otp_textfield.dart';
export 'src/components/molecules/textfield/copel_text_field.dart';
export 'src/components/molecules/toast/copel_toast.dart';
// 🦠 Organisms — Seções funcionais completas
export 'src/components/organisms/bottom_sheet/copel_bottom_sheet.dart';
export 'src/components/organisms/bottom_sheet/copel_modal_bottom_sheet.dart';
export 'src/components/organisms/card/copel_address_card.dart';
export 'src/components/organisms/card/copel_basic_card.dart';
export 'src/components/organisms/card/copel_data_card.dart';
export 'src/components/organisms/card/copel_feature_card.dart';
export 'src/components/organisms/card/copel_generic_info_text_card.dart';
export 'src/components/organisms/card/copel_icon_card.dart';
export 'src/components/organisms/card/copel_info_list_card.dart';
export 'src/components/organisms/card/copel_selected_card.dart';
export 'src/components/organisms/dialog/copel_dialog.dart';
export 'src/components/organisms/stepper/copel_stepper_horizontal.dart';
export 'src/components/organisms/stepper/copel_stepper_vertical.dart';
// 🔵 Tokens — Primitivos de design (não são widgets)
export 'src/dimensions/copel_border_radius.dart';
export 'src/dimensions/copel_dimens.dart';
export 'src/dimensions/copel_sizes.dart';
export 'src/dimensions/copel_spacings.dart';
export 'src/extensions/build_context_x.dart';
export 'src/icongraph/copel_icons.dart';
export 'src/icongraph/copel_images.dart';
// 🏛️  Foundations — Tema e extensões de contexto
export 'src/theme/copel_colors.dart';
export 'src/theme/copel_theme.dart';
export 'src/typograph/copel_font_size.dart';
export 'src/typograph/copel_text.dart';
