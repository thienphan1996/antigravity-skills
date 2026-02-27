/// --- BEFORE (Generic Clean Code) ---
/// Problem: Hardcoded colors/strings, new Riverpod structure in a non-Riverpod project,
/// misses existing local components.

class GenericProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Column(
        children: [
          Text('John Doe', style: TextStyle(color: Colors.green)),
          ElevatedButton(onPressed: () {}, child: Text('Save')),
        ],
      ),
    );
  }
}

/// --- AFTER (Contextual Refactor Guard Applied) ---
/// Solution: Uses project-specific ColorRes, Strings, Dimens, and local package components.
/// Aligns with the project's existing state management style.

import 'package:ricecalculator_premium/res/colors.dart';
import 'package:ricecalculator_premium/res/strings.dart';
import 'package:ricecalculator_premium/res/dimens.dart';
import 'package:my_finance/widget/common_card.dart'; // Reused from local package

class ContextualProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CommonCard( // Uses existing internal package widget
      child: Padding(
        padding: const EdgeInsets.all(Dimens.space15), // Uses project Dimens
        child: Column(
          children: [
            Text(
              'John Doe', 
              style: TextStyle(color: ColorRes.primary), // Uses project ColorRes
            ),
            ElevatedButton(
              onPressed: () {}, 
              child: Text(Strings.SAVE), // Uses project Strings
            ),
          ],
        ),
      ),
    );
  }
}
