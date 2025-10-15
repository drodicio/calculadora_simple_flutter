// -----------------------------------------------------------------------------
// 📘 Resumo do arquivo
// -----------------------------------------------------------------------------
// Este arquivo define unha clase `Calculadora` que simula o comportamento básico
// dunha calculadora simple de enteiros.
//
// A clase permite realizar operacións de suma, resta, multiplicación e división,
// xestionando internamente os operandos e a pantalla.
// Inclúe métodos para introducir números, seleccionar operacións,
// borrar o estado actual e calcular o resultado coa tecla igual.
//
// O enumerado `Operacion` define os tipos de operación dispoñibles.
// -----------------------------------------------------------------------------

/// Enumerado que representa os tipos de operacións dunha calculadora.
enum Operacion { suma, resta, multiplicacion, division }

/// Clase principal que xestiona a lóxica da calculadora.
class Calculadora {
  String pantalla = "0";
  int operador1 = 0;
  int operador2 = 0;
  int resultado = 0;
  Operacion operacion = Operacion.suma;

  pulsarNumero(int numero) {
    if (pantalla == "0") {
      pantalla = numero.toString();
    } else {
      pantalla += numero.toString();
    }
  }

  borrar() {
    pantalla = "0";
    operador1 = 0;
    operador2 = 0;
    resultado = 0;
    operacion = Operacion.suma;
  }

  pulsarSuma() {
    operador1 = int.parse(pantalla);
    operacion = Operacion.suma;
    pantalla = "0";
  }

  pulsarResta() {
    operador1 = int.parse(pantalla);
    operacion = Operacion.resta;
    pantalla = "0";
  }

  pulsarMultiplicacion() {
    operador1 = int.parse(pantalla);
    operacion = Operacion.multiplicacion;
    pantalla = "0";
  }

  pulsarDivision() {
    operador1 = int.parse(pantalla);
    operacion = Operacion.division;
    pantalla = "0";
  }

  pulsarIgual() {
    operador2 = int.parse(pantalla);
    switch (operacion) {
      case Operacion.suma:
        resultado = operador1 + operador2;
        break;
      case Operacion.resta:
        resultado = operador1 - operador2;
        break;
      case Operacion.multiplicacion:
        resultado = operador1 * operador2;
        break;
      case Operacion.division:
        if (operador2 != 0) {
          resultado = operador1 ~/ operador2; // División entera
        } else {
          pantalla = "Error";
          return;
        }
        break;
    }
    pantalla = resultado.toString();
    operador1 = resultado;
    operador2 = 0;
  }
}
