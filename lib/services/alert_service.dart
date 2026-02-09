import 'package:audioplayers/audioplayers.dart' show AssetSource, AudioPlayer;

class AlertService {
  // Instância do player de áudio
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Função para tocar o alerta de 52Hz (ALERT.mp3)
  Future<void> playAlert() async {
    try {
      // Definimos o arquivo que está na pasta assets
      await _audioPlayer.play(AssetSource('ALERT.mp3'));
      
      // Para o seu TCC: O som de 52Hz ajuda a manter o motorista em estado de alerta beta
      print("Alerta sonoro de 52Hz iniciado.");
    } catch (e) {
      print("Erro ao tocar o áudio: $e");
    }
  }

  // Função para parar o som (caso o motorista confirme que está bem)
  Future<void> stopAlert() async {
    await _audioPlayer.stop();
  }
}