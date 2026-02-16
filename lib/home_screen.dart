import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Citas Médicas"),
      ),

      
      body: Column(
        children: [

        
          Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.centerLeft,
            child: const Text(
              "Bienvenido Emilio 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),


          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
        
              children: const [
                Icon(Icons.calendar_today, size: 40),
                SizedBox(width: 15),
                Expanded(
     
                  child: Text(
                    "Próxima cita:\nDr. López - 20 Feb, 10:00 AM",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ====== MENU OPCIONES ======
          // Expanded permite que el GridView ocupe el espacio restante
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

            
              children: [

                _menuCard(Icons.history, "Historial"),
                _menuCard(Icons.add_circle, "Nueva Cita"),

              
                Stack(
                  children: [
                    _menuCard(Icons.notifications, "Notificaciones"),

          
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          "3",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                  ],
                ),

                _menuCard(Icons.person, "Perfil"),
              ],
            ),
          ),
        ],
      ),
    );
  }

 
  Widget _menuCard(IconData icono, String texto) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {}, 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 40),
            const SizedBox(height: 10),
            Text(texto, style: const TextStyle(fontSize: 16))
          ],
        ),
      ),
    );
  }
}
