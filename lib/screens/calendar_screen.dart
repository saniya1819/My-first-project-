import "package:material_ui/material_ui.dart";

class CalendarScreen extends StatelessWidget{
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: const Color(0xFFFFE8DC),
      appBar: AppBar(
        title: const Text("Calendar"),
        backgroundColor: const Color(0xFFFFE8DC),
        elevation: 0
      ),
      body: const Center(
        child: Text(
          "Your Calendar",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
