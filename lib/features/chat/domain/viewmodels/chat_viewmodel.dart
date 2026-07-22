import 'package:flutter/material.dart';
import '../../models/message_model.dart';
import '../../data/repositories/chat_repository.dart';

class ChatViewModel extends ChangeNotifier {
  final ChatRepository _repository = ChatRepository();

  bool _isSending = false;
  bool get isSending => _isSending;

  String? get currentUserId => _repository.currentUserId;

  Stream<List<MessageModel>> getMessagesStream(String universityId) {
    return _repository.getMessagesStream(universityId);
  }

  Future<void> joinCommunity(String universityId) async {
    try {
      await _repository.joinCommunity(universityId);
    } catch (e) {
      debugPrint('Error joining community: $e');
    }
  }

  Future<void> sendMessage(String universityId, String message) async {
    if (message.trim().isEmpty || _isSending) return;
    _isSending = true;
    notifyListeners();
    try {
      await _repository.sendMessage(universityId, message);
    } catch (e) {
      debugPrint('Error sending message: $e');
      rethrow;
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }

  Future<void> sendImageMessage(String universityId, String mediaUrl, {String? caption}) async {
    if (_isSending) return;
    _isSending = true;
    notifyListeners();
    try {
      await _repository.sendImageMessage(universityId, mediaUrl, caption: caption);
    } catch (e) {
      debugPrint('Error sending image: $e');
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }

  Future<void> sendVoiceMessage(String universityId, String voiceUrl, int duration) async {
    if (_isSending) return;
    _isSending = true;
    notifyListeners();
    try {
      await _repository.sendVoiceMessage(universityId, voiceUrl, duration);
    } catch (e) {
      debugPrint('Error sending voice: $e');
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }
}
