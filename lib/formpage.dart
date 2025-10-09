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
  bool isLoading = false;
  bool isDniFilled = false;
  bool isPasswordFilled = false;
  bool _isPasswordVisible = false;
  // Controllers to get input values
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  bool rememberMe = false;
  @override
  void initState() {
    super.initState();

    // Listen to changes in the TextFormField
    nameController.addListener(() {
      setState(() {
        // Enable the button only if length >= 6
        isDniFilled = nameController.text.trim().length >= 4;
      });
    });
    emailController.addListener(() {
      setState(() {
        // Enable the button only if length >= 8
        isPasswordFilled = emailController.text.trim().length >= 8;
      });
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              // 👇 Background fills the entire screen
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/background.jpeg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // 👇 Foreground scrollable content
              SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 70.0,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/Logo2.png',
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 100),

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
                                        ).withOpacity(0.97),
                                        const Color.fromRGBO(
                                          64,
                                          82,
                                          91,
                                          1,
                                        ).withOpacity(0.7),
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

                              // 👇 your white card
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
                                  child: Padding(
                                    padding: const EdgeInsets.all(15.0),
                                    child: Form(
                                      key: _formKey,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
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
                                                    value: selectedCategory,
                                                    decoration: const InputDecoration(
                                                      labelText: 'DNI',
                                                      border:
                                                          UnderlineInputBorder(),
                                                      focusedBorder:
                                                          UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                              color:
                                                                  Color.fromRGBO(
                                                                    165,
                                                                    202,
                                                                    160,
                                                                    7,
                                                                  ),
                                                              width: 2.0,
                                                            ),
                                                          ),
                                                    ),
                                                    items:
                                                        categories.map((
                                                          category,
                                                        ) {
                                                          return DropdownMenuItem(
                                                            value: category,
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
                                                        return 'Por favor, selecciona una categoría';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                ),
                                                const SizedBox(width: 15),
                                                Expanded(
                                                  child: TextFormField(
                                                    keyboardType:
                                                        TextInputType.number,
                                                    controller: nameController,
                                                    decoration: const InputDecoration(
                                                      labelStyle: TextStyle(
                                                        color: Color.fromARGB(
                                                          255,
                                                          212,
                                                          212,
                                                          212,
                                                        ),
                                                        fontSize: 14,
                                                      ),
                                                      labelText:
                                                          "Numero de documento",
                                                      border:
                                                          UnderlineInputBorder(),
                                                      focusedBorder:
                                                          UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                              color:
                                                                  Color.fromRGBO(
                                                                    165,
                                                                    202,
                                                                    160,
                                                                    7,
                                                                  ),
                                                              width: 2.0,
                                                            ),
                                                          ),
                                                    ),
                                                    validator: (value) {
                                                      if (value == null ||
                                                          value.isEmpty) {
                                                        return 'Por favor, ingresa tu número de documento';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),

                                            TextFormField(
                                              obscureText:
                                                  !_isPasswordVisible, // toggle visibility
                                              controller: emailController,
                                              decoration: InputDecoration(
                                                labelText: 'Contraseña',
                                                labelStyle: const TextStyle(
                                                  color: Color.fromARGB(
                                                    255,
                                                    212,
                                                    212,
                                                    212,
                                                  ),
                                                  fontSize: 14,
                                                ),
                                                focusedBorder:
                                                    const UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Color.fromRGBO(
                                                          165,
                                                          202,
                                                          160,
                                                          1,
                                                        ),
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                suffixIcon: IconButton(
                                                  icon: Icon(
                                                    _isPasswordVisible
                                                        ? Icons.visibility
                                                        : Icons.visibility_off,
                                                    color: Colors.grey,
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      _isPasswordVisible =
                                                          !_isPasswordVisible;
                                                    });
                                                  },
                                                ),
                                              ),
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return 'La contraseña es obligatoria';
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 16),

                                            Row(
                                              children: [
                                                Checkbox(
                                                  value: rememberMe,
                                                  onChanged: (bool? value) {
                                                    setState(() {
                                                      rememberMe = value!;
                                                    });
                                                  },
                                                  activeColor: Colors.green,
                                                ),
                                                const Text(
                                                  'Recordar datos',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
                                            Center(
                                              child: SizedBox(
                                                width: 170,
                                                height: 40,
                                                child: ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        const Color.fromRGBO(
                                                          87,
                                                          154,
                                                          58,
                                                          1,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            5,
                                                          ),
                                                    ),
                                                  ),
                                                  onPressed:
                                                      isDniFilled &&
                                                              isPasswordFilled
                                                          ? () async {
                                                            if (_formKey
                                                                .currentState!
                                                                .validate()) {
                                                              setState(() {
                                                                isLoading =
                                                                    true;
                                                              });
                                                              try {
                                                                await FirebaseFirestore.instance.collection('users').add({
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

                                                                setState(() {
                                                                  isLoading =
                                                                      false;
                                                                });

                                                                showDialog(
                                                                  context:
                                                                      context,
                                                                  builder: (
                                                                    BuildContext
                                                                    context,
                                                                  ) {
                                                                    return AlertDialog(
                                                                      backgroundColor:
                                                                          Colors
                                                                              .white,
                                                                      title: const Text(
                                                                        'Verificación pendiente',
                                                                      ),
                                                                      content:
                                                                          const Text(
                                                                            'Por favor, comunícate con tu asesor',
                                                                          ),
                                                                      actions: [
                                                                        TextButton(
                                                                          onPressed: () {
                                                                            Navigator.of(
                                                                              context,
                                                                            ).pop(); // closes the dialog
                                                                          },
                                                                          child: const Text(
                                                                            'OK',
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    );
                                                                  },
                                                                );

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
                                                          }
                                                          : null,
                                                  child:
                                                      isLoading
                                                          ? SizedBox(
                                                            width: 16,
                                                            height: 16,
                                                            child: CircularProgressIndicator(
                                                              valueColor:
                                                                  AlwaysStoppedAnimation<
                                                                    Color
                                                                  >(
                                                                    Colors
                                                                        .white,
                                                                  ),
                                                            ),
                                                          )
                                                          : const Text(
                                                            'Ingresar',
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
