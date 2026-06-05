import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            _buildTrendingSection(),
            _buildFeaturesSection(),
            _buildFAQSection(),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  // 1. SECCIÓN DE PORTADA PRINCIPAL (Basado en image_7b6c1a.png)
  Widget _buildHeader(BuildContext context) {
    return Stack(
      children: [
        // Imagen de fondo con opacidad oscura
        Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/portada.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            color: Colors.black.withOpacity(0.75),
          ),
        ),
        // Gradiente inferior para fusionar con el fondo negro de la app
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black],
              ),
            ),
          ),
        ),
        // Contenido de la portada
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                // Navbar superior
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/0/08/Netflix_2015_logo.svg',
                      height: 45,
                    ),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.translate, color: Colors.white, size: 16),
                          label: const Text('A', style: TextStyle(color: Colors.white)),
                          style: TextButton.styleFrom(
                            side: const BorderSide(color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: const Text('Iniciar sesión'),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                // Textos principales
                const Text(
                  'Películas y series\nilimitadas y mucho\nmás',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text(
                  'A partir de S/ 28.90. Cancela cuando quieras.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 24),
                const Text(
                  '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu membresía de Netflix.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 16),
                // Input de Email
                TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: const TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Colors.black54,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                ),
                const SizedBox(height: 16),
                // Botón Comenzar
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Comenzar', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // 2. SECCIÓN DEL CARRUSEL DE TENDENCIAS (Basado en image_7b6c5d.png)
  Widget _buildTrendingSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tendencias',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          // Carrusel Horizontal de 10 elementos con números gigantes estilizados
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 20),
                  width: 130,
                  child: Stack(
                    children: [
                      // La imagen de la película
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        width: 110,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            'assets/carrusel_${index + 1}.jpg',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              // Contenedor de respaldo si no tienes cargadas todas las imágenes aún
                              return Container(
                                color: Colors.grey[900],
                                child: Center(child: Text('Card ${index + 1}', style: const TextStyle(color: Colors.white))),
                              );
                            },
                          ),
                        ),
                      ),
                      // El número gigante superpuesto al estilo Netflix
                      Positioned(
                        left: 0,
                        bottom: -15,
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontSize: 90,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            shadows: [
                              Shadow(offset: const Offset(-2, -2), color: Colors.white.withOpacity(0.8)),
                              Shadow(offset: const Offset(2, -2), color: Colors.white.withOpacity(0.8)),
                              Shadow(offset: const Offset(2, 2), color: Colors.white.withOpacity(0.8)),
                              Shadow(offset: const Offset(-2, 2), color: Colors.white.withOpacity(0.8)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 3. SECCIÓN "MÁS MOTIVOS PARA UNIRTE" (Basado en image_7b6c5d.png, image_7b6f9e.png e image_7b7301.png)
  Widget _buildFeaturesSection() {
    final features = [
      {'title': 'Disfruta en tu TV', 'desc': 'Ve en smart TV, PlayStation, Xbox, Chromecast, Apple TV, reproductores de Blu-ray y más.', 'icon': Icons.tv},
      {'title': 'Descarga tus series para verlas offline', 'desc': 'Guarda tu contenido favorito y siempre tendrás algo para ver.', 'icon': Icons.arrow_circle_down},
      {'title': 'Disfruta donde quieras', 'desc': 'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.', 'icon': Icons.phonelink},
      {'title': 'Crea perfiles para niños', 'desc': 'Los niños vivirán aventuras con sus personajes favoritos en un espacio diseñado exclusivamente para ellos, gratis con tu membresía.', 'icon': Icons.face},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Más motivos para unirte',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...features.map((f) => Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF131527), Color(0xFF1E1128)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f['title'] as String, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(f['desc'] as String, style: const TextStyle(color: Colors.grey, fontSize: 15, height: 1.4)),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(f['icon'] as IconData, color: Colors.purpleAccent, size: 40),
                    )
                  ],
                ),
              )),
        ],
      ),
    );
  }

  // 4. SECCIÓN PREGUNTAS FRECUENTES INTERACTIVAS (Basado en image_7b7301.png e image_7b73e1.jpg)
  Widget _buildFAQSection() {
    final faqs = [
      {'q': '¿Qué es Netflix?', 'a': 'Netflix es un servicio de streaming que ofrece una gran variedad de películas, series y documentales premiados en miles de dispositivos conectados a internet.'},
      {'q': '¿Cuánto cuesta Netflix?', 'a': 'Disfruta de Netflix en tu smartphone, tablet, smart TV, laptop o dispositivo de streaming, todo por una tarifa mensual fija. Planes desde S/ 28.90 al mes.'},
      {'q': '¿Dónde puedo ver Netflix?', 'a': 'Disfruta donde quieras y cuando quieras. Inicia sesión en tu cuenta de Netflix para ver contenido al instante a través de netflix.com de manera inmediata.'},
      {'q': '¿Cómo cancelo?', 'a': 'Netflix es flexible. Sin contratos molestos ni compromisos. Puedes cancelar la membresía online con solo dos clics. Sin cargos por cancelación.'},
      {'q': '¿Qué puedo ver en Netflix?', 'a': 'Netflix tiene un amplio catálogo de películas, documentales, series, anime, originales de Netflix premiados y más. Todo lo que quieras ver, cuando quieras.'},
      {'q': '¿Es bueno Netflix para los niños?', 'a': 'La experiencia de Netflix para niños está incluida en la membresía para darles el control a los padres mientras los niños disfrutan de series y películas familiares.'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preguntas frecuentes',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Theme(
            // Eliminamos las líneas divisoras por defecto que trae el widget ExpansionTile
            data: ThemeData(dividerColor: Colors.transparent),
            child: Column(
              children: faqs.map((faq) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    color: const Color(0xFF2D2D2D), // El gris exacto de los botones de Netflix
                    child: ExpansionTile(
                      iconColor: Colors.white,
                      collapsedIconColor: Colors.white,
                      trailing: const Icon(Icons.add, size: 30), // Icono '+' solicitado
                      title: Text(
                        faq['q']!,
                        style: const TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16.0),
                          color: const Color(0xFF2D2D2D),
                          child: Text(
                            faq['a']!,
                            style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // 5. FOOTER CON INPUT ADICIONAL (Basado en la parte baja de image_7b73e1.jpg)
  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu membresía de Netflix.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 16),
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Email',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFF161616),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 180, // Botón más compacto como se ve en la captura final
            height: 50,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Comenzar', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}