// features/profile/ui/widgets/testimonials_section.dart
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:ptsmobile/src/features/profile/models/content_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

class TestimonialsSection extends StatelessWidget {
  final List<Testimonial> testimonials;

  const TestimonialsSection({super.key, required this.testimonials});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Témoignages',
            style: context.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: testimonials.length,
            itemBuilder: (context, index) {
              final testimonial = testimonials[index];
              return SizedBox(
                width: 300,
                child: _TestimonialCard(testimonial: testimonial),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final Testimonial testimonial;

  const _TestimonialCard({required this.testimonial});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(right: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Étoiles
            _buildStars(testimonial.note),
            const SizedBox(height: 12),
            
            // Contenu
            Expanded(
              child: Text(
                '"${testimonial.contenu}"',
                style: context.textTheme.bodyMedium!.copyWith(
                  fontStyle: FontStyle.italic,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 12),
            
            // Auteur
            Text(
              '- ${testimonial.auteur}',
              style: context.textTheme.bodySmall!.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStars(int note) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < note ? IconsaxPlusBroken.star : IconsaxPlusBroken.star,
          size: 16,
          color: index < note ? Colors.amber : Colors.grey,
        );
      }),
    );
  }
}