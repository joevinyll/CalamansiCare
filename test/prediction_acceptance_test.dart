import 'package:calamansi_care/disease_classifier.dart';
import 'package:calamansi_care/main.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled label file preserves the model output order', () async {
    final labels = (await rootBundle.loadString(
      'assets/labels_10class_retry.txt',
    ))
        .split(RegExp(r'\r?\n'))
        .map((label) => label.trim())
        .where((label) => label.isNotEmpty)
        .toList();

    expect(labels, const [
      'Anthracnose',
      'Brown Spot',
      'Citrus Canker',
      'Citrus Scab',
      'HLB (Greening)',
      'Healthy Fruit',
      'Healthy Leaf',
      'Melanose',
      'Others',
      'Sooty Mold',
    ]);
  });

  test('accepts a supported disease at the 80 percent threshold', () {
    const prediction =
        DiseasePrediction(label: 'Citrus Scab', confidence: 0.80);
    expect(isAcceptedDiseasePrediction(prediction), isTrue);
  });

  test('rejects Others even when its score exceeds the threshold', () {
    const prediction = DiseasePrediction(label: 'Others', confidence: 0.97);
    expect(isAcceptedDiseasePrediction(prediction), isFalse);
    expect(
        predictionRejectionMessage(prediction), unsupportedImageWarningMessage);
    expect(
        predictionRejectionMessage(prediction), lowConfidenceRejectionMessage);
  });

  test('rejects supported disease predictions below 80 percent', () {
    const prediction = DiseasePrediction(label: 'Brown Spot', confidence: 0.79);
    expect(isAcceptedDiseasePrediction(prediction), isFalse);
    expect(
        predictionRejectionMessage(prediction), lowConfidenceRejectionMessage);
  });
}
