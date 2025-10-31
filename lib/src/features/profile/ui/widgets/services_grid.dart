// features/profile/ui/widgets/services_grid.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/features/profile/models/content_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

class ServicesGrid extends StatelessWidget {
  final List<Service> services;

  const ServicesGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return _ServiceCard(service: service);
      },
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final Service service;

  const _ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return Card(
      child:InkWell(
      onTap: () {
        context.router.push(ServiceDetailRoute(serviceId: service.id));
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône
            Text(
              service.icone,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 12),
            
            // Titre
            Text(
              service.titre,
              textAlign: TextAlign.center,
              style: context.textTheme.titleSmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            
            // Description
            Text(
              service.description,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall!.copyWith(
                color: Colors.grey,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            // const Spacer(),
            
            // Bouton d'action
            // FilledButton.tonal(
            //   onPressed: () {
            //     // Navigation vers le service
            //   },
            //   child: const Text('Découvrir'),
            // ),
          ],
        ),
      ),
    )
    );
  }
}