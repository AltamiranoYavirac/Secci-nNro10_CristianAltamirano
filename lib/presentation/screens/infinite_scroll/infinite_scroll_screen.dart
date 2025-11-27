import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InfiniteScrollScreen extends StatefulWidget {

  static const name = 'infinite_screen';

  const InfiniteScrollScreen({super.key});

  @override
  State<InfiniteScrollScreen> createState() => _InfiniteScrollScreenState();
}

class _InfiniteScrollScreenState extends State<InfiniteScrollScreen> {

  List<int> imagesIds = [1,2,3,4,5];
  final ScrollController scrollController = ScrollController();
  bool isLoading = false;
  bool isMounted = true;

  // Colores temáticos de Subnautica
  final List<List<Color>> subnauticaGradients = [
    [const Color.fromARGB(255, 90, 30, 230), const Color.fromARGB(255, 245, 124, 229)],
    [const Color.fromARGB(255, 90, 30, 230), const Color.fromARGB(255, 245, 124, 229)],
    [const Color.fromARGB(255, 90, 30, 230), const Color.fromARGB(255, 245, 124, 229)],
    [const Color.fromARGB(255, 90, 30, 230), const Color.fromARGB(255, 245, 124, 229)],
  ];

  final List<String> imageNames = ['patricio.jpg', 'Pro.jpg', 'Solitario.jpg', 'Planeta.jpg', 'Bisco.jpg'];

  final List<String> imageTitles = [
    'Vision',
    'Felicidad',
    'Soledad',
    'Espacio Personal',
    'Visión Primaria',
  ];

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
        if( (scrollController.position.pixels + 500) >= scrollController.position.maxScrollExtent ) {
          // Load next page
          loadNextPage();
        }
    });


  }

  @override
  void dispose() {
    scrollController.dispose();
    isMounted = false;
    super.dispose();
  }

  Future loadNextPage() async {

    if ( isLoading ) return;
    isLoading = true;
    setState(() {});

    await Future.delayed(const Duration(seconds: 2));

    addFiveImages();
    isLoading = false;

    if( !isMounted ) return;

    setState(() {});
    moveScrollToBottom();
  }

  Future<void> onRefresh() async {
    isLoading = true;
    setState(() {});

    await Future.delayed(const Duration(seconds: 3));
    if ( !isMounted ) return;

    isLoading = false;
    final lastId = imagesIds.last;
    imagesIds.clear();
    imagesIds.add(lastId + 1 );
    addFiveImages();

    setState(() {});
    

  }


  void moveScrollToBottom() {

    if( scrollController.position.pixels + 100 <= scrollController.position.maxScrollExtent ) return;

    scrollController.animateTo(
      scrollController.position.pixels + 120, 
      duration: const Duration(milliseconds: 300), 
      curve: Curves.fastOutSlowIn
    );

  }



  void addFiveImages() {
    final lastId = imagesIds.last;

    imagesIds.addAll(
      [1,2,3,4,5].map((e) => lastId + e)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Infinite Scroll'),
        backgroundColor: Colors.grey[900],
        elevation: 8,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: RefreshIndicator(
          onRefresh: onRefresh,
          edgeOffset: 10,
          strokeWidth: 2,
          color: Colors.cyan,
          backgroundColor: Colors.grey[900],
          child: ListView.builder(
            controller: scrollController,
            itemCount: imagesIds.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    color: Colors.grey[800],
                    height: 300,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          children: [
                            // Imagen de fondo con cache
                            Image.asset(
                              'images/${imageNames[index % imageNames.length]}',
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: 250,
                              cacheHeight: 300,
                              cacheWidth: 600,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: const Color(0xFF0a2e3a),
                                  height: 250,
                                );
                              },
                            ),
                            // Gradiente overlay temático
                            Container(
                              width: double.infinity,
                              height: 250,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    subnauticaGradients[index % subnauticaGradients.length][0].withOpacity(0.5),
                                    subnauticaGradients[index % subnauticaGradients.length][1].withOpacity(0.7),
                                  ],
                                ),
                              ),
                            ),
                            // Contenido superpuesto
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.water_drop,
                                  color: Colors.cyan,
                                  size: 80,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  imageTitles[index % imageTitles.length],
                                  style: const TextStyle(
                                    color: Colors.cyan,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 10,
                                        color: Colors.black,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'Subnautica Universe',
                                  style: TextStyle(
                                    color: Colors.cyan,
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 8,
                                        color: Colors.black,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            color: Colors.grey[900],
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Imagen ${imagesIds[index]}',
                                        style: const TextStyle(
                                          color: Colors.cyan,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const Text(
                                        'Subnautica Deep Sea',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 9,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('¡Le encanta esta imagen!'),
                                        duration: Duration(milliseconds: 800),
                                      ),
                                    );
                                  },
                                  child: const Icon(
                                    Icons.favorite_border,
                                    color: Colors.cyan,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/'),
        backgroundColor: Colors.cyan,
        child: isLoading
            ? SpinPerfect(
                infinite: true,
                child: const Icon(Icons.refresh_rounded, color: Colors.black),
              )
            : FadeIn(
                child: const Icon(Icons.arrow_back_ios_new_outlined, color: Colors.black),
              ),
      ),
    );
  }
}