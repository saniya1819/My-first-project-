import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("My Task Manager"),
        centerTitle: true,
        backgroundColor: Colors.pink.shade100
      )
      )
    }
}
