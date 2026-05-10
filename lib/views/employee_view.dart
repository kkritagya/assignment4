import 'package:flutter/material.dart';

class EmployeeView extends StatefulWidget {
  const EmployeeView({super.key});

  @override
  State<EmployeeView> createState() => _EmployeeViewState();
}

class _EmployeeViewState extends State<EmployeeView> {

  final _formKey = GlobalKey<FormState>();

  final employeeIdController = TextEditingController();
  final fullNameController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  String gender = 'Male';

  String? department;

  List<Map<String, dynamic>> employees = [];

  final List<String> departments = [
    'BIM',
    'BBA',
    'BIT',
    'BBS',
  ];

  void addEmployee() {

    employees.add({
      'name': fullNameController.text,
      'username': usernameController.text,
      'gender': gender,
      'department': department,
    });

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.green,
        content: Text(
          'Submitted Successfully',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );

    employeeIdController.clear();
    fullNameController.clear();
    usernameController.clear();
    passwordController.clear();

    gender = 'Male';
    department = null;
  }

  void deleteEmployee(int index) {

    employees.removeAt(index);

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.red,
        content: Text(
          'Deleted Successfully',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),

        title: const Text(
          'Employee Screen',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Form(
            key: _formKey,

            child: Column(
              children: [

                TextFormField(
                  controller: employeeIdController,

                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.badge),

                    labelText: 'Employee ID',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return 'Enter employee ID';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: fullNameController,

                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person),

                    labelText: 'Full Name',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return 'Enter your full name';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Gender',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Row(
                  children: [

                    Expanded(
                      child: RadioListTile(
                        title: const Text('Male'),
                        value: 'Male',
                        groupValue: gender,

                        onChanged: (value) {

                          setState(() {
                            gender = value!;
                          });

                        },
                      ),
                    ),

                    Expanded(
                      child: RadioListTile(
                        title: const Text('Female'),
                        value: 'Female',
                        groupValue: gender,

                        onChanged: (value) {

                          setState(() {
                            gender = value!;
                          });

                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                DropdownButtonFormField(
                  value: department,

                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.business),

                    labelText: 'Department',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  items: departments.map((dept) {

                    return DropdownMenuItem(
                      value: dept,
                      child: Text(dept),
                    );

                  }).toList(),

                  onChanged: (value) {

                    setState(() {
                      department = value;
                    });

                  },

                  validator: (value) {

                    if (value == null) {
                      return 'Select department';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: usernameController,

                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.account_circle),

                    labelText: 'Username',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return 'Enter username';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: passwordController,
                  obscureText: true,

                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock),

                    labelText: 'Password',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return 'Enter password';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: 120,
                  height: 40,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),

                    onPressed: () {

                      if (_formKey.currentState!.validate()) {

                        addEmployee();

                      }

                    },

                    child: const Text(
                      'Submit',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                employees.isEmpty
                    ? const Text(
                  'No Employees Added',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                )

                    : ListView.builder(
                  shrinkWrap: true,
                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount: employees.length,

                  itemBuilder: (context, index) {

                    final employee = employees[index];

                    return Card(
                      elevation: 3,

                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(10),
                      ),

                      child: ListTile(

                        leading: const CircleAvatar(
                          backgroundColor: Colors.blue,
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          employee['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          'Username: ${employee['username']}\n'
                              'Department: ${employee['department']}\n'
                              'Gender: ${employee['gender']}',
                        ),

                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),

                          onPressed: () {

                            deleteEmployee(index);

                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}