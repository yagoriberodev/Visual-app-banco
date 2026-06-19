import 'package:interfaceappbanco/screens/extrato_screen.dart';
import 'package:flutter/material.dart';
 
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  bool _saldoVisivel = true;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
 
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
 
              // ---- CABECALHO ----
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xFF1DB77D),
                      child: Text(
                        'Y',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 12),
                            Icon(Icons.search, color: Colors.grey, size: 18),
                            SizedBox(width: 6),
                            Text('Buscar', style: TextStyle(color: Colors.grey, fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.chat_bubble_outline, color: Colors.grey),
                    SizedBox(width: 12),
                    Stack(
                      children: [
                        Icon(Icons.notifications_none, color: Colors.grey),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
 
              // ---- CARD DE SALDO ----
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Color(0xFF1DB77D),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Conta', style: TextStyle(color: Colors.white70, fontSize: 13)),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => ExtratoScreen()),
                              );
                            },
                            child: Row(
                              children: [
                                Text(
                                  'Ver extrato',
                                  style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 12),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text('Saldo', style: TextStyle(color: Colors.white, fontSize: 14)),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _saldoVisivel ? 'R\$ 1.250,00' : 'R\$ ------',
                            style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _saldoVisivel = !_saldoVisivel;
                              });
                            },
                            child: Icon(
                              _saldoVisivel ? Icons.visibility : Icons.visibility_off,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Text('Limite especial: R\$ 500,00', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            'Guardar dinheiro',
                            style: TextStyle(color: Color(0xFF1DB77D), fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
 
              SizedBox(height: 24),
 
              // ---- PRO DIA A DIA ----
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Pro dia a dia',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              SizedBox(height: 14),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _itemAtalho('Pix'),
                    _itemAtalho('Pagar\nboleto'),
                    _itemAtalho('Recarga\nde celular'),
                    _itemAtalho('Cobrar\nalguem'),
                  ],
                ),
              ),
 
              SizedBox(height: 24),
 
              // ---- CARTAO ----
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Cartao',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Fatura atual', style: TextStyle(color: Colors.grey, fontSize: 13)),
                          SizedBox(height: 4),
                          Text('R\$ 320,00', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                      Text('Vence 10/07', style: TextStyle(color: Color(0xFF1DB77D), fontSize: 13)),
                    ],
                  ),
                ),
              ),
 
              SizedBox(height: 24),
 
              // ---- EMPRESTIMOS ----
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Emprestimos',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Voce tem uma oferta disponivel!',
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ),
              ),
 
              SizedBox(height: 80),
            ],
          ),
        ),
      ),
 
      // ---- BOTTOM NAV ----
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Color(0xFF1DB77D),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt_outlined), label: 'Camera'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Cartao'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Shop'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
 
  Widget _itemAtalho(String label) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              label.split('\n')[0],
              style: TextStyle(fontSize: 11, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11, color: Colors.black87),
        ),
      ],
    );
  }
}
 