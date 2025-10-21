import 'package:flutter/material.dart';
import '../widgets/faq_item.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> faqs = [
      {
        'question': '¿Qué es Netflix?',
        'answer': 'Netflix es un servicio de streaming que ofrece una gran variedad de películas, series y documentales premiados en miles de dispositivos conectados a internet. Puedes ver todo el contenido que quieras, cuando quieras, sin un solo anuncio y a un precio mensual reducido.'
      },
      {
        'question': '¿Cuánto cuesta Netflix?',
        'answer': 'Disfruta Netflix en tu smartphone, tablet, smart TV, laptop o dispositivo de streaming, todo por una tarifa plana mensual. Planes desde S/ 28.90 hasta S/ 44.90 al mes. Sin costos adicionales ni contratos.'
      },
      {
        'question': '¿Dónde puedo ver Netflix?',
        'answer': 'Disfruta donde quieras, cuando quieras. Inicia sesión en tu cuenta de Netflix para ver contenido al instante en netflix.com desde tu computadora personal o en cualquier dispositivo con conexión a internet que ofrezca la app de Netflix, como smart TV, smartphones, tablets, reproductores multimedia y consolas de juegos.'
      },
      {
        'question': '¿Cómo cancelo?',
        'answer': 'Netflix es flexible. Sin contratos molestos ni compromisos. Cancela fácilmente tu cuenta online con dos clics. Sin cargos por cancelación: empieza o termina tu cuenta cuando quieras.'
      },
      {
        'question': '¿Qué puedo ver en Netflix?',
        'answer': 'Netflix tiene un amplio catálogo de películas, series, documentales, animes, originales premiados y más. Mira todo lo que quieras, cuando quieras.'
      },
      {
        'question': '¿Es bueno Netflix para los niños?',
        'answer': 'La experiencia de Netflix para niños está incluida en tu membresía para que los padres tengan control mientras los niños disfrutan series y películas familiares en su propio espacio. Los perfiles para niños incluyen controles parentales protegidos por PIN que te permiten restringir el contenido por clasificación y bloquear títulos específicos.'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('NETFLIX'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 20),
          Text(
            'Preguntas frecuentes',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ...faqs.map((faq) => FAQItem(
            question: faq['question']!,
            answer: faq['answer']!,
          )),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}