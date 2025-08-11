import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled22/model/user.dart';
import 'dart:convert';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isChecked = false;

  @override
  void initState() {
    viewCheckedState();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Visibility(
            visible: isChecked,
            maintainState: true,
            maintainSize: true,
            maintainAnimation: true,
            child: Image.network(
              'https://www.verdissimo.com/wp-content/uploads/2023/08/Verdissimo_flores_bonitas_CONT_02.jpg',
            ),
          ),
          CheckboxListTile(
            value: isChecked,
            onChanged: (value) {
              setState(() {
                isChecked = value ?? false;
              });
            },
            title: Text('show/hide image'),
            subtitle: Text('Check to show the image above'),
          ),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => _saveChanges(),
            child: Text('Save changes'),
          ),
          ElevatedButton(
            onPressed: () => _saveUserData(),
            child: Text('Save user data'),
          ),
          ElevatedButton(
            onPressed: () => _viewUserData(),
            child: Text('View saved user data'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveChanges() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    bool b = await sharedPreferences.setBool('isChecked', isChecked);
    if (b) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Changes saved successfully!')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to save changes!')));
    }
  }

  Future<void> viewCheckedState() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    bool b = sharedPreferences.getBool('isChecked') ?? false;
    setState(() {
      isChecked = b;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Data retrieved!')));
  }

  Future<void> _saveUserData() async {
    //user object
    User user = User(name: 'John Doe', email: 'john@gmail.com');

    //convert to json
    Map<String, dynamic> userJson = user.toJson();

    //encode to string
    String userString = json.encode(userJson);

    //save to shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var b = await sharedPreferences.setString('user', userString);
    if (b) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('User data saved successfully!')));
    }
  }

  Future<void> _viewUserData() async {
    //get from shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? userString = sharedPreferences.getString('user');
    if (userString != null) {
      //decode to json
      Map<String, dynamic> userJson = json.decode(userString);
      //convert to user object
      User user = User.fromJson(userJson);
      print(user);
    }
  }
}
