import 'package:cloud_firestore/cloud_firestore.dart';

class SeedData {
  static Future<void> seedMenuItems() async {
    final db = FirebaseFirestore.instance;
    final collection = db.collection('menu_items');

    // Verificar si ya hay datos para no duplicar
    final existing = await collection.limit(1).get();
    if (existing.docs.isNotEmpty) {
      print('Ya existen datos en menu_items, seed cancelado.');
      return;
    }

    final items = [ 
      {'name': 'Ceviche de pescado', 'description': 'Pescado fresco marinado en limón con cilantro', 'price': 4500, 'category': 'Platillos', 'subcategory': 'Entradas', 'isFavorite': false},
      {'name': 'Patacones con natilla', 'description': 'Plátano verde frito con natilla y salsa rosada', 'price': 3500, 'category': 'Platillos', 'subcategory': 'Entradas', 'isFavorite': false},
      {'name': 'Casado con pollo', 'description': 'Arroz, frijoles, ensalada y pollo asado', 'price': 5500, 'category': 'Platillos', 'subcategory': 'Platillos fuertes', 'isFavorite': false},
      {'name': 'Gallo Pinto', 'description': 'Arroz y frijoles salteados con huevo y natilla', 'price': 3500, 'category': 'Platillos', 'subcategory': 'Platillos fuertes', 'isFavorite': false},
      {'name': 'Sopa negra', 'description': 'Frijoles negros con huevo pochado y cilantro', 'price': 4000, 'category': 'Platillos', 'subcategory': 'Platillos fuertes', 'isFavorite': false},
      {'name': 'Ensalada César', 'description': 'Lechuga romana, crutones, parmesano y aderezo césar', 'price': 4000, 'category': 'Platillos', 'subcategory': 'Ensaladas', 'isFavorite': false},
      {'name': 'Ensalada tropical', 'description': 'Mango, palmito, aguacate y vinagreta de maracuyá', 'price': 4500, 'category': 'Platillos', 'subcategory': 'Ensaladas', 'isFavorite': false},
      {'name': 'Refresco de cas', 'description': 'Fruta natural de cas con agua y azúcar', 'price': 1800, 'category': 'Bebidas', 'subcategory': 'Naturales', 'isFavorite': false},
      {'name': 'Agua de pipa', 'description': 'Agua fresca de coco natural', 'price': 2000, 'category': 'Bebidas', 'subcategory': 'Naturales', 'isFavorite': false},
      {'name': 'Coca-Cola', 'description': 'Lata 350ml bien fría', 'price': 1200, 'category': 'Bebidas', 'subcategory': 'Gaseosas', 'isFavorite': false},
      {'name': 'Sprite', 'description': 'Lata 350ml bien fría', 'price': 1200, 'category': 'Bebidas', 'subcategory': 'Gaseosas', 'isFavorite': false},
      {'name': 'Batido de fresa', 'description': 'Fresa fresca con leche y helado de vainilla', 'price': 2500, 'category': 'Bebidas', 'subcategory': 'Batidos', 'isFavorite': false},
      {'name': 'Batido de mango', 'description': 'Mango maduro con leche y un toque de canela', 'price': 2500, 'category': 'Bebidas', 'subcategory': 'Batidos', 'isFavorite': false},
      {'name': 'Vino tinto Copa', 'description': 'Copa de vino tinto reserva chileno', 'price': 4500, 'category': 'Bebidas', 'subcategory': 'Vinos', 'isFavorite': false},
      {'name': 'Vino blanco Copa', 'description': 'Copa de vino blanco seco importado', 'price': 4500, 'category': 'Bebidas', 'subcategory': 'Vinos', 'isFavorite': false},
      {'name': 'Tres leches', 'description': 'Bizcocho bañado en tres tipos de leche', 'price': 2500, 'category': 'Postres', 'subcategory': 'Postres dulces', 'isFavorite': false},
      {'name': 'Arroz con leche', 'description': 'Postre tradicional costarricense con canela', 'price': 2000, 'category': 'Postres', 'subcategory': 'Postres dulces', 'isFavorite': false},
      {'name': 'Flan de caramelo', 'description': 'Flan casero con salsa de caramelo', 'price': 2200, 'category': 'Postres', 'subcategory': 'Postres dulces', 'isFavorite': false},
      {'name': 'Elote loco', 'description': 'Elote en vaso con mayonesa, queso y chile dulce', 'price': 2000, 'category': 'Postres', 'subcategory': 'Postres salados', 'isFavorite': false},
      {'name': 'Chifle con queso', 'description': 'Plátano maduro frito con queso blanco derretido', 'price': 1800, 'category': 'Postres', 'subcategory': 'Postres salados', 'isFavorite': false},
    ];

    final batch = db.batch();
    for (final item in items) {
      final docRef = collection.doc();
      batch.set(docRef, item);
    }

    await batch.commit();
    print('20 ítems subidos exitosamente a Firestore.');
  }
}