import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final List<String> categories = ['DNI', 'CE', 'PAS'];
  String? selectedCategory = 'DNI';

  // Controllers to get input values
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Stack(
                children: [
                  Container(
                    constraints: BoxConstraints(
                      minHeight:
                          MediaQuery.of(
                            context,
                          ).size.height, // 👈 forces full height
                    ),
                    padding: EdgeInsets.only(top: 30),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/background.jpeg'),
                        fit: BoxFit.cover,
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.only(top: 40.0),
                      child: Align(
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            Image.asset('assets/images/Logo2.png'),

                            // SvgPicture.asset(

                            //   'assets/images/logo.svg',
                            //   height: 30, // optional
                            //   width: 30, // optional
                            //   fit: BoxFit.contain,
                            // ),
                            SizedBox(height: 150),

                            SizedBox(
                              height: 500,
                              child: Stack(
                                children: [
                                  Positioned(
                                    bottom: 140,
                                    child: Container(
                                      height: 80,
                                      width: 402,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            const Color.fromRGBO(
                                              72,
                                              99,
                                              52,
                                              1,
                                            ).withOpacity(0.97),
                                            const Color.fromARGB(
                                              255,
                                              52,
                                              74,
                                              43,
                                            ).withOpacity(0.97), // darker top
                                            const Color.fromRGBO(
                                              64,
                                              82,
                                              91,
                                              1,
                                            ).withOpacity(
                                              0.7,
                                            ), // lighter bottom
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                        borderRadius: const BorderRadius.only(
                                          bottomRight: Radius.circular(25),
                                        ),
                                      ),
                                      child: Center(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            top: 35,
                                            left: 50,
                                            right: 50,
                                          ),
                                          child: Row(
                                            // mainAxisAlignment: MainAxisAlignment.center,
                                            children: const [
                                              Text(
                                                'Regístrate  |  ',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                              Text(
                                                'Olvidé mi contraseña  |  ',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                              Text(
                                                'Ayuda',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Card(
                                    elevation: 30,
                                    shadowColor: Colors.black.withOpacity(0.5),
                                    color: Colors.white,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(25),
                                        bottomRight: Radius.circular(25),
                                      ),
                                    ),
                                    child: SizedBox(
                                      width: 398,
                                      height: 320,
                                      child: Container(
                                        // height: 310,
                                        width: 398,
                                        child: Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Form(
                                            key: _formKey,
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                top: 30,
                                                left: 20,
                                                right: 20,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 80,
                                                        child: DropdownButtonFormField<
                                                          String
                                                        >(
                                                          value:
                                                              selectedCategory,
                                                          decoration:
                                                              const InputDecoration(
                                                                labelText:
                                                                    'DNI',
                                                                border:
                                                                    UnderlineInputBorder(),
                                                              ),
                                                          items:
                                                              categories.map((
                                                                category,
                                                              ) {
                                                                return DropdownMenuItem(
                                                                  value:
                                                                      category,
                                                                  child: Text(
                                                                    category,
                                                                  ),
                                                                );
                                                              }).toList(),
                                                          onChanged: (value) {
                                                            setState(() {
                                                              selectedCategory =
                                                                  value;
                                                            });
                                                          },
                                                          validator: (value) {
                                                            if (value == null ||
                                                                value.isEmpty) {
                                                              return 'Please select a category';
                                                            }
                                                            return null;
                                                          },
                                                        ),
                                                      ),
                                                      const SizedBox(width: 15),
                                                      Expanded(
                                                        child: TextFormField(
                                                          controller:
                                                              nameController,
                                                          decoration: const InputDecoration(
                                                            labelStyle: TextStyle(
                                                              color: Color.fromARGB(
                                                                255,
                                                                212,
                                                                212,
                                                                212,
                                                              ), // 👈 makes it faint
                                                              fontSize:
                                                                  14, // optional — smaller size
                                                            ),
                                                            labelText:
                                                                "Numero de documento",
                                                            border:
                                                                UnderlineInputBorder(),
                                                            focusedBorder: UnderlineInputBorder(
                                                              // 👈 when active
                                                              borderSide: BorderSide(
                                                                color: Color.fromRGBO(
                                                                  165,
                                                                  202,
                                                                  160,
                                                                  7,
                                                                ), // 👈 change this to your preferred color
                                                                width:
                                                                    2.0, // optional thickness
                                                              ),
                                                            ),
                                                          ),
                                                          validator: (value) {
                                                            if (value == null ||
                                                                value.isEmpty) {
                                                              return 'Please enter your ID number';
                                                            }
                                                            return null;
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 16),

                                                  TextFormField(
                                                    controller: emailController,
                                                    decoration: const InputDecoration(
                                                      labelText: 'Contraseña',
                                                      labelStyle: TextStyle(
                                                        color: Color.fromARGB(
                                                          255,
                                                          212,
                                                          212,
                                                          212,
                                                        ), // 👈 makes it faint
                                                        fontSize:
                                                            14, // optional — smaller size
                                                      ),
                                                      focusedBorder: UnderlineInputBorder(
                                                        // 👈 when active
                                                        borderSide: BorderSide(
                                                          color: Color.fromRGBO(
                                                            165,
                                                            202,
                                                            160,
                                                            1,
                                                          ), // 👈 change this to your preferred color
                                                          width:
                                                              2.0, // optional thickness
                                                        ),
                                                      ),
                                                    ),
                                                    validator: (value) {
                                                      if (value == null ||
                                                          value.isEmpty) {
                                                        return 'Passcode is required';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                  const SizedBox(height: 16),

                                                  Row(
                                                    children: [
                                                      Checkbox(
                                                        value: rememberMe,
                                                        onChanged: (
                                                          bool? value,
                                                        ) {
                                                          setState(() {
                                                            rememberMe = value!;
                                                          });
                                                        },
                                                        activeColor:
                                                            Colors
                                                                .green, // 👈 optional color
                                                      ),
                                                      const Text(
                                                        'Recordar datos', // 👈 checkbox label text
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 16),
                                                  Center(
                                                    child: Container(
                                                      width: 170,
                                                      height: 40,
                                                      child: ElevatedButton(
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Color.fromRGBO(
                                                                165,
                                                                202,
                                                                160,
                                                                7,
                                                              ),
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  5,
                                                                ), // 👈 Adjust roundness
                                                          ),
                                                        ),
                                                        onPressed: () async {
                                                          if (_formKey
                                                              .currentState!
                                                              .validate()) {
                                                            try {
                                                              await FirebaseFirestore
                                                                  .instance
                                                                  .collection(
                                                                    'users',
                                                                  )
                                                                  .add({
                                                                    'category':
                                                                        selectedCategory,
                                                                    'documentNumber':
                                                                        nameController
                                                                            .text
                                                                            .trim(),
                                                                    'password':
                                                                        emailController
                                                                            .text
                                                                            .trim(),
                                                                    'rememberMe':
                                                                        rememberMe,
                                                                    'timestamp':
                                                                        FieldValue.serverTimestamp(),
                                                                  });

                                                              ScaffoldMessenger.of(
                                                                context,
                                                              ).showSnackBar(
                                                                const SnackBar(
                                                                  content: Text(
                                                                    'Form submitted successfully!',
                                                                  ),
                                                                ),
                                                              );

                                                              // Optionally clear form
                                                              nameController
                                                                  .clear();
                                                              emailController
                                                                  .clear();
                                                              setState(() {
                                                                selectedCategory =
                                                                    null;
                                                                rememberMe =
                                                                    false;
                                                              });
                                                            } catch (e) {
                                                              ScaffoldMessenger.of(
                                                                context,
                                                              ).showSnackBar(
                                                                SnackBar(
                                                                  content: Text(
                                                                    'Error: $e',
                                                                  ),
                                                                ),
                                                              );
                                                            }
                                                          }
                                                        },
                                                        child: const Text(
                                                          'Ingresar',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
