import 'package:flutter/material.dart';
import 'package:ifcam/controllers/auth_controller.dart';
import 'package:get/get.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final controller = Get.find<AuthController>();

  late TextEditingController nameController;
  late TextEditingController nimController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    final user = controller.user.value;
    nameController = TextEditingController(text: user!.fullName);
    nimController = TextEditingController(text: user.nim);
    emailController = TextEditingController(text: user.email);
    phoneController = TextEditingController(text: user.phoneNum);
  }

  @override
  void dispose() {
    nameController.dispose();
    nimController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void saveProfile() {
    controller.updateUser(
      nameController.text,
      nimController.text,
      emailController.text,
      phoneController.text,
    );

    setState(() {
      isEditing = false;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profil berhasil disimpan')));
  }

  void cancelEdit() {
    setState(() {
      final user = controller.user.value;
      nameController.text = user!.fullName;
      nimController.text = user.nim;
      emailController.text = user.email;
      phoneController.text = user.phoneNum;
      isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(() {
        final user = controller.user.value;
        if (user == null) return SizedBox();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF1E40AF),
                backgroundImage: user.profilePicture == null
                    ? null
                    : AssetImage(user.profilePicture!),
              ),
              const SizedBox(height: 16),
              Text(
                user.fullName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${user.role} IFLAB',
                style: TextStyle(color: Colors.blueGrey),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: isEditing
                    ? Column(
                        children: [
                          buildField(
                            'Nama',
                            nameController,
                            Icons.person_outline,
                          ),
                          buildField(
                            'NIM',
                            nimController,
                            Icons.badge_outlined,
                          ),
                          buildField(
                            'Email',
                            emailController,
                            Icons.alternate_email_outlined,
                          ),
                          buildField(
                            'No. HP',
                            phoneController,
                            Icons.phone_outlined,
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          buildInfo(
                            'Nama',
                            user.fullName,
                            Icons.person_outline,
                          ),
                          buildInfo('NIM', user.nim, Icons.badge_outlined),
                          buildInfo(
                            'Email',
                            user.email,
                            Icons.alternate_email_outlined,
                          ),
                          buildInfo(
                            'No. HP',
                            user.phoneNum,
                            Icons.phone_outlined,
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 24),
              isEditing
                  ? Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cancelEdit,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.all(20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Batal'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: saveProfile,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1E40AF),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.all(20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Simpan'),
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            isEditing = true;
                          });
                        },
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Edit Profil'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E40AF),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        );
      }),
    );
  }

  Widget buildInfo(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueGrey),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: Colors.blueGrey),
              filled: true,
              fillColor: const Color(0xFFEFEFFF),
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
