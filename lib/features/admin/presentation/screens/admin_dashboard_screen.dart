import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/viewmodels/admin_dashboard_viewmodel.dart';
import '../../../university/models/university_model.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AdminDashboardViewModel(),
      child: const _AdminDashboardContent(),
    );
  }
}

class _AdminDashboardContent extends StatelessWidget {
  const _AdminDashboardContent();

  final Color _bgColor = const Color(0xFF212836);
  final Color _cardColor = const Color(0xFF2D3748);
  final Color _textColor = Colors.white;
  final Color _subtextColor = const Color(0xFFA0AEC0);
  final Color _accentColor = const Color(0xFF656AF3);

  void _showAddUniversityModal(BuildContext context) {
    final viewModel = context.read<AdminDashboardViewModel>();
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardColor,
        title: Text(
          'Add New University',
          style: TextStyle(color: _textColor, fontSize: context.sp(18), fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: controller,
          style: TextStyle(color: _textColor),
          decoration: InputDecoration(
            hintText: 'University Name',
            hintStyle: TextStyle(color: _subtextColor),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: _subtextColor)),
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: _accentColor)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: _subtextColor)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _accentColor),
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                viewModel.addUniversity(controller.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, UniversityModel uni) {
    final viewModel = context.read<AdminDashboardViewModel>();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardColor,
        title: Text(
          'Delete ${uni.name}?',
          style: TextStyle(color: _textColor, fontSize: context.sp(18), fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to delete this university? This action cannot be undone.',
          style: TextStyle(color: _subtextColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: _subtextColor)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              viewModel.deleteUniversity(uni.id);
              Navigator.pop(ctx);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AdminDashboardViewModel>();

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Admin Dashboard',
          style: TextStyle(color: _textColor, fontSize: context.sp(20), fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(context.w(16)),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stats Grid
                    Row(
                      children: [
                        Expanded(child: _buildStatCard(context, 'Total Communities', '24', '+3', const Color(0xFF656AF3), Icons.school_outlined)),
                        SizedBox(width: context.w(16)),
                        Expanded(child: _buildStatCard(context, 'Active Users', '12.5K', '+24%', const Color(0xFFEA4C89), Icons.people_outline)),
                      ],
                    ),
                    SizedBox(height: context.h(16)),
                    Row(
                      children: [
                        Expanded(child: _buildStatCard(context, 'Messages Today', '45.2K', '+18%', const Color(0xFF3880F5), Icons.chat_bubble_outline)),
                        SizedBox(width: context.w(16)),
                        Expanded(child: _buildStatCard(context, 'Flagged Content', '23', '-12%', const Color(0xFFF59E0B), Icons.error_outline)),
                      ],
                    ),
                    SizedBox(height: context.h(32)),
                    // Communities Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Communities',
                          style: TextStyle(color: _textColor, fontSize: context.sp(20), fontWeight: FontWeight.bold),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => _showAddUniversityModal(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _accentColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.r(12))),
                            padding: EdgeInsets.symmetric(horizontal: context.w(16), vertical: context.h(12)),
                          ),
                          icon: const Icon(Icons.add, color: Colors.white, size: 18),
                          label: Text('Add New', style: TextStyle(color: Colors.white, fontSize: context.sp(14), fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    SizedBox(height: context.h(16)),
                  ],
                ),
              ),
            ),
            // Communities List
            StreamBuilder<List<UniversityModel>>(
              stream: viewModel.universitiesStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator(color: Color(0xFF656AF3))));
                }
                if (snapshot.hasError) {
                  return SliverToBoxAdapter(child: Center(child: Text('Error loading universities', style: TextStyle(color: Colors.redAccent))));
                }
                final universities = snapshot.data ?? [];
                if (universities.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(context.r(32)),
                        child: Text('No universities added yet.', style: TextStyle(color: _subtextColor)),
                      ),
                    ),
                  );
                }

                return SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: context.w(16)),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final uni = universities[index];
                        return _buildCommunityCard(context, uni);
                      },
                      childCount: universities.length,
                    ),
                  ),
                );
              },
            ),
            SliverPadding(padding: EdgeInsets.only(bottom: context.h(32))),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, String change, Color iconColor, IconData icon) {
    final isNegative = change.startsWith('-');
    final changeColor = isNegative ? const Color(0xFF10B981) : const Color(0xFF10B981); // Based on design, all green mostly, or red if negative? Design shows -12% in green.

    return Container(
      padding: EdgeInsets.all(context.w(16)),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(context.r(16)),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: context.r(40),
            height: context.r(40),
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(context.r(12)),
            ),
            child: Icon(icon, color: Colors.white, size: context.r(20)),
          ),
          SizedBox(height: context.h(16)),
          Text(title, style: TextStyle(color: _subtextColor, fontSize: context.sp(12), fontWeight: FontWeight.w500)),
          SizedBox(height: context.h(4)),
          Row(
            children: [
              Text(value, style: TextStyle(color: _textColor, fontSize: context.sp(20), fontWeight: FontWeight.bold)),
              SizedBox(width: context.w(8)),
              Text(change, style: TextStyle(color: changeColor, fontSize: context.sp(12), fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommunityCard(BuildContext context, UniversityModel uni) {
    return Container(
      margin: EdgeInsets.only(bottom: context.h(16)),
      padding: EdgeInsets.all(context.w(16)),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(context.r(16)),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Icon
              Container(
                width: context.r(48),
                height: context.r(48),
                decoration: BoxDecoration(
                  color: const Color(0xFF656AF3),
                  borderRadius: BorderRadius.circular(context.r(14)),
                ),
                child: Icon(Icons.school_outlined, color: Colors.white, size: context.r(24)),
              ),
              SizedBox(width: context.w(16)),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(uni.name, style: TextStyle(color: _textColor, fontSize: context.sp(16), fontWeight: FontWeight.bold)),
                    SizedBox(height: context.h(4)),
                    Row(
                      children: [
                        Container(
                          width: context.r(8),
                          height: context.r(8),
                          decoration: BoxDecoration(color: const Color(0xFF10B981), shape: BoxShape.circle),
                        ),
                        SizedBox(width: context.w(6)),
                        Text('Active', style: TextStyle(color: _subtextColor, fontSize: context.sp(12), fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
              // Actions
              IconButton(
                icon: Icon(Icons.bar_chart_outlined, color: _subtextColor, size: context.r(20)),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.delete_outline, color: Colors.redAccent, size: context.r(20)),
                onPressed: () => _showDeleteConfirmation(context, uni),
              ),
            ],
          ),
          SizedBox(height: context.h(16)),
          // Inner Cards
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: context.w(12), vertical: context.h(12)),
                  decoration: BoxDecoration(
                    color: _bgColor,
                    borderRadius: BorderRadius.circular(context.r(12)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Members', style: TextStyle(color: _subtextColor, fontSize: context.sp(11), fontWeight: FontWeight.w500)),
                      SizedBox(height: context.h(4)),
                      Text('${uni.memberCount}', style: TextStyle(color: _textColor, fontSize: context.sp(14), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              SizedBox(width: context.w(12)),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: context.w(12), vertical: context.h(12)),
                  decoration: BoxDecoration(
                    color: _bgColor,
                    borderRadius: BorderRadius.circular(context.r(12)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Messages', style: TextStyle(color: _subtextColor, fontSize: context.sp(11), fontWeight: FontWeight.w500)),
                      SizedBox(height: context.h(4)),
                      Text('${uni.messageCount}', style: TextStyle(color: _textColor, fontSize: context.sp(14), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
