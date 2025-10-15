import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 📘 Resumo do arquivo
// -----------------------------------------------------------------------------
// Este arquivo define o widget sen estado `Pantalla`, encargado de mostrar
// o texto principal da calculadora.
//
// O widget recibe un texto a través do seu parámetro `texto` e o amosa:
//   - Aliñado á dereita (como nunha pantalla de calculadora).
//   - Con tamaño grande, cor branca e letra grosa.
//   - Sobre un fondo negro cunha leve marxe interior e bordes redondeados.
//
// Forma parte da interface visual da aplicación, actuando como a “pantalla”
// onde se mostran os números e resultados.
// -----------------------------------------------------------------------------

/// Widget sen estado que representa a pantalla dunha calculadora.
/// Mostra un texto grande e aliñado á dereita sobre un fondo negro.
class Pantalla extends StatelessWidget {
  /// Texto que se amosará na pantalla.
  final String texto;

  /// Constructor do widget [Pantalla].
  /// - [texto]: valor que se mostrará no contedor.
  const Pantalla({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // ocupa todo o ancho dispoñible
      padding: const EdgeInsets.all(16), // marxe interior
      decoration: BoxDecoration(
        color: Colors.black, // fondo negro da pantalla
        borderRadius: BorderRadius.circular(12), // bordes redondeados
      ),
      child: Text(
        texto, // texto recibido como parámetro
        textAlign: TextAlign.right, // aliñado á dereita (estilo calculadora)
        overflow: TextOverflow.visible, // permite que o texto se vexa completo
        style: const TextStyle(
          fontSize: 48, // tamaño grande do texto
          fontWeight: FontWeight.bold, // negrita
          color: Colors.white, // cor branca sobre fondo negro
        ),
      ),
    );
  }
}
