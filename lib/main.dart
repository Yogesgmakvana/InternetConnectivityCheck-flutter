//This is a web page that show the Main Page of The System Design 
import 'package:darkmode_app/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoggedIn = false;
  bool  isDarkMode=false;//dark
  Future<void> getLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      isDarkMode=prefs.getBool('isDarkMode')?? false;
    });
  }

  @override
  void initState() {
    super.initState();
    getLoginStatus();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      color: isDarkMode?Colors.black87:Colors.white,
      home: HomePage(),
    );
  }
}

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//   // This is a web page
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController idController = TextEditingController();
//   final TextEditingController passController = TextEditingController();
//   bool isDarkMode=false;
//   Future<void> login() async {
//     if (idController.text == "admin" &&
//         passController.text == "1234") {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('isLoggedIn', true);    
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const HomeScreen()),
//       );
//     }
//   }

//   bool  isDarkMode1=false;//dark
//   Future<void> getLoginStatus() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       isDarkMode1=prefs.getBool('isDarkMode')?? false;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     getLoginStatus();
//   }



//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:isDarkMode1?Colors.black87:Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             TextField(
//               controller: idController,
//               decoration: const InputDecoration(labelText: "ID"),
//             ),
//             TextField(
//               controller: passController,
//               decoration: const InputDecoration(labelText: "Password"),
//               obscureText: true,
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: login,
//               child: const Text("Login"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
// class _HomeScreenState extends State<HomeScreen> {
//   Future<void> logout(BuildContext context) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isLoggedIn', false);
    
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//     );
//   }

//   bool isDark=false;

//   // Future<void>setData()async{
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
   
//   // }

//   Future<void>getDark()async{
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
      
//       isDark=prefs.getBool('isDarkMode')?? false;
//     });
    
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getDark();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: isDark?Colors.black54:Colors.white,
//       appBar: AppBar(
//         title: const Text("Home"),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () => logout(context),
//           )
//         ],
//       ),
//       drawer: Drawer(
//         child: Column(
//           children: [
//             UserAccountsDrawerHeader(accountName:Text("makvana yogesh"), accountEmail:Text("makwanay324@gmail.com")),
//             ListTile(
//               title:Switch(value:isDark,
//                onChanged:(value) {
//                  setState(() {
//                    isDark=value;
//                  });
//                  getDark();
//                },),
//             ),
//           ],
//         ),
//       ),
//       body: const Center(
//         child: Text(
//           "Welcome Home",
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   bool isDark = false;

//   @override
//   void initState() {
//     super.initState();
//     loadDarkMode();
//   }

//   // ✅ ONLY GET
//   Future<void> loadDarkMode() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       isDark = prefs.getBool('isDarkMode') ?? false;
//     });
//   }

//   // ✅ ONLY SET
//   Future<void> saveDarkMode(bool value) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isDarkMode', value);
//   }

//  Future<void> logout(BuildContext context) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isLoggedIn', false);

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: isDark ? Colors.black54 : Colors.white,
//       appBar: AppBar(
//         title: const Text("Home"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () => logout(context),
//           )
//         ],
//       ),
//       drawer: Drawer(
//         child: Column(
//           children: [
//             const UserAccountsDrawerHeader(
//               accountName: Text("Makwana Yogesh"),
//               accountEmail: Text("makwanay324@gmail.com"),
//             ),
//             SwitchListTile(
//               title: const Text("Dark Mode"),
//               value: isDark,
//               onChanged: (value) {
//                 setState(() {
//                   isDark = value;
//                 });
//                 saveDarkMode(value); // ✅ yahi correct
//               },
//             ),
//           ],
//         ),
//       ),
//       body: const Center(
//         child: Text(
//           "Welcome Home",
//           style: TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }

