import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  final String _image;

  const Register(this._image ,{super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
        child: Column(
          children: [
            Image.asset(_image, width: 300, height: 190,),
            TextField(
              decoration: InputDecoration(
                labelText: 'Username',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: 'Email',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: 'Password',
              ),),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: 'Date of Birth',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: 'Adrress',
              ),
            ),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                  },
                  child: Text('Register'),
                ),
               // SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                  },
                  child: Text('Cancel'),
                ),
              ],
            )
          ],




        ),

      );

  }
}