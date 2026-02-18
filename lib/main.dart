import 'package:flutter/material.dart';

void main() {
  runApp(const BurgerKingApp());
}

class BurgerKingApp extends StatelessWidget {
  const BurgerKingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const BKLoadingScreen(),
    );
  }
}

// --- PANTALLA DE CARGA ---
class BKLoadingScreen extends StatefulWidget {
  const BKLoadingScreen({super.key});

  @override
  State<BKLoadingScreen> createState() => _BKLoadingScreenState();
}

class _BKLoadingScreenState extends State<BKLoadingScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainHomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0F0F0F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lunch_dining, size: 80, color: Color(0xFFFF8200)),
            SizedBox(height: 20),
            CircularProgressIndicator(color: Color(0xFFFF8200)),
          ],
        ),
      ),
    );
  }
}

// --- PANTALLA PRINCIPAL ---
class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color bkOrange = Color(0xFFFF8200);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.black, bkOrange, Colors.black]),
          ),
        ),
        title: const Text("BURGER KING", style: TextStyle(fontWeight: FontWeight.w900)),
        leading: const Icon(Icons.menu),
        actions: const [Icon(Icons.person_outline), SizedBox(width: 15)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Nuestro menú",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
          const SizedBox(height: 20),
          
          // CATEGORÍAS EN RECTÁNGULOS LARGOS
          _buildMenuRow("A LA PARRILLA", "https://images.unsplash.com/photo-1571091718767-18b5b1457add?q=80&w=300&h=150&fit=crop"),
          _buildMenuRow("POLLO", "https://images.unsplash.com/photo-1562967914-608f82629710?q=80&w=300&h=150&fit=crop"),
          _buildMenuRow("SNACKS", "https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?q=80&w=300&h=150&fit=crop"),
          _buildMenuRow("POSTRES", "https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=300&h=150&fit=crop"),
          _buildMenuRow("NIÑOS", "https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=300&h=150&fit=crop"),
          _buildMenuRow("DESAYUNOS", "https://images.unsplash.com/photo-1550507992-eb63ffee0847?q=80&w=300&h=150&fit=crop"),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: bkOrange,
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.local_drink), label: "Bebidas"),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: "Cupones"),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: "Lugar"),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "Más"),
        ],
      ),
    );
  }

  // WIDGET PARA LOS RECTÁNGULOS LARGOS CON IMAGEN
  Widget _buildMenuRow(String title, String imageUrl) {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Row(
          children: [
            // Imagen a la izquierda
            Image.network(
              imageUrl,
              width: 130,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 130,
                color: Colors.grey[900],
                child: const Icon(Icons.fastfood, color: Colors.white24),
              ),
            ),
            // Texto a la derecha
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFFFF8200)),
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