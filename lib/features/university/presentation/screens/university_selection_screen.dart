import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/routing/route_names.dart';
import '../../domain/viewmodels/university_selection_viewmodel.dart';
import '../../models/university_model.dart';

class UniversitySelectionScreen extends StatelessWidget {
  const UniversitySelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UniversitySelectionViewModel(),
      child: const _UniversitySelectionContent(),
    );
  }
}

class _UniversitySelectionContent extends StatefulWidget {
  const _UniversitySelectionContent();

  @override
  State<_UniversitySelectionContent> createState() => _UniversitySelectionContentState();
}

class _UniversitySelectionContentState extends State<_UniversitySelectionContent> {
  final TextEditingController _searchController = TextEditingController();

  final Color _bgColor = const Color(0xFFF8FAFC);
  final Color _titleColor = const Color(0xFF0F172A);
  final Color _subtitleColor = const Color(0xFF64748B);
  final Color _accentColor = const Color(0xFF656AF3);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Color _getUniversityColor(String name) {
    final colors = [
      const Color(0xFF656AF3), // Blue
      const Color(0xFFEA4C89), // Pink
      const Color(0xFF3880F5), // Dark Blue
      const Color(0xFF10B981), // Teal
      const Color(0xFFF59E0B), // Orange
      const Color(0xFF8B5CF6), // Purple
    ];
    int hash = 0;
    for (int i = 0; i < name.length; i++) {
      hash = name.codeUnitAt(i) + ((hash << 5) - hash);
    }
    return colors[hash.abs() % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<UniversitySelectionViewModel>();

    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.w(24)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: context.h(32)),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Select Your University',
                        style: TextStyle(
                          color: _titleColor,
                          fontSize: context.sp(22),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.h(4)),
                      Text(
                        'Join your university community',
                        style: TextStyle(
                          color: _subtitleColor,
                          fontSize: context.sp(14),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, RouteNames.profile),
                    child: Container(
                      width: context.r(48),
                      height: context.r(48),
                      decoration: BoxDecoration(
                        color: _accentColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _accentColor.withOpacity(0.3),
                            blurRadius: context.r(10),
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(Icons.person_outline, color: Colors.white, size: context.r(24)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.h(24)),
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(context.r(16)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: context.r(20),
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: viewModel.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search universities...',
                    hintStyle: TextStyle(color: _subtitleColor, fontSize: context.sp(15)),
                    prefixIcon: Icon(Icons.search, color: _subtitleColor, size: context.r(22)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: context.w(20), vertical: context.h(16)),
                  ),
                ),
              ),
              SizedBox(height: context.h(24)),
              // List
              Expanded(
                child: StreamBuilder<List<UniversityModel>>(
                  stream: viewModel.universitiesStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator(color: _accentColor));
                    }
                    if (snapshot.hasError) {
                      return const Center(child: Text('Error loading universities', style: TextStyle(color: Colors.redAccent)));
                    }
                    final universities = snapshot.data ?? [];
                    if (universities.isEmpty) {
                      return Center(
                        child: Text(
                          viewModel.searchQuery.isEmpty ? 'No universities available.' : 'No matches found.',
                          style: TextStyle(color: _subtitleColor, fontSize: context.sp(15)),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: universities.length,
                      padding: EdgeInsets.only(bottom: context.h(32)),
                      itemBuilder: (context, index) {
                        final uni = universities[index];
                        final cardColor = _getUniversityColor(uni.name);

                        return GestureDetector(
                          onTap: () => viewModel.selectUniversity(context, uni),
                          child: Container(
                            margin: EdgeInsets.only(bottom: context.h(16)),
                            padding: EdgeInsets.all(context.w(16)),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(context.r(20)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: context.r(15),
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Icon
                                Container(
                                  width: context.r(56),
                                  height: context.r(56),
                                  decoration: BoxDecoration(
                                    color: cardColor,
                                    borderRadius: BorderRadius.circular(context.r(16)),
                                    boxShadow: [
                                      BoxShadow(
                                        color: cardColor.withOpacity(0.3),
                                        blurRadius: context.r(8),
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Icon(Icons.school_outlined, color: Colors.white, size: context.r(28)),
                                ),
                                SizedBox(width: context.w(16)),
                                // Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        uni.name,
                                        style: TextStyle(
                                          color: _titleColor,
                                          fontSize: context.sp(16),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: context.h(4)),
                                      Row(
                                        children: [
                                          Container(
                                            width: context.r(6),
                                            height: context.r(6),
                                            decoration: const BoxDecoration(
                                              color: Color(0xFF10B981),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          SizedBox(width: context.w(6)),
                                          Text(
                                            '${uni.memberCount} members',
                                            style: TextStyle(
                                              color: _subtitleColor,
                                              fontSize: context.sp(12),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Arrow Button
                                Container(
                                  width: context.r(40),
                                  height: context.r(40),
                                  decoration: BoxDecoration(
                                    color: _accentColor,
                                    borderRadius: BorderRadius.circular(context.r(12)),
                                  ),
                                  child: Icon(Icons.chevron_right, color: Colors.white, size: context.r(24)),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
