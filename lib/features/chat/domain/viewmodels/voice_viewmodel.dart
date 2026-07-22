import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/services/voice_service.dart';
import '../../../../core/utils/base_viewmodel.dart';
import '../../../shared_media/data/repositories/media_repository.dart';

enum VoiceState {
  idle,
  recording,
  previewing,
  uploading,
  playing,
  paused,
}

class VoiceViewModel extends BaseViewModel {
  final VoiceService _voiceService = VoiceService();
  final MediaRepository _mediaRepository;
  StreamSubscription<int>? _recordingDurationSubscription;
  StreamSubscription<void>? _playerCompleteSubscription;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration>? _durationSubscription;

  VoiceViewModel({required MediaRepository mediaRepository})
      : _mediaRepository = mediaRepository {
    _recordingDurationSubscription = _voiceService.recordingDurationStream.listen((duration) {
      _recordingSeconds = duration;
      notifyListeners();
    });
    _playerCompleteSubscription = _voiceService.onPlayerComplete.listen((_) {
      _currentPlayingUrl = null;
      _playbackPosition = Duration.zero;
      _updateVoiceState(VoiceState.idle);
    });
    _positionSubscription = _voiceService.playbackPosition.listen((position) {
      _playbackPosition = position;
      notifyListeners();
    });
    _durationSubscription = _voiceService.onDurationChanged.listen((duration) {
      _playbackDuration = duration;
      notifyListeners();
    });
  }

  VoiceState _voiceState = VoiceState.idle;
  VoiceState get voiceState => _voiceState;

  int _recordingSeconds = 0;
  int get recordingSeconds => _recordingSeconds;

  String? _localRecordingPath;
  String? get localRecordingPath => _localRecordingPath;

  String? _currentPlayingUrl;
  String? get currentPlayingUrl => _currentPlayingUrl;

  Duration _playbackPosition = Duration.zero;
  Duration get playbackPosition => _playbackPosition;

  Duration _playbackDuration = Duration.zero;
  Duration get playbackDuration => _playbackDuration;

  // Expose raw stream so StreamBuilder in UI can subscribe for smooth ticks
  Stream<Duration> get positionStream => _voiceService.playbackPosition;

  void _updateVoiceState(VoiceState newState) {
    _voiceState = newState;
    notifyListeners();
  }

  Future<void> startRecording() async {
    try {
      await _voiceService.startRecording();
      _updateVoiceState(VoiceState.recording);
    } catch (e) {
      setError(e.toString());
    }
  }

  Future<void> stopRecording() async {
    final path = await _voiceService.stopRecording();
    _localRecordingPath = path;
    _updateVoiceState(VoiceState.previewing);
  }

  Future<void> cancelRecording() async {
    await _voiceService.cancelRecording();
    _localRecordingPath = null;
    _updateVoiceState(VoiceState.idle);
  }

  Future<void> startPlayback({String? url}) async {
    try {
      if (url != null && _currentPlayingUrl != url) {
        _playbackPosition = Duration.zero;
      }
      if (_localRecordingPath != null && url == null) {
        await _voiceService.playLocalRecording(_localRecordingPath!);
      } else if (url != null) {
        _currentPlayingUrl = url;
        await _voiceService.playVoice(url);
      }
      _updateVoiceState(VoiceState.playing);
    } catch (e) {
      setError(e.toString());
    }
  }

  Future<void> pausePlayback() async {
    await _voiceService.pauseVoice();
    _updateVoiceState(VoiceState.paused);
  }

  Future<void> stopPlayback() async {
    await _voiceService.stopPlayback();
    _currentPlayingUrl = null;
    _updateVoiceState(VoiceState.idle);
  }

  Future<String?> uploadRecording(String universityId) async {
    if (_localRecordingPath == null) return null;
    final extension = kIsWeb ? 'webm' : 'm4a';
    final file = XFile(
      _localRecordingPath!,
      name: 'voice_${DateTime.now().millisecondsSinceEpoch}.$extension',
    );
    setState(ViewState.busy);
    try {
      final metadata = await _mediaRepository.uploadVoiceNote(file, folder: 'chat_voice');
      return metadata?.url;
    } catch (e) {
      setError(e.toString());
      return null;
    } finally {
      setState(ViewState.idle);
    }
  }

  @override
  void dispose() {
    _recordingDurationSubscription?.cancel();
    _playerCompleteSubscription?.cancel();
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _voiceService.dispose();
    super.dispose();
  }
}
