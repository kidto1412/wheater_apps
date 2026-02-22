part of 'pages.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        return Future.error(
            'Location permissions are permanently denied, we cannot request permissions.');
      }

      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }
    await Geolocator.getCurrentPosition();
    // print(position);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          'Weather App',
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: primaryColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.all(10.0),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),
            child: Card(
              color: secondaryColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Today',
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          'Today',
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TemperatureText(temperature: 25, unit: 'C'),
                        Expanded(
                          child: Container(
                            child: Image.asset(
                              'assets/images/cloud.png',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 10.0, left: 10.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.map,
                          color: Colors.orange,
                        ),
                        Text(
                          'Jakarta,Indonesia',
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            child: DefaultTabController(
              length: 3,
              child: Scaffold(
                backgroundColor: primaryColor,
                appBar: AppBar(
                  backgroundColor: primaryColor,
                  bottom: const TabBar(
                    tabAlignment: TabAlignment.start,
                    isScrollable: true,
                    labelColor: Colors.orange,
                    dividerColor: Colors.white,
                    indicatorColor: Colors.orange,
                    unselectedLabelColor: Colors.white,
                    tabs: [
                      Tab(text: 'Today'),
                      Tab(text: 'Tomorrow'),
                      Tab(
                        text: 'Next 7 Day',
                      ),
                    ],
                  ),
                ),
                body: const TabBarView(
                  children: [
                    SingleChildScrollView(
                      padding: EdgeInsets.all(10.0),
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          WeatherCard(),
                          WeatherCard(),
                          WeatherCard(),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          WeatherCard(),
                          WeatherCard(),
                          WeatherCard(),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      padding: EdgeInsets.all(10.0),
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          WeatherCard(),
                          WeatherCard(),
                          WeatherCard(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TemperatureText extends StatelessWidget {
  final int temperature;
  final String unit;

  const TemperatureText({
    Key? key,
    required this.temperature,
    required this.unit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      '$temperature°$unit',
      style: const TextStyle(fontSize: 54, color: Colors.white),
    );
  }
}
