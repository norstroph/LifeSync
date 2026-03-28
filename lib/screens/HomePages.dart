import 'package:flutter/material.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.white,
    
     appBar: AppBar(
      leading:  IconButton(
      icon: const Icon(Icons.notifications,size: 32,color: Color.fromARGB(255, 241, 239, 239),),
      onPressed: () {
        // Action quand on clique sur la cloche
      },
    ),

      backgroundColor: const Color.fromARGB(255, 230, 74, 2),
      centerTitle: true,
      elevation: 0,
     actions: [
        IconButton(
          icon: const Icon(Icons.account_circle,size: 32,),
          onPressed: () {
            // Action quand on clique sur l'icône de profil
          },
        ),
   
  ],
      title: const Text(
        "LifeStyle",
        style: TextStyle(
          color: Color.fromARGB(255, 255, 254, 254),
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    bottomNavigationBar: ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Recherche'),
          NavigationDestination(icon: Icon(Icons.add), label: 'Ajouter'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
        ],
        onDestinationSelected: (index) {
          // Gérer les clics
        },
      ),
    ),
    );
  }
}