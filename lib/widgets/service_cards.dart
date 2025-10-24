import 'package:flutter/material.dart';
import '../utils/data_service.dart';

class ServiceCards extends StatelessWidget {
  const ServiceCards({super.key});

  @override
  Widget build(BuildContext context) {
    final services = DataService.getNetflixServices();

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          // Título de la sección
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Más motivos para unirte',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 32),
          
          // Grid de cards de servicios
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Responsive grid
                int crossAxisCount = 2;
                double childAspectRatio = 1.0;
                
                if (constraints.maxWidth > 1200) {
                  crossAxisCount = 4;
                  childAspectRatio = 0.9;
                } else if (constraints.maxWidth > 800) {
                  crossAxisCount = 3;
                  childAspectRatio = 0.95;
                } else if (constraints.maxWidth > 600) {
                  crossAxisCount = 2;
                  childAspectRatio = 1.0;
                } else {
                  crossAxisCount = 1;
                  childAspectRatio = 1.5;
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: childAspectRatio,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    final service = services[index];
                    return _buildServiceCard(context, service);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, Map<String, dynamic> service) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1a1a2e),
              const Color(0xFF16213e),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icono del servicio con background
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: _getIconBackgroundColor(service['title']),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: _getServiceIcon(service['title']),
                ),
              ),
              const SizedBox(height: 16),
              
              // Título del servicio
              Expanded(
                flex: 2,
                child: Text(
                  service['title'] ?? '',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Descripción
              Expanded(
                flex: 3,
                child: Text(
                  service['description'] ?? '',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    height: 1.3,
                    color: Colors.grey[300],
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              // Características en chips
              if (service['features'] != null) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: (service['features'] as List<String>)
                      .take(2)
                      .map((feature) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.red.withOpacity(0.4),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              feature,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize: 9,
                                color: Colors.red[300],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getIconBackgroundColor(String? title) {
    switch (title) {
      case 'Disfruta en tu TV':
        return Colors.blue.withOpacity(0.2);
      case 'Descarga tus series para verlas offline':
        return Colors.green.withOpacity(0.2);
      case 'Disfruta donde quieras':
        return Colors.purple.withOpacity(0.2);
      case 'Crea perfiles para niños':
        return Colors.orange.withOpacity(0.2);
      default:
        return Colors.red.withOpacity(0.2);
    }
  }

  Widget _getServiceIcon(String? title) {
    switch (title) {
      case 'Disfruta en tu TV':
        return const Icon(Icons.tv, color: Colors.blue, size: 24);
      case 'Descarga tus series para verlas offline':
        return const Icon(Icons.download, color: Colors.green, size: 24);
      case 'Disfruta donde quieras':
        return const Icon(Icons.location_on, color: Colors.purple, size: 24);
      case 'Crea perfiles para niños':
        return const Icon(Icons.child_care, color: Colors.orange, size: 24);
      default:
        return const Icon(Icons.play_circle, color: Colors.red, size: 24);
    }
  }
}