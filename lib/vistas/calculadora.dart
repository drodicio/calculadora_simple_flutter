import 'package:flutter/material.dart';
import '../modelo/calculadora.dart';
import 'teclado.dart';
import 'pantalla.dart';

// -----------------------------------------------------------------------------
// 📘 Resumo do arquivo
// -----------------------------------------------------------------------------
// Este arquivo constrúe a pantalla principal dunha calculadora en Flutter.
// É un StatefulWidget que:
//  - Mantén unha instancia do modelo `Calculadora` (lóxica da app).
//  - Actualiza o estado mediante `setState` cando o usuario preme teclas.
//  - Mostra o valor actual a través do widget `Pantalla`.
//  - Renderiza o teclado mediante `TecladoCalculadora`, pasándolle callbacks
//    para números, operacións (+, −, ×, ÷), borrar e igual.
//  - Encapsula todo nun contedor centrado con ancho fixo e estilos básicos.
// -----------------------------------------------------------------------------

/// Widget raíz da pantalla de calculadora.
/// Usa estado para reaccionar ás interaccións do usuario.
class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({super.key});

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

/// Estado asociado a [PantallaCalculadora].
/// Contén a instancia da lóxica (`Calculadora`) e os callbacks que a modifican.
class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  /// Modelo coa lóxica da calculadora (pantalla, operandos e operacións).
  final calculadora = Calculadora();

  /// Calcula o resultado segundo a operación actual e actualiza a pantalla.
  void _pulsarIgual() => setState(() => calculadora.pulsarIgual());
  /* NOTA: Empreguei sintaxe abreviada para métodos dun só comando. A anterior liña é equivalente a:
  
  void _pulsarIgual() {
    setState(() {
      calculadora.pulsarIgual();
    });
  }
  */

  /// Engade un díxito á pantalla.
  void _pulsarNumero(int n) => setState(() => calculadora.pulsarNumero(n));

  /// Restablece o estado (pantalla a "0", operandos a 0, operación por defecto).
  void _pulsarBorrar() => setState(() => calculadora.borrar());

  /// Prepara a suma (gardando operador1 e limpando pantalla).
  void _pulsarSuma() => setState(() => calculadora.pulsarSuma());

  /// Prepara a resta.
  void _pulsarResta() => setState(() => calculadora.pulsarResta());

  /// Prepara a multiplicación.
  void _pulsarMultiplicacion() =>
      setState(() => calculadora.pulsarMultiplicacion());

  /// Prepara a división.
  void _pulsarDivision() => setState(() => calculadora.pulsarDivision());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300], // cor de fondo xeral da vista
      body: Center(
        // centra o contido principal na pantalla
        child: Container(
          width: 400, // ancho fixo do corpo da calculadora
          padding: const EdgeInsets.all(16), // separación interna
          decoration: BoxDecoration(
            color: Colors.grey[200], // fondo do contedor da calculadora
            borderRadius: BorderRadius.circular(16), // bordes redondeados
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // axústase ao contido
            children: [
              // ----- Pantalla (mostra o valor actual do modelo) -----
              Pantalla(texto: calculadora.pantalla),

              const SizedBox(height: 20), // separación entre pantalla e teclado
              // ----- Teclado (emite eventos cara ao pai mediante callbacks) -----
              TecladoCalculadora(
                onNumero: _pulsarNumero, // díxitos 0..9
                onIgual: _pulsarIgual, // calcular resultado
                onBorrar: _pulsarBorrar, // limpar estado
                onSuma: _pulsarSuma, // operación suma
                onResta: _pulsarResta, // operación resta
                onMultiplicacion:
                    _pulsarMultiplicacion, // operación multiplicación
                onDivision: _pulsarDivision, // operación división
              ),
            ],
          ),
        ),
      ),
    );
  }
}
