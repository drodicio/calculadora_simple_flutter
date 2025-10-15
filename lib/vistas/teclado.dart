import 'package:flutter/material.dart';
import '../widgets/teclas.dart';

// -----------------------------------------------------------------------------
// 📘 Resumo do arquivo
// -----------------------------------------------------------------------------
// Este arquivo define o widget sen estado `TecladoCalculadora`, responsable de
// amosar o conxunto de teclas (números, operacións e funcións) da
// calculadora. O widget non contén lóxica de cálculo: limita-se a emitir eventos
// ao widget pai mediante callbacks:
//
//  - `onNumero(int)`: informa do número premido.
//  - `onSuma`, `onResta`, `onMultiplicacion`, `onDivision`: operacións.
//  - `onIgual`: solicita calcular o resultado.
//  - `onBorrar`: solicita limpar a pantalla/estado.
//
// As teclas organízanse en 4 filas (Rows) dentro dunha Column, e cada tecla se
// constrúe co widget `WidgetTeclas`, asignando cor e comportamento segundo o tipo.
// -----------------------------------------------------------------------------

/// Teclado visual da calculadora.
///
/// Este widget emite eventos cara ao pai a través de callbacks. O pai
/// encárgase de actualizar o estado (por exemplo, con `setState`) e de
/// invocar a lóxica do modelo de calculadora.
class TecladoCalculadora extends StatelessWidget {
  /// Callback chamado cando se preme un díxito (0-9).
  final void Function(int) onNumero;

  /// Callbacks para as distintas operacións e accións.
  final VoidCallback onSuma,
      onResta,
      onMultiplicacion,
      onDivision,
      onIgual,
      onBorrar;

  /// Constructor: require todos os callbacks para funcionar.
  const TecladoCalculadora({
    super.key,
    required this.onNumero,
    required this.onSuma,
    required this.onResta,
    required this.onMultiplicacion,
    required this.onDivision,
    required this.onIgual,
    required this.onBorrar,
  });

  @override
  Widget build(BuildContext context) {
    // --- Fila 1: 7 8 9 × -----------------------------------------------------
    final fila1 = [
      ...[
        7,
        8,
        9,
      ].map((n) => WidgetTeclas(texto: n.toString(), onTap: () => onNumero(n))),
      WidgetTeclas(
        color: CoresCalculadora.operador,
        texto: '×',
        onTap: () => onMultiplicacion(),
      ),
    ];

    // --- Fila 2: 4 5 6 ÷ -----------------------------------------------------
    final fila2 = [
      ...[
        4,
        5,
        6,
      ].map((n) => WidgetTeclas(texto: n.toString(), onTap: () => onNumero(n))),
      WidgetTeclas(
        color: CoresCalculadora.operador,
        texto: '÷',
        onTap: () => onDivision(),
      ),
    ];

    // --- Fila 3: 1 2 3 + -----------------------------------------------------
    final fila3 = [
      ...[
        1,
        2,
        3,
      ].map((n) => WidgetTeclas(texto: n.toString(), onTap: () => onNumero(n))),
      WidgetTeclas(
        color: CoresCalculadora.operador,
        texto: '+',
        onTap: () => onSuma(),
      ),
    ];

    // --- Fila 4: C 0 = - -----------------------------------------------------
    final fila4 = [
      // Tecla de función: borrar
      WidgetTeclas(
        color: CoresCalculadora.funcion,
        texto: 'C',
        onTap: onBorrar,
      ),
      // Díxito 0
      WidgetTeclas(texto: '0', onTap: () => onNumero(0)),
      // Tecla de función: igual
      WidgetTeclas(color: CoresCalculadora.funcion, texto: '=', onTap: onIgual),
      // Operación: resta
      WidgetTeclas(
        color: CoresCalculadora.operador,
        texto: '-',
        onTap: () => onResta(),
      ),
    ];

    // Disposición final: 4 filas centradas dentro dunha columna.
    return Column(
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: fila1),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: fila2),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: fila3),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: fila4),
      ],
    );
  }
}
