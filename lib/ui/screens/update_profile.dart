
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/data/models/user_model.dart';
import 'package:task_manager_with_provider/data/services/network_caller.dart';
import 'package:task_manager_with_provider/providers/update_profile_provider.dart';
import 'package:task_manager_with_provider/providers/user_provider.dart';

import '../widgets/appbar.dart';
import '../widgets/background.dart';
import '../widgets/circular_progress.dart';
import '../widgets/snackbar.dart';


class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  static String name = "update-profile-screen";

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreen();
}

class _UpdateProfileScreen extends State<UpdateProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  XFile? image;
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _firstNameTEController = TextEditingController();
  final TextEditingController _lastNameTEController = TextEditingController();
  final TextEditingController _mobileTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  bool isPasswordShow = true;

  @override
  void initState() {
    Future.microtask(() {
      if (mounted) {
        UserModel? userModel = context.read<UserProvider>().user;
        if (userModel != null) {
          _emailTEController.text = userModel.email;
          _firstNameTEController.text = userModel.firstName;
          _lastNameTEController.text = userModel.lastName;
          _mobileTEController.text = userModel.mobile;
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppbarWidget(),
      body: ScreenBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: SingleChildScrollView(
              child: Consumer<UserProvider>(
                builder: (context, UserProvider provider, child) {
                  return Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.grey,
                          backgroundImage:
                          (provider.user?.photo != null &&
                              provider.user!.photo!.isNotEmpty)
                              ? MemoryImage(base64Decode(provider.user!.photo!))
                              : null,
                          child:
                          (provider.user?.photo == null ||
                              provider.user!.photo!.isEmpty)
                              ? const Icon(Icons.person, size: 60)
                              : null,
                        ),
                        const SizedBox(height: 5),
                        InkWell(
                          onTap: _pickImage,
                          child: Container(
                            clipBehavior: Clip.hardEdge,
                            width: double.maxFinite,
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    color: Colors.black87,
                                    child: const Center(
                                      child: Text(
                                        "Photo",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    height: 45,
                                    color: Colors.white,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        style: const TextStyle(color: Colors.grey),
                                        image != null
                                            ? image!.name.length > 20
                                            ? "${image!.name.substring(0, 20)} .."
                                            : image!.name
                                            : "select image",
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        TextFormField(
                          enabled: false,
                          validator: (value) {
                            if (value!.trim().isEmpty) {
                              return "Enter Email";
                            }
                            if (!value.contains("@") ||
                                !value.contains(".com")) {
                              return "Enter valid Email";
                            }
                            return null;
                          },
                          controller: _emailTEController,
                          style: const TextStyle(fontSize: 14),
                          decoration: const InputDecoration(
                            hintText: "Email",
                            prefixIcon: Icon(Icons.mail_outline),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value!.trim().isEmpty) {
                              return "Enter First name";
                            }
                            return null;
                          },
                          controller: _firstNameTEController,
                          style: const TextStyle(fontSize: 14),
                          decoration: const InputDecoration(
                            hintText: "First name",
                            prefixIcon: Icon(Icons.person_outline),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value!.trim().isEmpty) {
                              return "Enter last name";
                            }
                            return null;
                          },
                          controller: _lastNameTEController,
                          style: const TextStyle(fontSize: 14),
                          decoration: const InputDecoration(
                            hintText: "Last name",
                            prefixIcon: Icon(Icons.person_outline),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value!.trim().isEmpty) {
                              return "Enter phone number";
                            }
                            if (value.length < 11) {
                              return "Phone number must be at least 11 character";
                            }
                            return null;
                          },
                          keyboardType: TextInputType.phone,
                          controller: _mobileTEController,
                          style: const TextStyle(fontSize: 14),
                          decoration: const InputDecoration(
                            hintText: "Mobile",
                            prefixIcon: Icon(Icons.phone_outlined),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value!.isNotEmpty && value.length < 6) {
                              return "Password must be at least 6 letters";
                            }
                            return null;
                          },
                          controller: _passwordTEController,
                          obscureText: isPasswordShow,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: "Password",
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isPasswordShow = !isPasswordShow;
                                });
                              },
                              icon: Icon(
                                isPasswordShow
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Consumer<UpdateProfileProvider>(
                          builder: (context, provider, child) {
                            return Visibility(
                              visible: provider.isUpdating == false,
                              replacement: const CenteredCircularProgress(),
                              child: FilledButton(
                                onPressed: _onTapSignUpButton,
                                child: const Icon(
                                  Icons.arrow_circle_right_outlined,
                                  size: 25,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTapSignUpButton() async {
    if (_formKey.currentState!.validate()) {
      Map<String, dynamic> requestBody = {
        "email": _emailTEController.text.trim(),
        "firstName": _firstNameTEController.text.trim(),
        "lastName": _lastNameTEController.text.trim(),
        "mobile": _mobileTEController.text.trim(),
      };

      if (_passwordTEController.text.isNotEmpty) {
        requestBody["password"] = _passwordTEController.text;
      }

      if (image != null) {
        Uint8List imageByte = await image!.readAsBytes();
        requestBody["photo"] = base64Encode(imageByte);
      }

      NetworkResponse response = await context
          .read<UpdateProfileProvider>()
          .updateProfile(requestBody: requestBody);

      if (response.isSuccess) {
        await context.read<UserProvider>().updateUserData(
          UserModel.fromJson(requestBody),
        );
        if (mounted) {
          snackbar(context, "User Profile updated");
        }
      } else {
        if (mounted) {
          snackbar(context, response.errorMessage.toString());
        }
      }
    }
  }

  Future<void> _pickImage() async {
    ImagePicker picker = ImagePicker();
    XFile? pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        image = pickedImage;
      });
    }
  }
}
