
import 'package:flutter/material.dart';
import 'SummaryPage.dart';

class PackingPage extends StatefulWidget {
  @override
  State<PackingPage> createState() => _PackingPageState();
}

class _PackingPageState extends State<PackingPage> {

  List<String> items = [
    'Clothes',
    'Shoes',
    'Toothbrush',
    'Phone Charger',
    'Passport',
  ];

  List<bool> packed = [false, false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F5FF),

      appBar: AppBar(
        title: Text(
          'My Packing List',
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
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            SizedBox(height: 20),

            Text(
              'Get Ready for Your Trip!',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49365F),
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Check the items you have packed.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white,
                    elevation: 2,
                    margin: EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: CheckboxListTile(
                      title: Text(
                        items[index],
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF49365F),
                        ),
                      ),
                      activeColor: Color(0xFF8064A2),
                      value: packed[index],
                      onChanged: (value) {
                        setState(() {
                          packed[index] = value!;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 15),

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
                'View Summary',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SummaryPage(
                      packed: packed,
                      items: items,
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 10),

          ],
        ),
      ),
    );
  }
}
