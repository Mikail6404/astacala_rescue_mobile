// package:astacala_rescue_mobile/screens/account/edit_profile_screen.dart

import 'package:astacala_rescue_mobile/cubits/profile/profile_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/profile/profile_state.dart';
import 'package:astacala_rescue_mobile/models/user_profile_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..fetchUserProfile(),
      child: const EditProfileView(),
    );
  }
}

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Akun Profil'),
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profil berhasil diperbarui!'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is ProfileFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.error}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ProfileLoaded) {
            return _ProfileForm(userProfile: state.userProfile);
          }
          // Show a loading spinner while fetching initial profile data
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class _ProfileForm extends StatefulWidget {
  final UserProfileModel userProfile;

  const _ProfileForm({required this.userProfile});

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  late final TextEditingController _usernameController;
  late final TextEditingController _fullNameController;
  late final TextEditingController _birthDateController;
  late final TextEditingController _phoneController;
  late final TextEditingController _organizationController;

  @override
  void initState() {
    super.initState();
    // Initialize form fields with current user profile data
    _usernameController = TextEditingController(text: widget.userProfile.email);
    _fullNameController = TextEditingController(text: widget.userProfile.name);
    _birthDateController =
        TextEditingController(text: ''); // Not available in new model
    _phoneController =
        TextEditingController(text: widget.userProfile.phone ?? '');
    _organizationController =
        TextEditingController(text: widget.userProfile.organization ?? '');
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _fullNameController.dispose();
    _birthDateController.dispose();
    _phoneController.dispose();
    _organizationController.dispose();
    super.dispose();
  }

  void _onSave() {
    final updatedProfile = UserProfileModel(
      id: widget.userProfile.id,
      name: _fullNameController.text,
      email: widget.userProfile.email, // Keep original email
      phone: _phoneController.text.isNotEmpty ? _phoneController.text : null,
      address: widget.userProfile.address, // Keep original address
      profilePictureUrl: widget.userProfile.profilePictureUrl,
      role: widget.userProfile.role, // Keep original role
      organization: _organizationController.text.isNotEmpty
          ? _organizationController.text
          : null,
      emergencyContacts: widget.userProfile.emergencyContacts,
      joinedAt: widget.userProfile.joinedAt,
      isActive: widget.userProfile.isActive,
      lastLogin: widget.userProfile.lastLogin,
    );
    context.read<ProfileCubit>().updateUserProfile(updatedProfile);
  }

  Future<void> _selectBirthDate(BuildContext context) async {
    // Ensure we're using the current app's locale context
    final currentLocale = Localizations.localeOf(context);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _birthDateController.text.isNotEmpty
          ? DateTime.tryParse(_birthDateController.text) ??
              DateTime.now().subtract(const Duration(days: 365 * 20))
          : DateTime.now()
              .subtract(const Duration(days: 365 * 20)), // 20 years ago
      firstDate: DateTime.now()
          .subtract(const Duration(days: 365 * 100)), // 100 years ago
      lastDate: DateTime.now(),
      locale:
          currentLocale.languageCode == 'id' ? const Locale('id', 'ID') : null,
      helpText: 'Pilih Tanggal Lahir',
      cancelText: 'Batal',
      confirmText: 'Pilih',
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogTheme: DialogThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _birthDateController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // --- Profile Picture Section ---
          Stack(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: widget.userProfile.profilePictureUrl != null
                    ? NetworkImage(widget.userProfile.profilePictureUrl!)
                    : null,
                child: widget.userProfile.profilePictureUrl == null
                    ? const Icon(Icons.person, size: 60)
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: Theme.of(context).primaryColor,
                  child: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white, size: 20),
                    onPressed: () {
                      // Image picker for profile photo - uses ProfileCubit for upload
                      // The ProfileCubit handles the backend integration
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Profile photo feature available in next version'),
                          backgroundColor: Color(0xFF8B0000),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // --- Form Fields ---
          TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username')),
          const SizedBox(height: 16),
          TextFormField(
              controller: _fullNameController,
              decoration: const InputDecoration(labelText: 'Nama Lengkap')),
          const SizedBox(height: 16),
          TextFormField(
            controller: _birthDateController,
            decoration: const InputDecoration(
              labelText: 'Tanggal Lahir',
              suffixIcon: Icon(Icons.calendar_today),
            ),
            readOnly: true,
            onTap: () => _selectBirthDate(context),
          ),
          const SizedBox(height: 16),
          TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'No Telepon')),
          const SizedBox(height: 16),
          TextFormField(
              controller: _organizationController,
              decoration: const InputDecoration(
                  labelText: 'Nama Instansi / Organisasi')),
          const SizedBox(height: 32),

          // --- Save Button ---
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _onSave,
              child: const Text('Simpan'),
            ),
          )
        ],
      ),
    );
  }
}
