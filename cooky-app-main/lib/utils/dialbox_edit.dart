/*
 * Author: Alban DAVID
 * Github : https://github.com/AlbanDAVID/cooky-app
 * This file is governed by the GNU General Public License, version 3.0.
 * A copy of the license is included in the LICENSE file at the root of this project.
 */

// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:material_ui/material_ui.dart';
import 'package:cooky/l10n/app_localizations.dart';

// dialog box for add steps (used in CreateSteps)
// ignore: must_be_immutable
class DialogEditRecipeField extends StatelessWidget {
  final TextEditingController controller;
  final bool isFromScrap;
  VoidCallback showSuggestion;

  DialogEditRecipeField({
    super.key,
    required this.controller,
    required this.isFromScrap, // not used yet, but can be useful
    required this.showSuggestion,
  });
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        content: SizedBox(
            height: 300,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // get user input
                  SizedBox(
                      height: 130,
                      width: 300,
                      child: TextField(
                        maxLines:
                            null, // for automatically increase the height of TextField
                        controller: controller,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      )),
                  Column(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          showSuggestion();
                        },
                        child: Text(
                            AppLocalizations.of(context)!.showSuggestion,
                            textAlign: TextAlign.center),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // save button
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(AppLocalizations.of(context)!.cancel),
                          ),

                          // cancel button
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(context, controller.text),
                            child: Text(AppLocalizations.of(context)!.add),
                          )
                        ],
                      ),
                    ],
                  ),
                ])));
  }
}
