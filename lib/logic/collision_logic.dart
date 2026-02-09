import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';

class CollisionLogic {
  // Limiar de 8G 
  static const double thresholdG = 8.0 * 9.81; 

  void monitorImpact(Function onCollisionDetected) {
    
    accelerometerEventStream() .listen((AccelerometerEvent event) {
      
      // Cálculo da Magnitude do Vetor 
      // Fórmula: √(x² + y² + z²)
      double acceleration = sqrt(
        pow(event.x, 2) + pow(event.y, 2) + pow(event.z, 2)
      );

      // Verificação de Impacto
      if (acceleration > thresholdG) {
        onCollisionDetected();
      }
    });
  }
}