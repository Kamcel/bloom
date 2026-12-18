import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/main_screen_app_bar.dart';
import 'package:bloom/features/tools/learn/presentation/utils/learn_tool_registry.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_card.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_catalog.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_status_provider.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_status_text.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: MainScreenAppBar(
        title: l10n.toolsScreenTitle,
        subTitle: l10n.toolsScreenSubtitle,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.standard),
          child: ListView(
            padding:
                phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
            children: [
              for (final tool in toolCatalog) ...[
                _ToolItem(tool: tool),
                SizedBox(height: AppSpacing.tight),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolItem extends ConsumerWidget {
  const _ToolItem({required this.tool});

  final ToolEntry tool;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final screen = learnToolRoutes[tool.id];
    final status = ref.watch(toolStatusProvider(tool.id));

    final cardStatus =
        status ??
        (screen == null
            ? const ToolCardStatus.comingSoon()
            : const ToolCardStatus.open());

    return ToolCard(
      tool: tool,
      status: cardStatus,
      onTap: () {
        if (screen == null) {
          showPhrSnack(
            context,
            l10n.toolComingSoonMessage(tool.localizedTitle(l10n)),
          );
          return;
        }

        Navigator.of(context).push(MaterialPageRoute<void>(builder: screen));
      },
    );
  }
}
