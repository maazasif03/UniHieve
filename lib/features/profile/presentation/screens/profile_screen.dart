import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/viewmodels/profile_viewmodel.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel()..loadProfile(),
      child: const _ProfileContent(),
    );
  }
}

class _ProfileContent extends StatefulWidget {
  const _ProfileContent();

  @override
  State<_ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<_ProfileContent> {
  // Design tokens
  static const Color _accent = Color(0xFF656AF3);
  static const Color _bgColor = Color(0xFFF8FAFC);
  static const Color _titleColor = Color(0xFF0F172A);
  static const Color _subtitleColor = Color(0xFF64748B);
  static const Color _cardColor = Colors.white;
  static const Color _logoutBg = Color(0xFFFFF1F1);
  static const Color _logoutRed = Color(0xFFEF4444);

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    final profile = vm.profile;

    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            // ── Success / Error banner ────────────────────────────
            if (vm.successMessage != null)
              _buildBanner(context, vm.successMessage!, isError: false),
            if (vm.hasError && vm.errorMessage != null)
              _buildBanner(context, vm.errorMessage!, isError: true),
            // ── Body ──────────────────────────────────────────────
            Expanded(
              child: vm.isBusy && profile == null
                  ? const Center(
                      child: CircularProgressIndicator(color: _accent))
                  : SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: context.w(24)),
                      child: Column(
                        children: [
                          SizedBox(height: context.h(32)),
                          _buildAvatar(context, vm),
                          SizedBox(height: context.h(16)),
                          _buildNameEmail(context, vm),
                          SizedBox(height: context.h(32)),
                          _buildInfoCard(context, vm),
                          SizedBox(height: context.h(12)),
                          _buildChangePasswordCard(context, vm),
                          SizedBox(height: context.h(12)),
                          _buildLogoutCard(context, vm),
                          SizedBox(height: context.h(40)),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ── App Bar ────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    return Container(
      color: _cardColor,
      padding: EdgeInsets.symmetric(
          horizontal: context.w(8), vertical: context.h(12)),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded,
                size: context.r(20), color: _titleColor),
            onPressed: () => Navigator.of(context).pop(),
          ),
          Text(
            'Profile Settings',
            style: TextStyle(
              color: _titleColor,
              fontSize: context.sp(18),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ── Banner (success / error) ───────────────────────────────────────────
  Widget _buildBanner(BuildContext context, String message,
      {required bool isError}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding:
          EdgeInsets.symmetric(horizontal: context.w(24), vertical: context.h(10)),
      color: isError
          ? _logoutRed.withOpacity(0.1)
          : const Color(0xFF10B981).withOpacity(0.1),
      child: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: isError ? _logoutRed : const Color(0xFF10B981),
            size: context.r(18),
          ),
          SizedBox(width: context.w(8)),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: isError ? _logoutRed : const Color(0xFF10B981),
                fontSize: context.sp(13),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Avatar ────────────────────────────────────────────────────────────
  Widget _buildAvatar(BuildContext context, ProfileViewModel vm) {
    final imageUrl = vm.profile?.profileImage;
    return GestureDetector(
      onTap: vm.isUploadingImage ? null : vm.pickAndUploadImage,
      child: Stack(
        children: [
          Container(
            width: context.r(96),
            height: context.r(96),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _accent,
              boxShadow: [
                BoxShadow(
                  color: _accent.withOpacity(0.35),
                  blurRadius: context.r(20),
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipOval(
              child: vm.isUploadingImage
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : imageUrl != null && imageUrl.isNotEmpty
                      ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _defaultAvatarIcon(context),
                        )
                      : _defaultAvatarIcon(context),
            ),
          ),
          // Camera badge
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: context.r(28),
              height: context.r(28),
              decoration: BoxDecoration(
                color: _accent,
                shape: BoxShape.circle,
                border: Border.all(color: _bgColor, width: context.r(2)),
              ),
              child: Icon(Icons.camera_alt_rounded,
                  color: Colors.white, size: context.r(14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _defaultAvatarIcon(BuildContext context) {
    return Icon(Icons.person_rounded, color: Colors.white, size: context.r(48));
  }

  // ── Name & Email header ───────────────────────────────────────────────
  Widget _buildNameEmail(BuildContext context, ProfileViewModel vm) {
    return Column(
      children: [
        Text(
          vm.profile?.name ?? '—',
          style: TextStyle(
            color: _titleColor,
            fontSize: context.sp(20),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: context.h(4)),
        Text(
          vm.profile?.email ?? '—',
          style: TextStyle(
            color: _accent,
            fontSize: context.sp(14),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ── Info Card (Full Name + University) ───────────────────────────────
  Widget _buildInfoCard(BuildContext context, ProfileViewModel vm) {
    return Container(
      width: double.infinity,
      decoration: _cardDecoration(context),
      child: Column(
        children: [
          // Full Name row — tappable to edit
          _buildInfoRow(
            context: context,
            icon: Icons.person_outline_rounded,
            iconColor: _accent,
            label: 'Full Name',
            value: vm.profile?.name ?? '—',
            onTap: () => _showEditNameDialog(context, vm),
          ),
          Divider(
              height: 1,
              indent: context.w(56),
              color: const Color(0xFFF1F5F9)),
          // University row — read-only
          _buildInfoRow(
            context: context,
            icon: Icons.school_outlined,
            iconColor: _accent,
            label: 'University',
            value: vm.profile?.universityName.isNotEmpty == true
                ? vm.profile!.universityName
                : '—',
            onTap: null,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.r(16)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: context.w(16), vertical: context.h(16)),
        child: Row(
          children: [
            Container(
              width: context.r(36),
              height: context.r(36),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: context.r(18)),
            ),
            SizedBox(width: context.w(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: _subtitleColor,
                      fontSize: context.sp(11),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: context.h(2)),
                  Text(
                    value,
                    style: TextStyle(
                      color: _titleColor,
                      fontSize: context.sp(15),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.edit_rounded,
                  color: _subtitleColor, size: context.r(16)),
          ],
        ),
      ),
    );
  }

  // ── Change Password Card ───────────────────────────────────────────────
  Widget _buildChangePasswordCard(BuildContext context, ProfileViewModel vm) {
    return InkWell(
      borderRadius: BorderRadius.circular(context.r(16)),
      onTap: () => _showChangePasswordDialog(context, vm),
      child: Container(
        decoration: _cardDecoration(context),
        padding: EdgeInsets.symmetric(
            horizontal: context.w(16), vertical: context.h(16)),
        child: Row(
          children: [
            Container(
              width: context.r(36),
              height: context.r(36),
              decoration: BoxDecoration(
                color: const Color(0xFFEA4C89).withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.lock_outline_rounded,
                  color: const Color(0xFFEA4C89), size: context.r(18)),
            ),
            SizedBox(width: context.w(12)),
            Expanded(
              child: Text(
                'Change Password',
                style: TextStyle(
                  color: _titleColor,
                  fontSize: context.sp(15),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: _subtitleColor, size: context.r(20)),
          ],
        ),
      ),
    );
  }

  // ── Logout Card ───────────────────────────────────────────────────────
  Widget _buildLogoutCard(BuildContext context, ProfileViewModel vm) {
    return InkWell(
      borderRadius: BorderRadius.circular(context.r(16)),
      onTap: () => _showLogoutDialog(context, vm),
      child: Container(
        decoration: BoxDecoration(
          color: _logoutBg,
          borderRadius: BorderRadius.circular(context.r(16)),
          border: Border.all(color: _logoutRed.withOpacity(0.2)),
        ),
        padding: EdgeInsets.symmetric(
            horizontal: context.w(16), vertical: context.h(16)),
        child: Row(
          children: [
            Container(
              width: context.r(36),
              height: context.r(36),
              decoration: BoxDecoration(
                color: _logoutRed.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.logout_rounded,
                  color: _logoutRed, size: context.r(18)),
            ),
            SizedBox(width: context.w(12)),
            Text(
              'Logout',
              style: TextStyle(
                color: _logoutRed,
                fontSize: context.sp(15),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Card Decoration ───────────────────────────────────────────────────
  BoxDecoration _cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: _cardColor,
      borderRadius: BorderRadius.circular(context.r(16)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: context.r(16),
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  // ── Dialogs ───────────────────────────────────────────────────────────

  void _showEditNameDialog(BuildContext context, ProfileViewModel vm) {
    final controller =
        TextEditingController(text: vm.profile?.name ?? '');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.r(20))),
        title: const Text('Edit Name',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: 'Your full name',
            prefixIcon:
                const Icon(Icons.person_outline_rounded, color: _accent),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.r(12)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.r(12)),
              borderSide: const BorderSide(color: _accent, width: 2),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: TextStyle(color: _subtitleColor, fontSize: context.sp(14))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.r(10))),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              vm.updateName(controller.text, context);
            },
            child: Text('Save',
                style: TextStyle(
                    color: Colors.white, fontSize: context.sp(14))),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context, ProfileViewModel vm) {
    final controller = TextEditingController();
    final confirmController = TextEditingController();
    bool obscure = true;
    bool obscureConfirm = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setStateDialog) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(context.r(20))),
          title: const Text('Change Password',
              style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                obscureText: obscure,
                decoration: InputDecoration(
                  hintText: 'New password',
                  prefixIcon:
                      const Icon(Icons.lock_outline_rounded, color: _accent),
                  suffixIcon: IconButton(
                    icon: Icon(obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined),
                    onPressed: () =>
                        setStateDialog(() => obscure = !obscure),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(context.r(12))),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(context.r(12)),
                    borderSide: const BorderSide(color: _accent, width: 2),
                  ),
                ),
              ),
              SizedBox(height: context.h(12)),
              TextField(
                controller: confirmController,
                obscureText: obscureConfirm,
                decoration: InputDecoration(
                  hintText: 'Confirm new password',
                  prefixIcon:
                      const Icon(Icons.lock_outline_rounded, color: _accent),
                  suffixIcon: IconButton(
                    icon: Icon(obscureConfirm
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined),
                    onPressed: () =>
                        setStateDialog(() => obscureConfirm = !obscureConfirm),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(context.r(12))),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(context.r(12)),
                    borderSide: const BorderSide(color: _accent, width: 2),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: TextStyle(
                      color: _subtitleColor, fontSize: context.sp(14))),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _accent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(context.r(10))),
              ),
              onPressed: () async {
                if (controller.text != confirmController.text) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Passwords do not match')),
                  );
                  return;
                }
                Navigator.pop(ctx);
                final success =
                    await vm.changePassword(controller.text);
                if (success && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Password changed successfully!')),
                  );
                }
              },
              child: Text('Update',
                  style: TextStyle(
                      color: Colors.white, fontSize: context.sp(14))),
            ),
          ],
        );
      }),
    );
  }

  void _showLogoutDialog(BuildContext context, ProfileViewModel vm) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.r(20))),
        title: const Text('Logout',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text(
            'Are you sure you want to logout from UniHive?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: TextStyle(
                    color: _subtitleColor, fontSize: context.sp(14))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _logoutRed,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.r(10))),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              vm.logout(context);
            },
            child: Text('Logout',
                style: TextStyle(
                    color: Colors.white, fontSize: context.sp(14))),
          ),
        ],
      ),
    );
  }
}
