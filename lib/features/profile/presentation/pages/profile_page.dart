import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/profile/data/models/update_profile_request.dart';
import 'package:ecommerce_user/core/services/user_role.dart';
import 'package:ecommerce_user/features/auth/domain/entities/user_entity.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_event.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const ProfileEvent.getProfile());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _populate(UserEntity user) {
    if (!_isEditing) {
      _nameController.text = user.name;
      _phoneController.text = user.phone;
      _addressController.text =
          user.address.isNotEmpty ? user.address.first : '';
    }
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      context.read<ProfileBloc>().add(
            ProfileEvent.updateProfile(
              request: UpdateProfileRequest(
                name: _nameController.text.trim().isEmpty
                    ? null
                    : _nameController.text.trim(),
                phone: _phoneController.text.trim().isEmpty
                    ? null
                    : _phoneController.text.trim(),
                address: _addressController.text.trim().isEmpty
                    ? null
                    : [_addressController.text.trim()],
              ),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          state.maybeWhen(
            updated: (_) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated')),
              );
              setState(() => _isEditing = false);
            },
            error: (message) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message))),
            orElse: () {},
          );
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) => state.maybeWhen(
            loading: () => const _LoadingState(),
            loaded: (user) {
              _populate(user);
              return _ProfileBody(
                user: user,
                isEditing: _isEditing,
                formKey: _formKey,
                nameController: _nameController,
                phoneController: _phoneController,
                addressController: _addressController,
                onEditToggle: () => setState(() => _isEditing = true),
                onCancel: () => setState(() {
                  _isEditing = false;
                  _populate(user);
                }),
                onSave: _handleSave,
              );
            },
            updated: (user) {
              _populate(user);
              return _ProfileBody(
                user: user,
                isEditing: _isEditing,
                formKey: _formKey,
                nameController: _nameController,
                phoneController: _phoneController,
                addressController: _addressController,
                onEditToggle: () => setState(() => _isEditing = true),
                onCancel: () => setState(() {
                  _isEditing = false;
                  _populate(user);
                }),
                onSave: _handleSave,
              );
            },
            error: (message) => _ErrorState(message: message),
            orElse: () => const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}

// ── Profile Body ──────────────────────────────────────────────────────────────

class _ProfileBody extends StatelessWidget {
  final UserEntity user;
  final bool isEditing;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;
  final VoidCallback onEditToggle;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  const _ProfileBody({
    required this.user,
    required this.isEditing,
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.addressController,
    required this.onEditToggle,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<ProfileBloc, bool>(
      (b) => b.state.maybeWhen(loading: () => true, orElse: () => false),
    );

    return Column(
      children: [
        Expanded(
          child: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Back button
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.linen,
                        padding: const EdgeInsets.all(8),
                        minimumSize: const Size(36, 36),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Avatar + name + role
                    _AvatarHeader(user: user),

                    const SizedBox(height: 32),

                    // ── Info / edit section ─────────────────────────────
                    if (!isEditing) ...[
                      _InfoCard(user: user),
                      const SizedBox(height: 24),
                      _EditButton(onTap: onEditToggle),
                    ] else ...[
                      _EditForm(
                        nameController: nameController,
                        phoneController: phoneController,
                        addressController: addressController,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),

        // Sticky action bar — only visible in edit mode
        if (isEditing)
          _EditActionBar(
            isLoading: isLoading,
            onCancel: onCancel,
            onSave: onSave,
          ),
      ],
    );
  }
}

// ── Avatar Header ─────────────────────────────────────────────────────────────

class _AvatarHeader extends StatelessWidget {
  final UserEntity user;
  const _AvatarHeader({required this.user});

  String get _initials {
    final parts = user.name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return user.name.isNotEmpty ? user.name[0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: const BoxDecoration(
            color: AppColors.bark,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              _initials,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: AppColors.parchment,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.name,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: AppColors.espresso,
                    ),
              ),
              const SizedBox(height: 6),
              _RoleBadge(role: user.role),
            ],
          ),
        ),
      ],
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final UserRole role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    final isProvider = role == UserRole.serviceProvider;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isProvider ? AppColors.warningBg : AppColors.linen,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isProvider ? 'Service provider' : 'Customer',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: isProvider ? AppColors.warningText : AppColors.muted,
        ),
      ),
    );
  }
}

// ── Info Card (view mode) ─────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final UserEntity user;
  const _InfoCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        children: [
          _InfoRow(label: 'Email', value: user.email),
          const _RowDivider(),
          _InfoRow(label: 'Name', value: user.name),
          const _RowDivider(),
          _InfoRow(
            label: 'Phone',
            value: user.phone.isEmpty ? '—' : user.phone,
          ),
          const _RowDivider(),
          _InfoRow(
            label: 'Address',
            value: user.address.isNotEmpty ? user.address.first : '—',
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.muted),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.espresso),
            ),
          ),
        ],
      ),
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 0.5,
      color: AppColors.sand,
      indent: 16,
      endIndent: 16,
    );
  }
}

// ── Edit Button ───────────────────────────────────────────────────────────────

class _EditButton extends StatelessWidget {
  final VoidCallback onTap;
  const _EditButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.linen,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Row(
          children: [
            const Icon(Icons.edit_outlined, size: 18, color: AppColors.bark),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Edit profile',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.espresso),
              ),
            ),
            const Icon(Icons.chevron_right, size: 18, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

// ── Edit Form (edit mode) ─────────────────────────────────────────────────────

class _EditForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;

  const _EditForm({
    required this.nameController,
    required this.phoneController,
    required this.addressController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionLabel('Full name'),
        const SizedBox(height: 10),
        TextFormField(
          controller: nameController,
          textInputAction: TextInputAction.next,
          style: const TextStyle(color: AppColors.espresso, fontSize: 15),
          decoration: const InputDecoration(hintText: 'Your name'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Name is required' : null,
        ),

        const SizedBox(height: 24),

        const _SectionLabel('Phone'),
        const SizedBox(height: 10),
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          style: const TextStyle(color: AppColors.espresso, fontSize: 15),
          decoration: const InputDecoration(hintText: '+1 234 567 890'),
        ),

        const SizedBox(height: 24),

        const _SectionLabel('Address'),
        const SizedBox(height: 10),
        TextFormField(
          controller: addressController,
          maxLines: 3,
          textInputAction: TextInputAction.done,
          style: const TextStyle(color: AppColors.espresso, fontSize: 15),
          decoration: const InputDecoration(
            hintText: '123 Main St, New York, NY 10001',
            alignLabelWithHint: true,
          ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.espresso,
            letterSpacing: 0.5,
          ),
    );
  }
}

// ── Edit Action Bar ───────────────────────────────────────────────────────────

class _EditActionBar extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  const _EditActionBar({
    required this.isLoading,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.sand, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: isLoading ? null : onCancel,
              child: const Text('Cancel'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: isLoading ? null : onSave,
              child: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.parchment,
                      ),
                    )
                  : const Text('Save changes'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── States ────────────────────────────────────────────────────────────────────

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: AppColors.amberClay,
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_outlined, size: 40, color: AppColors.sand),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => context
                  .read<ProfileBloc>()
                  .add(const ProfileEvent.getProfile()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
