import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/models.dart';

void main() {
  test('relationship models preserve canonical typed fields', () {
    const r = FoodFor(id: 'food', animalId: 'rabbit', foodId: 'carrot');
    expect(r.type, RelationshipType.foodFor);
    expect(r.animalId, 'rabbit');
  });
}
