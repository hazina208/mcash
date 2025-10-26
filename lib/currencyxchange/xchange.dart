
import 'package:flutter/material.dart';
//import './global_keys.dart';
import 'package:mcash/currencyxchange/xchangecurrency.dart';


class XChangeDashboard extends StatefulWidget {
  const XChangeDashboard({super.key});
  @override
  XChangeDashboardState createState() => XChangeDashboardState();
}

class XChangeDashboardState extends State<XChangeDashboard> {
  final List<String> xchangeNames = [
    'XCHANGE',
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Row(
          children: [
            Text('EXCHANGE CURRENCY', style: TextStyle(color: Colors.white, fontSize: 14),),
           
          ],
        ),
      ),
      body: Container(
        color: Colors.grey.shade100, // ListView background color
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: xchangeNames.length,
            itemBuilder: (context, index) {
              Color buttonColor = xchangeNames[index] == 'XCHANGE'
                  ? Colors.blue.shade300
                  : Colors.teal.shade300;
                  
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (xchangeNames[index] == 'XCHANGE') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Fxchange(currency: 'XCHANGE'),
                        ),
                      );
                    }
                    
                    else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${xchangeNames[index]} pressed! Coming soon...')),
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
                  child: Text(xchangeNames[index]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
