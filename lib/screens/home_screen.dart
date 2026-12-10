import 'package:material_ui/material_ui.dart';
import "calendar_screen.dart";
import 'add_task_screen.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context){
    DateTime today=DateTime.now();
    List<String> months=["January","February","March","April",
                          "May","June","July","August","September",
                            "October","November","December"];
    String currentDate="${months[today.month-1]} ${today.day}, ${today.year}";
    return Scaffold(
      backgroundColor: const Color(0xFFFFE8DC),

      // Top bar
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFE8DC),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                color: Colors.brown,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Greeting
            const Text(
              "Hello! 👋",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              currentDate,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 20),

            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Find your task...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Categories heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View All"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Category cards
            SizedBox(
              height: 125,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [

                  categoryCard("College", "04 Tasks"),
                  categoryCard("Personal", "03 Tasks"),
                  categoryCard("Work", "02 Tasks"),
                  categoryCard("Other", "01 Task"),

                ],
              ),
            ),

            const SizedBox(height: 25),

            // My Tasks heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "My Tasks",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View All"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Task cards
            taskCard(
              "Complete Flutter Project",
              "College",
              "10:00 AM",
              "Pending",
            ),

            const SizedBox(height: 15),

            taskCard(
              "Practice Python DSA",
              "Personal",
              "04:00 PM",
              "Upcoming",
            ),

            const SizedBox(height: 15),

            taskCard(
              "Complete Assignment",
              "College",
              "06:00 PM",
              "Pending",
            ),

          ],
        ),
      ),

      // Bottom navigation bar
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 10),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.home_outlined),
            ),

            IconButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(
                      builder: (context) => const CalendarScreen(),
                    ),
                );
              },
              icon: const Icon(Icons.calendar_month_outlined),
            ),

            IconButton(
              onPressed: () {
                Navigator.push(
                  context, MaterialPageRoute(
                  builder: (context) => const AddTaskScreen(),
                ),
                );
              },
              icon: const Icon(Icons.add_circle),
              color: Colors.brown,
              iconSize: 35,
            ),

            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.list_alt),
            ),

            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.person_outline),
            ),

          ],
        ),
      ),
    );
  }
  Widget categoryCard(String title, String count) {
    return Container(
      width: 155,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFFF3C9B6),
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(count),

        ],
      ),
    );
  }

  // Task card
  Widget taskCard(
      String title,
      String category,
      String time,
      String status,
      ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            category,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 16,
                    color: Colors.brown,
                  ),

                  const SizedBox(width: 5),

                  Text(time),
                ],
              ),

              Text(
                status,
                style: const TextStyle(
                  color: Colors.brown,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),

        ],
      ),
    );

    }
}