import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

//?                                              ayraç                              ,

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dinamik Liste ve BottomBar',
      //  theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

//?                                                 ayraç                           ,

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

//&                                                 ayraç                            .

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController myController = TextEditingController();
  final GlobalKey _bottomNavKey = GlobalKey();
  int listeUzunlugu = 2;
  double bottomNavBarHeight = kBottomNavigationBarHeight;
  late List<String> items;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    myController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    items = List.generate(listeUzunlugu, (i) => "Öğe ${i + 1}");
  }

  void updateListe(int yeniDeger) {
    setState(() {
      listeUzunlugu = yeniDeger;
      items = List.generate(listeUzunlugu, (i) => "Öğe ${i + 1}");
    });
  }

  //*  ............................................ayraç.................................

  void scrollToEnd() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 5000),
      curve: Curves.easeOut,
    );
  }

  //*  ...............................................ayraç............................

  void scrollToStart() {
    _scrollController.animateTo(
      _scrollController.position.minScrollExtent,
      duration: const Duration(milliseconds: 5000),
      curve: Curves.easeOut,
    );
  }

  //*  .................................................ayraç...........................

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 224, 255, 139),
        title: Text(
          "Bottom:${bottomNavBarHeight.toStringAsFixed(2)} , Status:${statusBarHeight.toStringAsFixed(2)}",
        ),
      ),
      bottomNavigationBar: myBottomBar(),
      backgroundColor: const Color.fromARGB(255, 255, 253, 116),
      body: myBuilder(screenHeight, statusBarHeight),
    );
  }

  //?                                                               ayraç                       ,

  Builder myBuilder(double screenHeight, double statusBarHeight) {
    return Builder(
      builder: (context) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final renderBox =
              _bottomNavKey.currentContext?.findRenderObject() as RenderBox?;
          if (renderBox != null) {
            final height = renderBox.size.height;
            if (height != bottomNavBarHeight) {
              setState(() {
                bottomNavBarHeight = height;
                print("BottomNavigationBar height: $bottomNavBarHeight");
              });
            }
          }
        });

        return Builder_Column(screenHeight, statusBarHeight);
      },
    );
  }

  //?                                          ayraç                                  ,

  BottomNavigationBar myBottomBar() {
    return BottomNavigationBar(
      key: _bottomNavKey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Sayfa'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Ayarlar"),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Ara'),
      ],
      currentIndex: 1,
      onTap: (index) {
        // Sayfa değişimi vs.
      },
    );
  }

  //&                                               ayraç                             .

  Column Builder_Column(double screenHeight, double statusBarHeight) {
    const sizedBoxHeight = 40.0;
    const myEdgePadding = 10.0;
    const containerHeight = 50.0;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(myEdgePadding),
          child: SizedBox(
            height: sizedBoxHeight,
            child: Center(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      child: TextField(
                        controller: myController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Bir sayı girin",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 21),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final yeniDeger = int.tryParse(myController.text) ?? 0;
                        updateListe(yeniDeger);
                        myController.text = "";
                      },

                      label: const Text(
                        "Send",
                        style: TextStyle(
                          fontSize: 17,
                          //fontWeight: FontWeight.bold,
                        ),
                      ),
                      icon: const Icon(Icons.add, size: 24),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          255,
                          227,
                          227,
                        ),
                        foregroundColor: const Color.fromARGB(255, 21, 41, 44),
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                          side: const BorderSide(
                            color: Color.fromARGB(255, 224, 224, 224),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Container(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 212, 212, 212),
          ),
          height:
              screenHeight -
              bottomNavBarHeight -
              kToolbarHeight -
              ((myEdgePadding * 2) +
                  sizedBoxHeight +
                  statusBarHeight +
                  containerHeight),
          child: liste1(items: items, scrollController: _scrollController),
        ),
        //&                                    başa git sona git                             .
        Container(
          height: containerHeight,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 193, 143),
            border: Border.symmetric(
              // horizontal: BorderSide(color: Color.fromARGB(255, 0, 0, 255)),
            ),
          ),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ElevatedButton(
                    onPressed: () {
                      scrollToStart();
                      // Butona tıklandığında yapılacak işlemler
                    },
                    child: Text('Başa git'),
                  ),
                ),
              ),
              //*................................................................................
              Expanded(
                child: Card(
                  margin: const EdgeInsets.all(3),
                  color: const Color.fromARGB(255, 106, 165, 255),
                  child: const Center(child: Text("data")),
                ),
              ),
              //*................................................................................
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ElevatedButton(
                    onPressed: () {
                      scrollToEnd(); // Butona tıklandığında yapılacak işlemler
                    },
                    child: Text('Sona git'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

//&                                                             liste1         .

class liste1 extends StatelessWidget {
  const liste1({
    super.key,
    required this.items,
    required this.scrollController,
  });

  final List<String> items;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias, // Köşe taşmalarını engeller
          child: ListTile(
            tileColor: const Color.fromARGB(255, 255, 255, 255),
            leading: const Icon(Icons.list),
            title: Text(items[index]),
            trailing: const Icon(Icons.arrow_forward_ios),
          ),
        );
      },
    );
  }
}


/*  */