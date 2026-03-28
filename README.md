# InternetConnectivityCheck-flutter


use package => internet_connection_checker_plus

//varible that store if interneet is connected true not connected false
bool hasInternet = true;


//refresh screen
  @override
  void initState() {
    super.initState();
    listenInternet();
  }


//check connected or not and print ms
  void listenInternet() {
    Connectivity().onConnectivityChanged.listen((event) async {

      bool result = await InternetConnection().hasInternetAccess;

      setState(() {
        hasInternet = result;
      });

    });
  }
