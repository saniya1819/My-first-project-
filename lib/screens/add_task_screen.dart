import "package:material_ui/material_ui.dart";

class AddTaskScreen extends StatefulWidget{
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState(){
    return _AddTaskScreenState();
  }
}
class _AddTaskScreenState extends State<AddTaskScreen>{

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DateTime? selectedDate;

  String? selectedHour;
  String? selectedMinute;
  String? selectedPeriod;

  String? selectedCategory;
  Future<void> selectDate() async{
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if(pickedDate!=null){
      setState((){
        selectedDate = pickedDate;
      });
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Task"),
        backgroundColor: Colors.orange.shade100,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Task Title",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter task title",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Description",
              style: TextStyle(
                fontSize: 16,
              fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Enter task description",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Due Date",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: selectedDate==null? "Select Due Date"
                    :"${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                suffixIcon: const Icon(Icons.calendar_month),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onTap: selectDate,
            ),
            const SizedBox(height: 20),
            const Text(
              "Due Time",
              style: TextStyle(
                  fontSize: 16,
              fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: selectedHour,
                    decoration: InputDecoration(
                      hintText: "Hour",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                      items:List.generate(12, (index){
                        String hour = (index+1).toString().padLeft(2,"0");
                        return DropdownMenuItem(
                          value: hour,
                          child: Text(hour),
                        );
                      }),
                      onChanged: (value){
                        setState((){
                          selectedHour = value;
                      });
                    },
                    ),
                  ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: selectedMinute,
                    decoration: InputDecoration(
                      hintText: "minute",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items:List.generate(60, (index){
                      String minute = index.toString().padLeft(2,"0");
                      return DropdownMenuItem(
                        value: minute,
                        child: Text(minute),
                      );
                    }),
                    onChanged: (value){
                      setState((){
                        selectedMinute = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: selectedPeriod,
                    decoration: InputDecoration(
                      hintText: "AM/PM",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items:["AM","PM"].map((period){
                      return DropdownMenuItem(
                        value: period,
                        child: Text(period),
                      );
                    }).toList(),
                    onChanged: (value){
                      setState((){
                        selectedPeriod = value;
                      });
                    },
                  ),
                ),

              ]
            ),
            const SizedBox(height: 20),
            const Text(
              "Category",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              isExpanded: true,
              value: selectedPriority,
              hint: const Text("Select Category"),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.pink,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const[
                DropdownMenuItem(
                  value: "College",
                  child: Text("College"),
                ),
                DropdownMenuItem(
                  value: "Personal",
                  child: Text("Personal"),
                ),
                DropdownMenuItem(
                  value: "Work",
                  child: Text("Work"),
                ),
                DropdownMenuItem(
                    value: "Other",
                    child: Text("Other")
                )
              ],
                onChanged: (value){
                setState((){
                  selectedCategory = value;
                });
              }
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:(){
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Saved"),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade200,
                  foregroundColor: Colors.brown,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Save Task",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),


          ],

        ),
      ),
    );
  }
}