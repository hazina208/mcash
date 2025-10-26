
import 'package:flutter/material.dart';
//import './global_keys.dart';
import 'package:mcash/withdraw/mpesa.dart';
import 'package:mcash/withdraw/airtel.dart';
import 'package:mcash/withdraw/credit_cards.dart';
import 'package:mcash/withdraw/mtn.dart';


class WithdrawDashboard extends StatefulWidget {
  const WithdrawDashboard({super.key});
  @override
  WithdrawDashboardState createState() => WithdrawDashboardState();
}

class WithdrawDashboardState extends State<WithdrawDashboard> {
  final List<String> stakeholderNames = [
    'MPESA',
    'AIRTEL MONEY',
    'MTN MOMO',
    'CREDIT CARD',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Row(
          children: [
            Text('WITHDRAW DASHBOARD', style: TextStyle(color: Colors.white, fontSize: 14),),
           
          ],
        ),
      ),
      body: Container(
        color: Colors.grey.shade100, // ListView background color
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: stakeholderNames.length,
            itemBuilder: (context, index) {
              Color buttonColor = stakeholderNames[index] == 'MPESA, STRIPE'
                  ? Colors.blue.shade300
                  : Colors.teal.shade300;
                  
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (stakeholderNames[index] == 'MPESA') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Mpesa(company: 'SAFARICOM'),
                        ),
                      );
                    }
                    else if (stakeholderNames[index] == 'AIRTEL MONEY') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Airtel(company: 'AIRTEL'),
                        ),
                      );
                    }
                    else if (stakeholderNames[index] == 'MTN MOMO') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Momo(company: 'MTN'),
                        ),
                      );
                    }
                    else if (stakeholderNames[index] == 'CREDIT CARD') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cards(company: 'CREDIT CARDS'),
                        ),
                      );
                    
                    }
                      
                    else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${stakeholderNames[index]} pressed! Coming soon...')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    textStyle: const TextStyle(fontSize: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: Text(stakeholderNames[index]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
