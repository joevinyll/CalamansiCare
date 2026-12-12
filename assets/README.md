# CalamansiCare model assets

- `model.tflite` is the bundled 10-class TensorFlow Lite model.
- `labels_10class_retry.txt` is the authoritative output-index order and is loaded by the inference service.

The model input is a `[1, 320, 320, 3]` Float32 RGB tensor. The app decodes RGB, resizes with bilinear interpolation, and passes raw 0–255 pixel values. The model includes MobileNetV2 preprocessing internally, so the app must not scale or normalize the pixels again.

The labels file order is Anthracnose, Brown Spot, Citrus Canker, Citrus Scab, HLB (Greening), Healthy Fruit, Healthy Leaf, Melanose, Others, Sooty Mold. The classifier validates this order and checks that the model output count matches the label count. `Others` and predictions below 80% are rejected and are not saved as disease diagnoses.
