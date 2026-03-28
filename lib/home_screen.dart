import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool hasInternet = true;

  @override
  void initState() {
    super.initState();
    listenInternet();
  }

  void listenInternet() {
    Connectivity().onConnectivityChanged.listen((event) async {

      bool result = await InternetConnection().hasInternetAccess;

      setState(() {
        hasInternet = result;
      });

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Internet Check")),
      body: Column(
        children: [

          if (!hasInternet)
            Container(
              width: double.infinity,
              color: Colors.red,
              padding: EdgeInsets.all(10),
              child: Text(
                "No Internet ❌",
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),

          Expanded(
            child: Center(
              child: Text(
                hasInternet ? "Connected ✅" : "Offline ❌",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}