
import 'package:flutter/material.dart';
//import './global_keys.dart';
import 'package:mcash/balance/checkbal.dart';


class BalanceDashboard extends StatefulWidget {
  const BalanceDashboard({super.key});
  @override
  BalanceDashboardState createState() => BalanceDashboardState();
}

class BalanceDashboardState extends State<BalanceDashboard> {
  final List<String> balanceNames = [
    'BALANCE',
   
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Row(
          children: [
            Text('CHECK YOUR BALANCE', style: TextStyle(color: Colors.white, fontSize: 14),),
           
          ],
        ),
      ),
      body: Container(
        color: Colors.grey.shade100, // ListView background color
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: balanceNames.length,
            itemBuilder: (context, index) {
              Color buttonColor = balanceNames[index] == 'BALANCE'
                  ? Colors.blue.shade300
                  : Colors.teal.shade300;
                  
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (balanceNames[index] == 'MANATWA SACCO') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Balance(company: 'Balance'),
                        ),
                      );
                    }
                    
                    
                    else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${balanceNames[index]} pressed! Coming soon...')),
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
                  child: Text(balanceNames[index]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
