import 'package:flutter/material.dart';
import 'package:todo/yordamchi_dasturlar/dialog_buttons.dart';

class AlertDialogbox extends StatelessWidget {
  final TextEditingController controller; // dynamic o'rniga aniq tur
  final VoidCallback save;
  final VoidCallback cancel;

  const AlertDialogbox({
    super.key,
    required this.controller,
    required this.save,
    required this.cancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow[200], // Yumshoqroq rang
      content: SizedBox(
        height: 180, // Bo'shliqlarni hisobga olgan holda
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Matn kiritish maydoni
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Yangi vazifa qo'shing",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            // Tugmalar qatori
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Saqlash tugmasi
                DialogButtons(text: "Saqlash", onPressed: save),
                const SizedBox(width: 8),
                // Bekor qilish tugmasi
                DialogButtons(text: "Bekor qilish", onPressed: cancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
