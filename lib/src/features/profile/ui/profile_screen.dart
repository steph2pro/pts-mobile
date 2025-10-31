// features/profile/ui/profile_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/profile_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/services_grid.dart';
import 'widgets/testimonials_section.dart';
import 'widgets/faq_section.dart';
import 'widgets/contact_section.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().chargerProfil();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);

    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Mon Profil',
          style: context.textTheme.titleLarge!.copyWith(
            fontSize: 20,
            color: context.colorScheme.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.setting_2),
            onPressed: () {
              // Navigation vers les paramètres
            },
            tooltip: 'Paramètres',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Profil', icon: Icon(IconsaxPlusBroken.user)),
            Tab(text: 'Services', icon: Icon(IconsaxPlusBroken.heart)),
            Tab(text: 'Témoignages', icon: Icon(IconsaxPlusBroken.message)),
            Tab(text: 'FAQ & Contact', icon: Icon(IconsaxPlusBroken.message_question)),
          ],
        ),
      ),
      body: profileProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildProfileTab(profileProvider),
                _buildServicesTab(profileProvider),
                _buildTestimonialsTab(profileProvider),
                _buildFAQContactTab(profileProvider),
              ],
            ),
    );
  }

  Widget _buildProfileTab(ProfileProvider provider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ProfileHeader(user: provider.currentUser!),
          const SizedBox(height: 24),
          
          // Statistiques du profil
          _buildProfileStats(),
          const SizedBox(height: 24),
          
          // Actions rapides
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildProfileStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colorScheme.primaryContainer),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('120', 'Jours', IconsaxPlusBroken.calendar, Colors.blue),
          _buildStatItem('8.2', 'kg Perdus', IconsaxPlusBroken.weight, Colors.green),
          _buildStatItem('95%', 'Suivi', IconsaxPlusBroken.chart, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildActionCard('Modifier le profil', IconsaxPlusBroken.edit_2, Colors.blue,
            onTap: () {
          // Navigation vers l'édition du profil
        }),
        _buildActionCard('Mes objectifs', IconsaxPlusBroken.tick_square, Colors.green,
            onTap: () {
          // Navigation vers les objectifs
        }),
        _buildActionCard('Historique', IconsaxPlusBroken.document, Colors.orange,
            onTap: () {
          // Navigation vers l'historique
        }),
        _buildActionCard('Partager', IconsaxPlusBroken.share, Colors.purple,
            onTap: () {
          // Partage du profil
        }),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, {VoidCallback? onTap}) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServicesTab(ProfileProvider provider) {
    return ServicesGrid(services: provider.services);
  }

  Widget _buildTestimonialsTab(ProfileProvider provider) {
    return TestimonialsSection(testimonials: provider.testimonials);
  }

  Widget _buildFAQContactTab(ProfileProvider provider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          FAQSection(faqs: provider.faqs),
          const SizedBox(height: 24),
          ContactSection(
            onContactSubmit: (form) {
              provider.envoyerFormulaireContact(form);
            },
          ),
        ],
      ),
    );
  }
}