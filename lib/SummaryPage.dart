
import 'package:flutter/material.dart';

class SummaryPage extends StatelessWidget {

  final List<String> items;
  final List<bool> packed;

  SummaryPage({
    required this.items,
    required this.packed,
  });

  @override
  Widget build(BuildContext context) {

    int packedCount = packed.where((item) => item).length;

    return Scaffold(
      backgroundColor: Color(0xFFF8F5FF),

      appBar: AppBar(
        title: Text(
          'Trip Summary',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF8064A2),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.luggage,
              size: 75,
              color: Color(0xFF8064A2),
            ),

            SizedBox(height: 20),

            Text(
              'Your Packing Summary',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49365F),
              ),
            ),

            SizedBox(height: 30),

            Card(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [

                    Text(
                      'Total Items: ${items.length}',
                      style: TextStyle(
                        fontSize: 19,
                        color: Color(0xFF49365F),
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Packed Items: $packedCount',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Remaining Items: ${items.length - packedCount}',
                      style: TextStyle(
                        fontSize: 19,
                        color: Colors.deepOrange,
                      ),
                    ),

                  ],
                ),
              ),
            ),

            SizedBox(height: 35),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF8064A2),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              child: Text(
                'Back to Packing List',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              onPressed: () {
                Navigator.pop(context);
              },
            ),

          ],
        ),
      ),
    );
  }
}
