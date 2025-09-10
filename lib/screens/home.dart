import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Postres Deliciosos'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Nuevos postres disponibles!')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Carrito de compras!')),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1565958011703-44f9829ba187',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Sara Tobar',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(color: Colors.black, blurRadius: 2)],
                    ),
                  ),
                  Text(
                    'sarat@gmail.com',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      shadows: [Shadow(color: Colors.black, blurRadius: 2)],
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.trending_up, color: Color(0xFFFFB6C1)),
              title: const Text('Tendencias'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mostrando tendencias...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt, color: Color(0xFFFFB6C1)),
              title: const Text('Recetas'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mostrando recetas...')),
                );
              },
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF8E1), Color(0xFFE1F5FE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200.0,
              floating: false,
              pinned: true,
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                title: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8), // Fondo semitransparente para el recuadro
                    border: Border.all(color: Colors.grey[300]!, width: 2), // Recuadro
                    borderRadius: BorderRadius.circular(10), // Bordes redondeados
                  ),
                  child: const Text(
                    'Postres del Día',
                    textAlign: TextAlign.center, // Centra el texto dentro del recuadro
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 218, 89, 80),
                    ),
                  ),
                ),
                background: Image.network(
                  'https://images.unsplash.com/photo-1583350229873-e06b12acdb9c?q=80&w=844&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  fit: BoxFit.cover,
                ),
                centerTitle: true,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(8.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: double.infinity,
                  mainAxisSpacing: 10.0,
                  crossAxisSpacing: 10.0,
                  childAspectRatio: 4.0,
                ),
                delegate: SliverChildListDelegate(
                  [
                    CustomCard(
                      title: 'Tarta de Fresa',
                      description: 'Deliciosa tarta con fresas frescas',
                      imageUrl: 'https://images.unsplash.com/photo-1565958011703-44f9829ba187',
                      cardColor: const Color(0xFFFFB6C1),
                    ),
                    CustomCard(
                      title: 'Helado de Vainilla',
                      description: 'Helado cremoso de vainilla',
                      imageUrl: 'https://images.unsplash.com/photo-1570197788417-0e82375c9371?q=80&w=408&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                      cardColor: const Color(0xFFFFF8E1),
                    ),
                    CustomCard(
                      title: 'Cupcake de Chocolate',
                      description: 'Cupcake con frosting de chocolate',
                      imageUrl: 'https://images.unsplash.com/photo-1640806353257-6c408529d822?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                      cardColor: const Color(0xFFD7CCC8),
                    ),
                    CustomCard(
                      title: 'Cheesecake',
                      description: 'Cheesecake clásico con base de galleta',
                      imageUrl: 'https://images.unsplash.com/photo-1708175313856-8573b2bf8a3a?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                      cardColor: const Color(0xFFE1F5FE),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}