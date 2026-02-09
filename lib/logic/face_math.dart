import 'dart:math';
// ignore: unused_import
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceMath {
  // Cálculo do EAR (Eye Aspect Ratio)
  // Recebe os pontos do olho e retorna um valor de abertura
  double calculateEAR(List<Point<int>> eyePoints) {
    // Distâncias verticais
    double v1 = _dist(eyePoints[1], eyePoints[5]);
    double v2 = _dist(eyePoints[2], eyePoints[4]);
    // Distância horizontal
    double h = _dist(eyePoints[0], eyePoints[3]);

    return (v1 + v2) / (2.0 * h);
  }

  // Cálculo do MAR (Mouth Aspect Ratio) para Bocejo
  double calculateMAR(List<Point<int>> mouthPoints) {
    double v = _dist(mouthPoints[2], mouthPoints[10]); // Distância vertical boca
    double h = _dist(mouthPoints[0], mouthPoints[6]);  // Distância horizontal boca
    return v / h;
  }

  double _dist(Point<int> p1, Point<int> p2) {
    return sqrt(pow(p1.x - p2.x, 2) + pow(p1.y - p2.y, 2));
  }
}