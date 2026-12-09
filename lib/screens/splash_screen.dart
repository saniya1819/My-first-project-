
import 'package:material_ui/material_ui.dart';
import "screens/home_screen.dart";
class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});
  @override
   State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if(!mounted) return;
      debugPrint("Opening Home Screen");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body:Center(
        child: Text("Task Manager",
                    style: TextStyle(
                    fontSize: 30,
                    color: Colors.pink,
                    fontWeight: FontWeight.bold,                      
                    )
                  )
      )
    );
  }
}
