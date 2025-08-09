import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  RegisterView({super.key});
  @override
  final c = Get.put(RegisterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Daftar Akun",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: c.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Buat Akun EParkir',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Parkir lebih praktis tanpa karcis. Daftar sekarang dan nikmati kemudahan digital parking.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              _buildInput(c.nameController, 'Nama Lengkap'),
              const SizedBox(height: 16),
              _buildInput(c.emailController, 'Email',
                  keyboardType: TextInputType.emailAddress, validator: (v) {
                if (v == null || v.isEmpty) return 'Email wajib diisi';
                if (!GetUtils.isEmail(v)) return 'Format email tidak valid';
                return null;
              }),
              const SizedBox(height: 16),
              _buildInput(c.vehicleNumberController, 'Nomor Kendaraan'),
              const SizedBox(height: 16),
              _buildInput(c.passwordController, 'Kata Sandi', isObscure: true),
              const SizedBox(height: 16),
              _buildInput(c.confirmPasswordController, 'Konfirmasi Kata Sandi',
                  isObscure: true, validator: (v) {
                if (v != c.passwordController.text)
                  return 'Kata sandi tidak cocok';
                return null;
              }),
              const SizedBox(height: 24),
              SizedBox(
                width: MediaQuery.sizeOf(context).width,
                child: ElevatedButton(
                  onPressed: c.submitRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Daftar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
    bool isObscure = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isObscure,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: validator ??
          (v) => v == null || v.isEmpty ? '$label wajib diisi' : null,
    );
  }
}
