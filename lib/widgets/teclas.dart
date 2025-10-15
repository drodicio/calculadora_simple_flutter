import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 📘 Resumo do arquivo
// -----------------------------------------------------------------------------
// Este arquivo define dous compoñentes fundamentais para o teclado da calculadora:
//
// 1️⃣ `CoresCalculadora`: unha clase con cores estáticas predefinidas para
//     diferenciar os tipos de teclas (números, operacións e funcións).
//
// 2️⃣ `WidgetTeclas`: un widget reutilizable que representa unha tecla circular.
//     Mostra un texto (número, operador ou símbolo) e executa unha acción
//     determinada ao ser premida, mediante o callback `onTap`.
//
// Cada tecla ten un tamaño fixo, un fondo segundo o tipo (negro, laranxa ou gris)
// e o texto aparece centrado en branco. É o compoñente base que compón o teclado.
// -----------------------------------------------------------------------------

/// Clase que agrupa as cores principais empregadas na calculadora.
/// Usadas para distinguir visualmente os diferentes tipos de teclas.
class CoresCalculadora {
  static const Color numero = Colors.black; // cor das teclas numéricas
  static const Color operador = Colors.orange; // cor das teclas de operación
  static const Color funcion =
      Colors.grey; // cor das teclas funcionais (AC, =, etc.)
}

/// Widget que representa unha tecla circular da calculadora.
///
/// Mostra o texto centrado e executa a función `onTap` cando o usuario a preme.
/// Pode representar tanto números como operadores ou funcións especiais.
class WidgetTeclas extends StatelessWidget {
  /// Texto que aparece na tecla (por exemplo: "7", "+", "=").
  final String texto;

  /// Función que se executa ao premer a tecla.
  final VoidCallback onTap;

  /// Cor de fondo da tecla (por defecto, a cor dos números).
  final Color color;

  /// Constructor da tecla. O parámetro [color] é opcional.
  const WidgetTeclas({
    super.key,
    required this.texto,
    required this.onTap,
    this.color = CoresCalculadora.numero,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5), // separación entre teclas
      child: SizedBox(
        width: 65, // ancho fixo da tecla
        height: 65, // alto fixo da tecla
        child: ElevatedButton(
          onPressed: onTap, // executa a acción asociada
          style: ElevatedButton.styleFrom(
            backgroundColor: color, // cor segundo o tipo de tecla
            shape: const CircleBorder(), // forma circular
          ),
          child: Text(
            texto, // texto que se amosa na tecla
            style: const TextStyle(
              fontSize: 24, // tamaño da fonte
              color: Colors.white, // cor do texto (branca)
            ),
          ),
        ),
      ),
    );
  }
}
