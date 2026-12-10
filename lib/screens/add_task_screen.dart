import "package:material_ui/material_ui.dart";

class AddTaskScreen extends StatefulWidget{
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState(){
    return _AddTaskScreen();
  }
}
class _AddTaskScreen extends State<AddTaskScreen>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Task"),
        backgroundColor: Colors.orange.shade100,
        centerTitle: true,
      ),
      body: const Center(
        child: Text("Add your task here"),
      ),
    );
  }
}