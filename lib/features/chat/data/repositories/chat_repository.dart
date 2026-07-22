import '../../models/message_model.dart';
import '../services/chat_service.dart';

class ChatRepository {
  final ChatService _service = ChatService();

  String? get currentUserId => _service.currentUserId;

  Stream<List<MessageModel>> getMessagesStream(String universityId) {
    return _service.getMessagesStream(universityId);
  }

  Future<void> sendMessage(String universityId, String message) {
    return _service.sendMessage(universityId, message);
  }

  Future<void> sendImageMessage(String universityId, String mediaUrl, {String? caption}) {
    return _service.sendImageMessage(universityId, mediaUrl, caption: caption);
  }

  Future<void> sendVoiceMessage(String universityId, String voiceUrl, int duration) {
    return _service.sendVoiceMessage(universityId, voiceUrl, duration);
  }

  Future<void> joinCommunity(String universityId) {
    return _service.joinCommunity(universityId);
  }
}
