import '../models/producto.dart';

class ProductosData {
  static final List<Producto> heladosFritos = [
    Producto(
      id: 'hf1',
      nombre: 'Helado Frito Clásico',
      categoria: 'Helados Fritos',
      precioBase: 8.50,
      sabores: ['Vainilla', 'Chocolate', 'Fresa', 'Lúcuma'],
      toppings: ['Granola', 'Chispas', 'Gomitas', 'Oreo', 'M&M'],
    ),
    Producto(
      id: 'hf2',
      nombre: 'Helado Frito Especial',
      categoria: 'Helados Fritos',
      precioBase: 10.00,
      sabores: ['Vainilla', 'Chocolate', 'Fresa', 'Piña'],
      toppings: ['Granola', 'Oreo', 'Galleta', 'Crema', 'Sirope'],
    ),
    Producto(
      id: 'hf3',
      nombre: 'Helado Frito Supreme',
      categoria: 'Helados Fritos',
      precioBase: 12.00,
      sabores: ['Chocolate', 'Lúcuma', 'Coco', 'Maracuyá'],
      toppings: ['Oreo', 'M&M', 'Granola', 'Crema', 'Sirope', 'Galleta'],
    ),
  ];

  static final List<Producto> frappes = [
    Producto(
      id: 'fr1',
      nombre: 'Frappé de Café',
      categoria: 'Frappes',
      precioBase: 9.00,
      sabores: ['Café Clásico', 'Mocaccino', 'Caramel'],
      toppings: ['Crema batida', 'Sirope de chocolate', 'Canela'],
    ),
    Producto(
      id: 'fr2',
      nombre: 'Frappé de Vainilla',
      categoria: 'Frappes',
      precioBase: 9.00,
      sabores: ['Vainilla', 'Fresa', 'Chocolate'],
      toppings: ['Crema batida', 'Sirope de fresa', 'Galleta triturada'],
    ),
    Producto(
      id: 'fr3',
      nombre: 'Frappé Especial de la Casa',
      categoria: 'Frappes',
      precioBase: 11.00,
      sabores: ['Mocaccino', 'Caramel', 'Fresa'],
      toppings: ['Crema batida', 'Sirope', 'Granola', 'Oreo'],
    ),
  ];

  static final List<Producto> milkshakes = [
    Producto(
      id: 'ms1',
      nombre: 'Milkshake de Chocolate',
      categoria: 'Milkshake',
      precioBase: 10.00,
      sabores: ['Chocolate', 'Chocolate Blanco', 'Chocolate Amargo'],
      toppings: ['Crema', 'Galleta', 'Sirope', 'Chispas'],
    ),
    Producto(
      id: 'ms2',
      nombre: 'Milkshake de Fresa',
      categoria: 'Milkshake',
      precioBase: 10.00,
      sabores: ['Fresa', 'Vainilla', 'Plátano'],
      toppings: ['Crema', 'Fresas', 'Sirope'],
    ),
    Producto(
      id: 'ms3',
      nombre: 'Milkshake Mega',
      categoria: 'Milkshake',
      precioBase: 13.00,
      sabores: ['Chocolate', 'Vainilla', 'Fresa', 'Plátano'],
      toppings: ['Crema', 'Galleta', 'Oreo', 'Sirope', 'Chispas'],
    ),
  ];

  static List<Producto> obtenerPorCategoria(String categoria) {
    switch (categoria) {
      case 'Helados Fritos':
        return heladosFritos;
      case 'Frappes':
        return frappes;
      case 'Milkshake':
        return milkshakes;
      default:
        return [];
    }
  }
}
