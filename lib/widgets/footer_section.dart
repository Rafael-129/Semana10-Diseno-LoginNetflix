import 'package:flutter/material.dart';
import '../utils/data_service.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final footerLinks = DataService.getFooterLinks();

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Información de contacto
          Text(
            '¿Preguntas? Llama al 0 800 55821',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[400],
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 32),
          
          // Enlaces organizados en columnas usando ListTiles
          _buildFooterLinks(context, footerLinks),
          
          const SizedBox(height: 32),
          
          // Selector de idioma
          _buildLanguageSelector(context),
          
          const SizedBox(height: 16),
          
          // Texto de Netflix país
          Text(
            'Netflix Perú',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[400],
              fontSize: 14,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Información de reCAPTCHA
          RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[500],
                fontSize: 12,
              ),
              children: [
                const TextSpan(
                  text: 'Esta página está protegida por Google reCAPTCHA para comprobar que no eres un robot. ',
                ),
                TextSpan(
                  text: 'Más info.',
                  style: TextStyle(
                    color: Colors.blue[400],
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLinks(BuildContext context, Map<String, List<Map<String, String>>> footerLinks) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive design para footer
        if (constraints.maxWidth > 600) {
          // Desktop layout - 4 columnas
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: footerLinks.entries.map((entry) {
              return Expanded(
                child: _buildFooterColumn(context, entry.value),
              );
            }).toList(),
          );
        } else {
          // Mobile layout - 2 columnas
          final entries = footerLinks.entries.toList();
          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildFooterColumn(context, entries[0].value),
                  ),
                  Expanded(
                    child: _buildFooterColumn(context, entries[1].value),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildFooterColumn(context, entries[2].value),
                  ),
                  Expanded(
                    child: _buildFooterColumn(context, entries[3].value),
                  ),
                ],
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildFooterColumn(BuildContext context, List<Map<String, String>> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: links.map((link) {
        return ListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          title: Text(
            link['title'] ?? '',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[400],
              fontSize: 13,
              decoration: TextDecoration.underline,
            ),
          ),
          onTap: () {
            // Navegar a la URL correspondiente
            print('Navegando a: ${link['url']}');
          },
        );
      }).toList(),
    );
  }

  Widget _buildLanguageSelector(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[600]!),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.language, color: Colors.grey, size: 16),
          const SizedBox(width: 8),
          Text(
            'Español',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[400],
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.keyboard_arrow_down, color: Colors.grey[600], size: 16),
        ],
      ),
    );
  }
}