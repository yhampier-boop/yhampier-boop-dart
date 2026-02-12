sealed class Inmueble {}

class Casa extends Inmueble {
  final int habitaciones;
  final double metrosCuadrados;

  Casa(this.habitaciones, this.metrosCuadrados);
}

class Apartamento extends Inmueble {
  final int piso;
  final bool tieneAscensor;

  Apartamento(this.piso, this.tieneAscensor);
}

typedef InfoFinanciera = (double lat, double lng, {String zona, double precio});

void procesarCatalogo(List<(Inmueble, InfoFinanciera)> catalogo) {
  print('--- REPORTE DE PROPIEDADES INMODART ---\n');

  for (var (inmueble, info) in catalogo) {
    var (lat, lng, :zona, :precio) = info;

    String categoria = switch (inmueble) {
      Casa(habitaciones: > 4) => 'Mansión Familiar',
      Casa() => 'Casa Estándar',
      Apartamento(piso: > 10, tieneAscensor: true) => 'Penthouse / Ático',
      Apartamento(tieneAscensor: false) => 'Dep. Acceso por Escalera',
      _ => 'Propiedad General',
    };

    double precioFinal = switch (precio) {
      < 50000 => precio * 0.95,
      >= 50000 && <= 150000 => precio,
      _ => precio * 1.10,
    };

    //  RETO: Descuento adicional usando pattern matching
    if (inmueble case Apartamento(piso: > 5, tieneAscensor: false)) {
      precioFinal -= 2000;
    }

    print('Tipo: $categoria');
    print('Ubicación: [$lat, $lng] en Zona: $zona');
    print('Precio Final: \$${precioFinal.toStringAsFixed(2)}\n');
  }
}

void main() {
  var listaPropiedades = [
    (
      Casa(5, 250.0),
      (-12.04, -77.03, zona: 'Miraflores', precio: 180000.0)
    ),
    (
      Apartamento(12, true),
      (-12.08, -76.99, zona: 'San Isidro', precio: 120000.0)
    ),
    (
      Apartamento(2, false),
      (-12.12, -77.01, zona: 'Surquillo', precio: 45000.0)
    ),
    (
      // 👉 ESTE activará el descuento del reto
      Apartamento(8, false),
      (-12.10, -77.05, zona: 'Lince', precio: 90000.0)
    ),
  ];

  procesarCatalogo(listaPropiedades);
}
