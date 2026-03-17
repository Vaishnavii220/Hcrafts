import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'gallery.dart';
import 'previews/accordion_preview.dart';
import 'previews/button_preview.dart';
import 'previews/input_preview.dart';
import 'previews/badge_preview.dart';
import 'previews/calendar_preview.dart';
import 'previews/card_preview.dart';
import 'previews/alert_preview.dart';
import 'previews/avatar_preview.dart';
import 'previews/checkbox_preview.dart';
import 'previews/switch_preview.dart';
import 'previews/dropdown_preview.dart';
import 'previews/modal_preview.dart';
import 'previews/pagination_preview.dart';
import 'previews/toast_preview.dart';
import 'previews/progress_preview.dart';
import 'previews/tabs_preview.dart';
import 'previews/chip_preview.dart';
import 'previews/skeleton_preview.dart';
import 'previews/file_input_preview.dart';
import 'previews/header_preview.dart';
import 'previews/meetscribe_preview.dart';
import 'previews/sidebar_preview.dart';

void main() {
  runApp(const HCraftExampleApp());
}

class HCraftExampleApp extends StatelessWidget {
  const HCraftExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return HCraftToastOverlay(
      key: HCraftToast.overlayKey,
      child: HCraftTheme(
        child: WidgetsApp(
          title: 'HCraft Preview',
          color: const Color(0xFF2563EB),
          initialRoute: '/',
          pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
            return PageRouteBuilder<T>(
              settings: settings,
              pageBuilder: (context, animation, secondaryAnimation) =>
                  builder(context),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            );
          },
          routes: {
            '/': (_) => const GalleryPage(),
            '/accordion': (_) => const AccordionPreview(),
            '/button': (_) => const ButtonPreview(),
            '/input': (_) => const InputPreview(),
            '/badge': (_) => const BadgePreview(),
            '/calendar': (_) => const CalendarPreview(),
            '/card': (_) => const CardPreview(),
            '/alert': (_) => const AlertPreview(),
            '/avatar': (_) => const AvatarPreview(),
            '/checkbox': (_) => const CheckboxPreview(),
            '/switch': (_) => const SwitchPreview(),
            '/dropdown': (_) => const DropdownPreview(),
            '/modal': (_) => const ModalPreview(),
            '/pagination': (_) => const PaginationPreview(),
            '/toast': (_) => const ToastPreview(),
            '/progress': (_) => const ProgressPreview(),
            '/tabs': (_) => const TabsPreview(),
            '/chip': (_) => const ChipPreview(),
            '/skeleton': (_) => const SkeletonPreview(),
            '/file-input': (_) => const FileInputPreview(),
            '/header': (_) => const HeaderPreview(),
            '/meetscribe': (_) => const MeetscribePreview(),
            '/sidebar': (_) => const SidebarPreview(),
          },
        ),
      ),
    );
  }
}
