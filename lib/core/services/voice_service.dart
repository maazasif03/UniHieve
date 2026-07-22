import 'dart:async';
import 'dart:io';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class VoiceService {
  final AudioRecorder _record = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _tempRecordingPath;
  int _recordingDuration = 0;
  Timer? _recordingTimer;

  bool _isRecording = false;
  bool get isRecording => _isRecording;
  bool get isPlaying => _audioPlayer.state == PlayerState.playing;
  int get recordingDuration => _recordingDuration;
  String? get tempRecordingPath => _tempRecordingPath;

  final StreamController<int> _recordingDurationController = StreamController<int>.broadcast();
  Stream<int> get recordingDurationStream => _recordingDurationController.stream;

  // Start recording voice
  Future<void> startRecording() async {
    // Check and request permissions first
    final hasPermission = await _record.hasPermission();
    if (!hasPermission) {
      throw Exception('Recording permission not granted');
    }

    // Get temp directory to store recording
    if (kIsWeb) {
      _tempRecordingPath = '';
    } else {
      final directory = await getTemporaryDirectory();
      _tempRecordingPath = '${directory.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    }

    // Start timer for duration
    _recordingDuration = 0;
    _recordingDurationController.add(_recordingDuration);
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _recordingDuration++;
      _recordingDurationController.add(_recordingDuration);
    });

    // Start recording
    if (kIsWeb) {
      await _record.start(
        const RecordConfig(
          encoder: AudioEncoder.opus, // Web supports Opus (WebM), AAC results in silent tracks
          sampleRate: 44100,
          bitRate: 128000,
          numChannels: 1,
        ),
        path: '', // Required parameter, empty string works for web Blob URLs
      );
    } else {
      await _record.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          sampleRate: 44100,
          bitRate: 128000,
          numChannels: 1,
        ),
        path: _tempRecordingPath!,
      );
    }
    _isRecording = true;
  }

  // Stop recording and return path to file
  Future<String?> stopRecording() async {
    _recordingTimer?.cancel();
    final path = await _record.stop();
    _isRecording = false;
    return path;
  }

  // Cancel recording (deletes temp file)
  Future<void> cancelRecording() async {
    _recordingTimer?.cancel();
    await _record.stop();
    _isRecording = false;
    if (_tempRecordingPath != null && _tempRecordingPath!.isNotEmpty && !kIsWeb) {
      final file = File(_tempRecordingPath!);
      if (await file.exists()) {
        await file.delete();
      }
    }
    _tempRecordingPath = null;
    _recordingDuration = 0;
    _recordingDurationController.add(0);
  }

  // Play audio from URL (Cloudinary)
  Future<void> playVoice(String url) async {
    try {
      print("UniHieve Debug: Attempting to play URL: $url");
      await _audioPlayer.stop();
      await _audioPlayer.play(UrlSource(url));
    } catch (e) {
      print("UniHieve Debug: Audio play error: $e");
      rethrow;
    }
  }

  // Play local recording (preview)
  Future<void> playLocalRecording(String path) async {
    if (kIsWeb) {
      await _audioPlayer.play(UrlSource(path));
    } else {
      await _audioPlayer.play(DeviceFileSource(path));
    }
  }

  // Pause playback
  Future<void> pauseVoice() async {
    await _audioPlayer.pause();
  }

  // Resume playback
  Future<void> resumeVoice() async {
    await _audioPlayer.resume();
  }

  // Stop playback
  Future<void> stopPlayback() async {
    await _audioPlayer.stop();
  }

  // Get current playback position
  Stream<Duration> get playbackPosition => _audioPlayer.onPositionChanged;

  // Stream when player duration changes
  Stream<Duration> get onDurationChanged => _audioPlayer.onDurationChanged;

  // Stream when player completes playing
  Stream<void> get onPlayerComplete => _audioPlayer.onPlayerComplete;

  // Get playback duration
  Future<Duration?> get playbackDuration => _audioPlayer.getDuration();

  // Cleanup resources
  void dispose() {
    _recordingTimer?.cancel();
    _recordingDurationController.close();
    _record.dispose();
    _audioPlayer.dispose();
  }
}
