import 'package:flutter/material.dart';
 
class ExtratoScreen extends StatelessWidget {
  const ExtratoScreen({super.key});
 
  final List<Map<String, dynamic>> _transacoes = const [
    {
      'descricao': 'Pix recebido',
      'detalhe': 'De: Carlos Silva',
      'valor': '+ R\$ 200,00',
      'data': 'Hoje, 14:32',
      'entrada': true,
    },
    {
      'descricao': 'Pagamento de boleto',
      'detalhe': 'Conta de luz',
      'valor': '- R\$ 87,50',
      'data': 'Hoje, 10:15',
      'entrada': false,
    },
    {
      'descricao': 'Pix enviado',
      'detalhe': 'Para: Ana Lima',
      'valor': '- R\$ 50,00',
      'data': 'Ontem, 19:45',
      'entrada': false,
    },
    {
      'descricao': 'Recarga de celular',
      'detalhe': 'Tim - (11) 99999-0000',
      'valor': '- R\$ 30,00',
      'data': 'Ontem, 16:20',
      'entrada': false,
    },
    {
      'descricao': 'Pix recebido',
      'detalhe': 'De: Pedro Costa',
      'valor': '+ R\$ 150,00',
      'data': '08/06, 11:00',
      'entrada': true,
    },
    {
      'descricao': 'Compra no debito',
      'detalhe': 'Supermercado Extra',
      'valor': '- R\$ 213,40',
      'data': '07/06, 18:30',
      'entrada': false,
    },
    {
      'descricao': 'Pix recebido',
      'detalhe': 'De: Julia Mendes',
      'valor': '+ R\$ 75,00',
      'data': '06/06, 09:10',
      'entrada': true,
    },
    {
      'descricao': 'Pagamento de boleto',
      'detalhe': 'Internet Vivo',
      'valor': '- R\$ 99,90',
      'data': '05/06, 08:00',
      'entrada': false,
    },
  ];
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
 
      appBar: AppBar(
        backgroundColor: Color(0xFF1DB77D),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Extrato',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
 
      body: Column(
        children: [
 
          // RESUMO DO SALDO 
          Container(
            width: double.infinity,
            color: Color(0xFF1DB77D),
            padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Saldo disponivel', style: TextStyle(color: Colors.white70, fontSize: 13)),
                SizedBox(height: 4),
                Text(
                  'R\$ 1.250,00',
                  style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
 
          // LISTA DE TRANSACOES 
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: _transacoes.length,
              itemBuilder: (context, index) {
                final transacao = _transacoes[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  child: ListTile(
                    title: Text(
                      transacao['descricao'],
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Text(
                      '${transacao['detalhe']} - ${transacao['data']}',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    trailing: Text(
                      transacao['valor'],
                      style: TextStyle(
                        color: transacao['entrada'] ? Color(0xFF1DB77D) : const Color.fromARGB(255, 255, 17, 0),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}