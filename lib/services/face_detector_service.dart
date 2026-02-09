import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceDetectorService {
  late FaceDetector _faceDetector;

  FaceDetectorService() {
    // Configuramos o detector para ser bem detalhado (Landmarks)
    // Isso é essencial para calcular o EAR e o MAR do seu TCC
    final options = FaceDetectorOptions(
      enableLandmarks: true, // Ativa os pontos do rosto
      enableClassification: true, // Ativa a detecção de "olho aberto/fechado" automática
      performanceMode: FaceDetectorMode.accurate, // Foca na precisão
    );
    _faceDetector = FaceDetector(options: options);
  }

  // Função que recebe a imagem da câmera e retorna as faces detectadas
  Future<List<Face>> detectFaces(InputImage inputImage) async {
    return await _faceDetector.processImage(inputImage);
  }

  // Importante fechar o serviço para não travar o celular (Gerenciamento de Memória)
  void stop() {
    _faceDetector.close();
  }
}