import 'package:flutter/material.dart';

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    Key? key, 
    required this.onPressed, 
    required this.text, 
    this.backgroudColor = Colors.blueAccent,
    }) : super(key: key);

final VoidCallback onPressed;
final String text;
final Color backgroudColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
                    
                    onPressed: onPressed, 
                    
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(backgroudColor),
                      fixedSize: WidgetStateProperty.all<Size>(
                        Size(double.maxFinite, 40))
                    ),
                    child: Text(text));
  }

}