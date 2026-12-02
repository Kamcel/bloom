import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/horizontal_step_selector.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_card.dart';
import 'package:flutter/material.dart';

class MyPregnancyScreen extends StatefulWidget {
  const MyPregnancyScreen({super.key});

  @override
  State<MyPregnancyScreen> createState() => _MyPregnancyScreenState();
}

List<int> weeks = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 20, 40];
int selectedWeek = 4;
void onChanged(int week) {}

class _MyPregnancyScreenState extends State<MyPregnancyScreen> {
  PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('My Pregnancy', style: textTheme.headlineLarge),
            SizedBox(height: AppSpacing.tight),
            Text('Your journey, week by week', style: textTheme.bodySmall),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HorizontalStepSelector(
              title: 'title',
              weeks: weeks,
              selectedWeek: selectedWeek,
              onChanged: onChanged,
            ),
            PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, int) {},
            ),
            Wrap(
              spacing: AppSpacing.standard,
              runSpacing: AppSpacing.standard,
              children: [
                StatCard(statIcon: statIcon, title: title, stat: stat),
                StatCard(statIcon: statIcon, title: title, stat: stat),
                StatCard(statIcon: statIcon, title: title, stat: stat),
                StatCard(statIcon: statIcon, title: title, stat: stat),
              ],
            ),
            ExpansionPanelList(
              children: [
                ExpansionPanel(
                  headerBuilder: ((context, isExpanded) {
                    return Text('Suggested pregnancy exercise');
                  }),
                  body: Text('pregnancy exercise'),
                ),
                ExpansionPanel(
                  headerBuilder: ((context, isExpanded) {
                    return Text('Understanding Pregnancy Hormones');
                  }),
                  body: Text('pregnancy exercise'),
                ),
                ExpansionPanel(
                  headerBuilder: ((context, isExpanded) {
                    return Text('Understanding Contraction');
                  }),
                  body: Text('pregnancy exercise'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
