
import 'package:flutter/material.dart';
import 'PackingPage.dart';

class HomePage extends StatelessWidget {
  final nameController = TextEditingController();

  String tripType = 'Vacation';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F5FF),

      appBar: AppBar(
        title: Text(
          'PackWise',
          style: TextStyle(
            fontSize: 25,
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
              size: 80,
              color: Color(0xFF8064A2),
            ),

            SizedBox(height: 20),

            Text(
              'Welcome to PackWise!',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49365F),
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Get ready for your next adventure!',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 35),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'Enter your name',
                prefixIcon: Icon(Icons.person),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            SizedBox(height: 20),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: DropdownButton<String>(
                value: tripType,
                isExpanded: true,
                underline: SizedBox(),
                items: ['Vacation', 'Business', 'Adventure']
                    .map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {},
              ),
            ),

            SizedBox(height: 30),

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
                'Start Packing',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PackingPage(),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}
