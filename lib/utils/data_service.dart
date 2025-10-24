import '../models/models.dart';

class DataService {
  // Lista de películas trending (usando Listas como requiere el laboratorio)
  static List<Movie> getTrendingMovies() {
    return [
      Movie(
        id: '1',
        title: 'Una Casa de Dinamita',
        imageUrl: 'https://picsum.photos/400/600?random=1',
        description: 'Una emocionante película de acción.',
        genres: ['Acción', 'Thriller'],
        rating: 8.5,
        year: 2023,
        metadata: {
          'duration': '120 min',
          'director': 'Director Example',
          'cast': ['Actor 1', 'Actor 2']
        },
      ),
      Movie(
        id: '2',
        title: 'One Piece',
        imageUrl: 'https://picsum.photos/400/600?random=2',
        description: 'La aventura de piratas más épica.',
        genres: ['Anime', 'Aventura'],
        rating: 9.2,
        year: 2023,
        metadata: {
          'duration': '24 min por episodio',
          'creator': 'Eiichiro Oda',
          'episodes': 1000
        },
      ),
      Movie(
        id: '3',
        title: 'Guerreras K-POP',
        imageUrl: 'https://picsum.photos/400/600?random=3',
        description: 'Drama musical coreano.',
        genres: ['Musical', 'Drama'],
        rating: 8.0,
        year: 2023,
        metadata: {
          'duration': '50 min por episodio',
          'country': 'Corea del Sur',
          'language': 'Coreano'
        },
      ),
      Movie(
        id: '4',
        title: 'El Reino de los Deseos',
        imageUrl: 'https://picsum.photos/400/600?random=4',
        description: 'Una historia mágica de fantasía.',
        genres: ['Fantasía', 'Aventura'],
        rating: 8.8,
        year: 2023,
        metadata: {
          'duration': '135 min',
          'studio': 'Netflix Studios',
          'budget': '150M USD'
        },
      ),
      Movie(
        id: '5',
        title: 'Caramelo',
        imageUrl: 'https://picsum.photos/400/600?random=5',
        description: 'Una comedia romántica dulce.',
        genres: ['Romance', 'Comedia'],
        rating: 7.5,
        year: 2023,
        metadata: {
          'duration': '105 min',
          'rating': 'PG-13',
          'box_office': '50M USD'
        },
      ),
    ];
  }

  // Mapas de servicios Netflix (usando Mapas como requiere el laboratorio)
  static List<Map<String, dynamic>> getNetflixServices() {
    return [
      {
        'title': 'Disfruta en tu TV',
        'description': 'Ve en smart TV, PlayStation, Xbox, Chromecast, Apple TV, reproductores de Blu-ray y más.',
        'icon': '📺',
        'features': ['Smart TV', 'PlayStation', 'Xbox', 'Chromecast']
      },
      {
        'title': 'Descarga tus series para verlas offline',
        'description': 'Guarda tu contenido favorito y siempre tendrás algo para ver.',
        'icon': '⬇️',
        'features': ['Descarga offline', 'Ver sin internet', 'Múltiples dispositivos']
      },
      {
        'title': 'Disfruta donde quieras',
        'description': 'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.',
        'icon': '🎯',
        'features': ['Móvil', 'Tablet', 'Laptop', 'TV']
      },
      {
        'title': 'Crea perfiles para niños',
        'description': 'Los niños vivirán aventuras con sus personajes favoritos en un espacio diseñado exclusivamente para ellos, gratis con tu membresía.',
        'icon': '👶',
        'features': ['Perfiles infantiles', 'Contenido seguro', 'Control parental']
      },
    ];
  }

  // Lista de preguntas frecuentes (para ListTiles expandibles)
  static List<Map<String, String>> getFAQs() {
    return [
      {
        'question': '¿Qué es Netflix?',
        'answer': 'Netflix es un servicio de streaming que ofrece una gran variedad de series, películas y documentales premiados en miles de dispositivos conectados a internet.'
      },
      {
        'question': '¿Cuánto cuesta Netflix?',
        'answer': 'Disfruta Netflix en tu smartphone, tablet, smart TV, laptop o dispositivo de streaming, todo por una tarifa plana mensual. Planes desde S/ 28.90 hasta S/ 44.90 al mes.'
      },
      {
        'question': '¿Dónde puedo ver Netflix?',
        'answer': 'Puedes ver Netflix a través de cualquier dispositivo conectado a internet que tenga la app de Netflix, como smart TVs, consolas de juegos, reproductores multimedia de streaming, tablets y smartphones.'
      },
      {
        'question': '¿Cómo cancelo?',
        'answer': 'Netflix es flexible. Sin contratos molestos ni compromisos. Puedes cancelar fácilmente tu cuenta online con dos clics. No hay tarifas de cancelación.'
      },
      {
        'question': '¿Qué puedo ver en Netflix?',
        'answer': 'Netflix tiene una extensa biblioteca de largometrajes, documentales, series, animes, originales de Netflix premiados y más. Ve todo lo que quieras, cuando quieras.'
      },
      {
        'question': '¿Es bueno Netflix para los niños?',
        'answer': 'La experiencia de Netflix para niños está incluida en tu membresía para que los padres tengan el control mientras los niños disfrutan series y películas familiares en su propio espacio.'
      },
    ];
  }

  // Enlaces del footer organizados por categorías
  static Map<String, List<Map<String, String>>> getFooterLinks() {
    return {
      'Preguntas frecuentes': [
        {'title': 'Preguntas frecuentes', 'url': '/faq'},
        {'title': 'Relaciones con inversionistas', 'url': '/investors'},
        {'title': 'Formas de ver', 'url': '/watch'},
        {'title': 'Información corporativa', 'url': '/corporate'},
        {'title': 'Solo en Netflix', 'url': '/originals'},
      ],
      'Centro de ayuda': [
        {'title': 'Centro de ayuda', 'url': '/help'},
        {'title': 'Empleo', 'url': '/jobs'},
        {'title': 'Términos de uso', 'url': '/terms'},
        {'title': 'Contáctanos', 'url': '/contact'},
      ],
      'Cuenta': [
        {'title': 'Cuenta', 'url': '/account'},
        {'title': 'Canjear tarjetas de regalo', 'url': '/gift'},
        {'title': 'Privacidad', 'url': '/privacy'},
        {'title': 'Prueba de velocidad', 'url': '/speed'},
      ],
      'Prensa': [
        {'title': 'Prensa', 'url': '/press'},
        {'title': 'Comprar tarjetas de regalo', 'url': '/buy-gift'},
        {'title': 'Preferencias de cookies', 'url': '/cookies'},
        {'title': 'Avisos legales', 'url': '/legal'},
      ],
    };
  }
}