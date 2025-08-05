import 'package:flutter/material.dart';
import 'package:myapp/summary_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController userCityController = TextEditingController();
  TextEditingController userAgeController = TextEditingController();
  TextEditingController userNationallityController = TextEditingController();

  List<String> hobbies = ["Reading", "Swimming", "Drawing", "Gaming"];
  String? selectedHobbies;

  // قائمة لتجميع الهوايات المختارة
  List<String> selectedHobbiesList = [];

  void addHobbies() {
    if (selectedHobbies != null &&
        !selectedHobbiesList.contains(selectedHobbies)) {
      setState(() {
        selectedHobbiesList.add(selectedHobbies!);
      });
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    userCityController.dispose();
    userAgeController.dispose();
    userNationallityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile Page')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'The user name'),
              controller: userNameController,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'The user city'),
              controller: userCityController,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'The user age'),
              controller: userAgeController,
              keyboardType: TextInputType.number,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'The user nationality'),
              controller: userNationallityController,
            ),

            SizedBox(height: 16),

            // Dropdown and Add Button
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedHobbies,
                    items: hobbies.map((hobby) {
                      return DropdownMenuItem<String>(
                        value: hobby,
                        child: Text(hobby),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedHobbies = value;
                      });
                      // addHobbies(); // أضف الهواية مباشرة بعد الاختيار
                    },
                    decoration: InputDecoration(labelText: "Select Hobby"),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: addHobbies, child: Text("Add")),
              ],
            ),

            SizedBox(height: 20),

            if (selectedHobbiesList.isNotEmpty)
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: selectedHobbiesList.length,
                  itemBuilder: (context, index) {
                    final hobby = selectedHobbiesList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Chip(label: Text(hobby)),
                    );
                  },
                ),
              ),
            SizedBox(height: 50),

            ElevatedButton(
              child: Text('Save'),
              onPressed: () {
                final userName = userNameController.text.trim();
                final userCity = userCityController.text.trim();
                final userAge = userAgeController.text.trim();
                final userNationallity = userNationallityController.text.trim();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SummaryPage(
                      name: userName,
                      city: userCity,
                      age: userAge,
                      nationallity: userNationallity,
                      hobbies: selectedHobbiesList,
                    ),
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
