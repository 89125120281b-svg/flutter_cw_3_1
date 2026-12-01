import 'package:flutter/material.dart';

import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserProfile _user = UserProfile();

  bool _isEditing = false;

  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;

  static const _coral = Color(0xFFF97D5C);
  static const _darkGreen = Color(0xFF0F3B2E);

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(text: _user.username);
    _emailController = TextEditingController(text: _user.email);
    _phoneController = TextEditingController(text: _user.phone);
    _passwordController = TextEditingController(text: _user.password);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onUpdatePressed() {
    if (_isEditing) {
      setState(() {
        _user.username = _usernameController.text.trim();
        _user.email = _emailController.text.trim();
        _user.phone = _phoneController.text.trim();
        _user.password = _passwordController.text;
        _isEditing = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Профиль обновлён')));
    } else {
      setState(() => _isEditing = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: Center(
        child: Container(
          width: 360,
          margin: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 8),
                const Text(
                  'Change Picture',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 24),
                _buildFieldSection(
                  label: 'Username',
                  controller: _usernameController,
                  value: _user.username,
                ),
                _buildFieldSection(
                  label: "Email I'd",
                  controller: _emailController,
                  value: _user.email,
                ),
                _buildFieldSection(
                  label: 'Phone Number',
                  controller: _phoneController,
                  value: _user.phone,
                ),
                _buildFieldSection(
                  label: 'Password',
                  controller: _passwordController,
                  value: _user.password,
                  obscure: true,
                ),
                const SizedBox(height: 32),
                _buildUpdateButton(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: _coral,
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: const [
          Text(
            'Edit Profile',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 24),
          CircleAvatar(
            radius: 56,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 48, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldSection({
    required String label,
    required TextEditingController controller,
    required String value,
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          _isEditing
              ? TextField(
                  controller: controller,
                  obscureText: obscure,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: _coral),
                    ),
                  ),
                )
              : Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    obscure ? '••••••••' : value,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildUpdateButton() {
    return SizedBox(
      width: 220,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _darkGreen,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        onPressed: _onUpdatePressed,
        child: Text(
          _isEditing ? 'Save' : 'Update',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
