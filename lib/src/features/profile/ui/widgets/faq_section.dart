// features/profile/ui/widgets/faq_section.dart
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:ptsmobile/src/features/profile/models/content_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

class FAQSection extends StatefulWidget {
  final List<FAQ> faqs;

  const FAQSection({super.key, required this.faqs});

  @override
  State<FAQSection> createState() => _FAQSectionState();
}

class _FAQSectionState extends State<FAQSection> {
  final _searchController = TextEditingController();
  String _selectedCategory = '';

  List<String> get _categories {
    final categories = widget.faqs.map((faq) => faq.categorie).toSet().toList();
    categories.insert(0, '');
    return categories;
  }

  List<FAQ> get _filteredFAQs {
    var filtered = widget.faqs;
    
    if (_selectedCategory.isNotEmpty) {
      filtered = filtered.where((faq) => faq.categorie == _selectedCategory).toList();
    }
    
    if (_searchController.text.isNotEmpty) {
      filtered = filtered.where((faq) => 
        faq.question.toLowerCase().contains(_searchController.text.toLowerCase()) ||
        faq.reponse.toLowerCase().contains(_searchController.text.toLowerCase())
      ).toList();
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'FAQ',
          style: context.textTheme.titleLarge!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        // Recherche et filtres
        _buildSearchAndFilters(),
        const SizedBox(height: 16),
        
        // Liste des FAQ
        _buildFAQList(),
      ],
    );
  }

  Widget _buildSearchAndFilters() {
    return Column(
      children: [
        // Barre de recherche
        TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Rechercher dans la FAQ...',
            prefixIcon: const Icon(IconsaxPlusBroken.search_normal_1),
            filled: true,
            fillColor: Colors.grey.shade200,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        
        // Filtres par catégorie
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category;
              
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(category.isEmpty ? 'Toutes' : category),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = selected ? category : '';
                    });
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFAQList() {
    if (_filteredFAQs.isEmpty) {
      return const Center(
        child: Text('Aucune question trouvée'),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredFAQs.length,
      itemBuilder: (context, index) {
        final faq = _filteredFAQs[index];
        return _FAQItem(faq: faq);
      },
    );
  }
}

class _FAQItem extends StatefulWidget {
  final FAQ faq;

  const _FAQItem({required this.faq});

  @override
  State<_FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<_FAQItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.colorScheme.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            IconsaxPlusBroken.message_question,
            size: 16,
            color: context.colorScheme.primary,
          ),
        ),
        title: Text(
          widget.faq.question,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          widget.faq.categorie,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        trailing: Icon(
          _isExpanded ? IconsaxPlusBroken.arrow_up_2 : IconsaxPlusBroken.arrow_down_1,
          size: 16,
        ),
        onExpansionChanged: (expanded) {
          setState(() {
            _isExpanded = expanded;
          });
        },
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              widget.faq.reponse,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}