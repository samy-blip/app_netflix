//PARA CRIAR UMA NOVA CLASSE
//USA O STL
//ANTES IMPORT
import 'package:flutter/material.dart';

class NetflixScreen extends StatelessWidget {
  const NetflixScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        title: Text(
          "NETFLIX",
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),

        actions: [
          Icon(
            Icons.search,
            color: const Color.fromARGB(255, 87, 46, 46),
          ),

          SizedBox(width: 15),

          IconButton(
            onPressed: () {
              print("Botao Pressionado");
            },

            icon: Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
          ),

          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // BANNER
            Stack(
              alignment: Alignment.bottomLeft,

              children: [
                Image.network(
                  "https://cdn.ome.lt/26zLLUG_7jUbUagC-jqNb0ZZtuM=/1200x630/smart/filters:format(webp)/extras/conteudos/BANNER_SITE_FILMES_2025_77LfRPS.png",
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),

                Container(
                  height: 220,

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,

                      colors: [
                        Colors.black,
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),

                  child: Text(
                    "Filme em Destaque",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 15),

            // FILMES
            Padding(
              padding: const EdgeInsets.only(left: 16),

              child: Text(
                "Séries",

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: [
                  // Série 1
                  Container(
                    margin: EdgeInsets.only(left: 16),
                    width: 120,
                    height: 180,

                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRauw60wcjwAmEMkBrjh0RIPtFxiQzp1xqdLA&s",
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Série 2
                  Container(
                    margin: EdgeInsets.only(left: 16),
                    width: 120,
                    height: 180,

                    child: Image.network(
                      "https://m.media-amazon.com/images/I/71LerBMyOLL._AC_UF1000,1000_QL80_.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Série 3
                  Container(
                    margin: EdgeInsets.only(left: 16),
                    width: 120,
                    height: 180,

                    child: Image.network(
                      "https://m.media-amazon.com/images/M/MV5BYTEzODM2NzYtMzU5NC00OWFlLWFkZTktNzEzODVjOTI3YWJkXkEyXkFqcGc@._V1_QL75_UY281_CR18,0,190,281_.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Filmes
            Padding(
              padding: const EdgeInsets.only(left: 16),

              child: Text(
                "Filmes",

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: [
                  // Filme 1
                  Container(
                    margin: EdgeInsets.only(left: 16),
                    width: 120,
                    height: 180,

                    child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/pt/thumb/1/1d/Harry_Potter_Pedra_Filosofal_2001.jpg/250px-Harry_Potter_Pedra_Filosofal_2001.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Filme 2
                  Container(
                    margin: EdgeInsets.only(left: 16),
                    width: 120,
                    height: 180,

                    child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/pt/thumb/c/c7/Maze_runner.jpg/250px-Maze_runner.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Filme 3
                  Container(
                    margin: EdgeInsets.only(left: 16),
                    width: 120,
                    height: 180,

                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5hVNh9Qh0663Ys3eQeIrZY_gltKM9xSvTxw&s",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}