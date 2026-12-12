import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/main_screen_app_bar.dart';
import 'package:bloom/features/tools/learn/presentation/utils/learn_tool_registry.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:bloom/features/tools/presentation/widgets/tool_card.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_catalog.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_status_provider.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_status_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tools: one card per Bloom tool.
///
/// A card opens its screen through `learnToolRoutes`, the same registry the
/// Learn guides use, so a tool is registered once and opens from both places.
/// A tool with no registered screen yet shows "Coming soon" and says so when
/// tapped instead of opening nothing.
class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      // Back button only appears if there is somewhere to go back to, so this
      // works as a tab or as a pushed screen.
      appBar: MainScreenAppBar(
        title: 'Tools',
        subTitle: 'Everything Bloom can help you with, in one place.',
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

/// Watches only its own tool's status, so other cards don't rebuild.
class _ToolItem extends ConsumerWidget {
  const _ToolItem({required this.tool});

  final ToolEntry tool;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screen = learnToolRoutes[tool.id];
    final status = ref.watch(toolStatusProvider(tool.id));

    return ToolCard(
      tool: tool,
      statusText: status ?? (screen == null ? comingSoonStatus : 'Open tool'),
      onTap: () {
        if (screen == null) {
          showPhrSnack(context, '${tool.title} is coming soon.');
          return;
        }
        Navigator.of(context).push(MaterialPageRoute<void>(builder: screen));
      },
    );
  }
}
