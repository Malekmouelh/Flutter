import 'package:flutter/material.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late String _email;
  late String _password;
  late String _address;

  final GlobalKey<FormState> _formKey2 = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramétres du profil"),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formKey2,
        child: ListView(
          children: [
            Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Image.asset("assets/images/minecraft.jpg", width: 460, height: 215)),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: InputDecoration(border: OutlineInputBorder(), labelText: "Mot de passe actuel"),
                validator: (value) {
                  if(value!.isEmpty)
                    return "Le mot de passe ne doit pas etre vide.";
                  return null;
                },
                onSaved: (value) {
                  _password = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: InputDecoration(border: OutlineInputBorder(), labelText: "Nouveau mot de passe"),
                validator: (value) {
                  if(value!.isEmpty)
                    return "Le mot de passe ne doit pas etre vide.";
                  return null;
                },
                onSaved: (value) {
                  _password = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: TextFormField(
                maxLines: 4,
                decoration: InputDecoration(border: OutlineInputBorder(), labelText: "Adresse de facturation"),
                validator: (value) {
                  if(value!.isEmpty || value.length < 20)
                    return "Veuillez entrer une adresse de facturation.";
                  return null;
                },
                onSaved: (value) {
                  _address = value!;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,     // Couleur bouton
                    foregroundColor: Colors.white,    // Couleur du texte
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero, // <-- RECTANGULAIRE
                    ),
                  ),
                  child: const Text("Enregistrer"),
                  onPressed: () {
                    if(_formKey2.currentState!.validate()) {
                      _formKey2.currentState!.save();
                    }
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}