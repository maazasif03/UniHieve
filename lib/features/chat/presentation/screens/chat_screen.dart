import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/base_viewmodel.dart';
import '../../../../core/services/cloudinary_service.dart';
import '../../../../core/services/voice_service.dart';
import '../../../shared_media/domain/viewmodels/media_viewmodel.dart';
import '../../../shared_media/data/repositories/media_repository.dart';
import '../../domain/viewmodels/chat_viewmodel.dart';
import '../../domain/viewmodels/voice_viewmodel.dart';
import '../../models/message_model.dart';

class ChatScreen extends StatelessWidget {
  final String universityId;
  final String universityName;
  final int memberCount;

  const ChatScreen({
    super.key,
    required this.universityId,
    required this.universityName,
    required this.memberCount,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ChatViewModel()..joinCommunity(universityId),
        ),
        ChangeNotifierProvider(
          create: (_) => MediaViewModel(
            mediaRepository: MediaRepository(
              cloudinaryService: CloudinaryService(),
            ),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => VoiceViewModel(
            mediaRepository: MediaRepository(
              cloudinaryService: CloudinaryService(),
            ),
          ),
        ),
      ],
      child: _ChatContent(
        universityId: universityId,
        universityName: universityName,
        memberCount: memberCount,
      ),
    );
  }
}

class _ChatContent extends StatefulWidget {
  final String universityId;
  final String universityName;
  final int memberCount;

  const _ChatContent({
    required this.universityId,
    required this.universityName,
    required this.memberCount,
  });

  @override
  State<_ChatContent> createState() => _ChatContentState();
}

class _ChatContentState extends State<_ChatContent> {
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _captionController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();

  bool _showAttachmentMenu = false;
  bool _showImagePreview = false;
  bool _showVoicePreview = false;

  static const Color _bgColor = Color(0xFFF5F5F5);
  static const Color _appBarColor = Color(0xFF2C2C2C);
  static const Color _sentBubble = Color(0xFF656AF3);
  static const Color _receivedBubble = Colors.white;
  static const Color _senderNameColor = Color(0xFF8B8B8B);
  static const Color _receivedTextColor = Color(0xFF656AF3);
  static const Color _timestampColor = Color(0xFFB0B0B0);

  @override
  void initState() {
    super.initState();
    _messageController.addListener(() {
      setState(() {}); // Rebuild UI when text changes to update button
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _captionController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage(ChatViewModel viewModel) async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    _messageController.clear();
    
    try {
      await viewModel.sendMessage(widget.universityId, text);
      _scrollToBottom();
    } catch (e) {
      if (mounted) {
        final errorMessage = e.toString().replaceAll('Exception: ', '');
        final isBlocked = errorMessage.toLowerCase().contains('blocked') || 
                          errorMessage.toLowerCase().contains('guidelines') || 
                          errorMessage.toLowerCase().contains('violation') ||
                          errorMessage.toLowerCase().contains('insult') ||
                          errorMessage.toLowerCase().contains('profanity') ||
                          errorMessage.toLowerCase().contains('harass');
        
        showDialog(
          context: context,
          builder: (ctx) {
            final isDark = Theme.of(ctx).brightness == Brightness.dark;
            return Dialog(
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: Container(
                padding: EdgeInsets.all(context.r(24)),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                  borderRadius: BorderRadius.circular(context.r(28)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: context.r(24),
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.all(context.r(16)),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isBlocked ? Icons.shield_rounded : Icons.error_outline_rounded,
                        color: Colors.redAccent,
                        size: context.r(36),
                      ),
                    ),
                    SizedBox(height: context.h(20)),
                    Text(
                      isBlocked ? 'Message Blocked' : 'Action Failed',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: context.sp(20),
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    SizedBox(height: context.h(12)),
                    Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black54, 
                        fontSize: context.sp(14),
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: context.h(24)),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF656AF3),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: context.h(14)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(context.r(16)),
                          ),
                        ),
                        child: Text(
                          'I Understand',
                          style: TextStyle(
                            fontSize: context.sp(15),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }
    }
  }

  Future<void> _pickImage({bool isPoster = false}) async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      if (!mounted) return;
      final mediaViewModel = context.read<MediaViewModel>();
      mediaViewModel.selectFile(pickedFile);
      setState(() {
        _showAttachmentMenu = false;
        _showImagePreview = true;
      });
    }
  }

  Future<void> _sendImageMessage() async {
    final mediaViewModel = context.read<MediaViewModel>();
    final chatViewModel = context.read<ChatViewModel>();
    final file = mediaViewModel.selectedFile;

    if (file == null) return;

    final metadata = await mediaViewModel.uploadImage(file);
    if (metadata != null) {
      await chatViewModel.sendImageMessage(
        widget.universityId,
        metadata.url,
        caption: _captionController.text.trim().isEmpty ? null : _captionController.text.trim(),
      );
      if (mounted) {
        setState(() {
          _showImagePreview = false;
          _captionController.clear();
          _previewBytes = null;
        });
        mediaViewModel.clearSelection();
        _scrollToBottom();
      }
    }
  }

  Future<void> _sendVoiceMessage() async {
    final voiceViewModel = context.read<VoiceViewModel>();
    final chatViewModel = context.read<ChatViewModel>();

    final voiceUrl = await voiceViewModel.uploadRecording(widget.universityId);
    if (voiceUrl != null) {
      await chatViewModel.sendVoiceMessage(
        widget.universityId,
        voiceUrl,
        voiceViewModel.recordingSeconds,
      );
      if (mounted) {
        setState(() {
          _showVoicePreview = false;
        });
        await voiceViewModel.cancelRecording();
        _scrollToBottom();
      }
    }
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  String _formatDuration(int seconds) {
    final min = (seconds ~/ 60).toString().padLeft(2, '0');
    final sec = (seconds % 60).toString().padLeft(2, '0');
    return '$min:$sec';
  }

  String _getInitial(String name) {
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  @override
  Widget build(BuildContext context) {
    final mediaViewModel = context.watch<MediaViewModel>();
    final voiceViewModel = context.watch<VoiceViewModel>();

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: _showImagePreview || _showVoicePreview
          ? _buildPreviewAppBar()
          : _buildChatAppBar(),
      body: _showImagePreview
          ? _buildImagePreview(mediaViewModel)
          : _showVoicePreview
              ? _buildVoicePreview(voiceViewModel)
              : _buildChatContent(voiceViewModel),
    );
  }

  PreferredSizeWidget _buildChatAppBar() {
    return AppBar(
      backgroundColor: _appBarColor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Container(
            width: context.r(38),
            height: context.r(38),
            decoration: BoxDecoration(
              color: const Color(0xFF656AF3),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                _getInitial(widget.universityName),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: context.sp(16),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: context.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.universityName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: context.sp(16),
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    Container(
                      width: context.r(7),
                      height: context.r(7),
                      decoration: const BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: context.w(5)),
                    Text(
                      '${widget.memberCount} online',
                      style: TextStyle(
                        color: const Color(0xFF10B981),
                        fontSize: context.sp(12),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  PreferredSizeWidget _buildPreviewAppBar() {
    final mediaViewModel = context.read<MediaViewModel>();
    final voiceViewModel = context.read<VoiceViewModel>();
    return AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: () async {
          if (_showVoicePreview) {
            await voiceViewModel.cancelRecording();
          } else {
            mediaViewModel.clearSelection();
          }
          if (mounted) {
            setState(() {
              _showImagePreview = false;
              _showVoicePreview = false;
              _captionController.clear();
              _previewBytes = null;
            });
          }
        },
      ),
      title: Text(
        _showVoicePreview ? 'Voice Preview' : 'Preview',
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  Future<Uint8List>? _previewBytes;

  Widget _buildImagePreview(MediaViewModel mediaViewModel) {
    _previewBytes ??= mediaViewModel.selectedFile!.readAsBytes();
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.black,
            child: Center(
              child: FutureBuilder<Uint8List>(
                future: _previewBytes,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator(color: Color(0xFF656AF3));
                  } else if (snapshot.hasError) {
                    return const Icon(Icons.error_outline, color: Colors.white, size: 64);
                  } else {
                    return Image.memory(
                      snapshot.data!,
                      fit: BoxFit.contain,
                    );
                  }
                },
              ),
            ),
          ),
        ),
        Container(
          color: Colors.white,
          padding: EdgeInsets.all(context.r(16)),
          child: SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _captionController,
                    decoration: InputDecoration(
                      hintText: 'Add a caption...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(context.r(24)),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: context.w(16),
                        vertical: context.h(10),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: context.w(12)),
                GestureDetector(
                  onTap: mediaViewModel.state == ViewState.busy ? null : _sendImageMessage,
                  child: Container(
                    width: context.r(48),
                    height: context.r(48),
                    decoration: BoxDecoration(
                      color: const Color(0xFF656AF3),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF656AF3).withOpacity(0.35),
                          blurRadius: context.r(12),
                          offset: Offset(0, context.r(4)),
                        ),
                      ],
                    ),
                    child: mediaViewModel.isBusy
                        ? Padding(
                            padding: EdgeInsets.all(context.r(14)),
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: context.r(22),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVoicePreview(VoiceViewModel voiceViewModel) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.black,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    voiceViewModel.voiceState == VoiceState.playing
                        ? Icons.pause
                        : Icons.play_arrow,
                    size: context.r(80),
                    color: Colors.white,
                  ),
                  SizedBox(height: context.h(20)),
                  Text(
                    _formatDuration(voiceViewModel.recordingSeconds),
                    style: TextStyle(color: Colors.white, fontSize: context.sp(32)),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          color: Colors.white,
          padding: EdgeInsets.all(context.r(16)),
          child: SafeArea(
            child: Row(
              children: [
                // Play button
                GestureDetector(
                  onTap: () {
                    if (voiceViewModel.voiceState == VoiceState.playing) {
                      voiceViewModel.pausePlayback();
                    } else {
                      voiceViewModel.startPlayback();
                    }
                  },
                  child: Container(
                    width: context.r(48),
                    height: context.r(48),
                    decoration: BoxDecoration(
                      color: const Color(0xFF656AF3),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      voiceViewModel.voiceState == VoiceState.playing
                          ? Icons.pause
                          : Icons.play_arrow,
                      color: Colors.white,
                      size: context.r(24),
                    ),
                  ),
                ),
                SizedBox(width: context.w(12)),
                // Delete button
                GestureDetector(
                  onTap: () async {
                    await voiceViewModel.cancelRecording();
                    if (mounted) {
                      setState(() {
                        _showVoicePreview = false;
                      });
                    }
                  },
                  child: Container(
                    width: context.r(48),
                    height: context.r(48),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: context.r(24),
                    ),
                  ),
                ),
                SizedBox(width: context.w(12)),
                // Send button
                Expanded(
                  child: GestureDetector(
                    onTap: voiceViewModel.isBusy ? null : _sendVoiceMessage,
                    child: Container(
                      width: double.infinity,
                      height: context.r(48),
                      decoration: BoxDecoration(
                        color: const Color(0xFF656AF3),
                        borderRadius: BorderRadius.circular(context.r(24)),
                      ),
                      child: voiceViewModel.isBusy
                      ? Padding(
                          padding: EdgeInsets.all(context.r(14)),
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                          size: context.r(22),
                        ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChatContent(VoiceViewModel voiceViewModel) {
    final viewModel = context.watch<ChatViewModel>();

    return Column(
      children: [
        if (voiceViewModel.voiceState == VoiceState.recording)
          Container(
            height: context.h(100),
            color: Colors.red.withOpacity(0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.mic, color: Colors.red, size: context.r(48)),
                Text(
                  _formatDuration(voiceViewModel.recordingSeconds),
                  style: TextStyle(
                    fontSize: context.sp(24),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    await voiceViewModel.stopRecording();
                    if (mounted) {
                      setState(() {
                        _showVoicePreview = true;
                      });
                    }
                  },
                  child: Container(
                    width: context.r(48),
                    height: context.r(48),
                    decoration: BoxDecoration(
                      color: const Color(0xFF656AF3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.stop, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: Stack(
            children: [
              StreamBuilder<List<MessageModel>>(
                stream: viewModel.getMessagesStream(widget.universityId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: Color(0xFF656AF3)),
                    );
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Error loading messages',
                        style: TextStyle(color: Colors.redAccent, fontSize: context.sp(14)),
                      ),
                    );
                  }

                  final messages = snapshot.data ?? [];

                  if (messages.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline, color: Colors.grey.shade400, size: context.r(64)),
                          SizedBox(height: context.h(16)),
                          Text(
                            'No messages yet.\nBe the first to say hello!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey.shade500, fontSize: context.sp(15)),
                          ),
                        ],
                      ),
                    );
                  }

                  _scrollToBottom();

                  return ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(16),
                      vertical: context.h(16),
                    ),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      final isMe = msg.senderId == viewModel.currentUserId;

                      // Show sender name only if it's a new sender
                      final showSenderName = !isMe &&
                          (index == 0 || messages[index - 1].senderId != msg.senderId);

                      return _buildMessageBubble(context, msg, isMe, showSenderName, voiceViewModel);
                    },
                  );
                },
              ),
              if (_showAttachmentMenu)
                Positioned(
                  bottom: context.h(80),
                  left: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showAttachmentMenu = false;
                      });
                    },
                    child: Container(
                      color: Colors.black.withOpacity(0.5),
                      height: MediaQuery.of(context).size.height,
                    ),
                  ),
                ),
              if (_showAttachmentMenu)
                Positioned(
                  bottom: context.h(80),
                  left: context.w(16),
                  right: context.w(16),
                  child: Container(
                    padding: EdgeInsets.all(context.r(16)),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(context.r(16)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: context.r(20),
                          offset: Offset(0, context.r(10)),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildAttachmentOption(
                          icon: Icons.photo_library,
                          label: 'Gallery',
                          onTap: () => _pickImage(isPoster: false),
                        ),
                        SizedBox(height: context.h(12)),
                        _buildAttachmentOption(
                          icon: Icons.local_post_office,
                          label: 'Poster',
                          onTap: () => _pickImage(isPoster: true),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        _buildInputBar(context, viewModel, voiceViewModel),
      ],
    );
  }

  Widget _buildAttachmentOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: context.r(48),
            height: context.r(48),
            decoration: BoxDecoration(
              color: const Color(0xFF656AF3).withOpacity(0.1),
              borderRadius: BorderRadius.circular(context.r(12)),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF656AF3),
              size: context.r(24),
            ),
          ),
          SizedBox(width: context.w(12)),
          Text(
            label,
            style: TextStyle(
              fontSize: context.sp(16),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
    BuildContext context,
    MessageModel msg,
    bool isMe,
    bool showSenderName,
    VoiceViewModel voiceViewModel,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.h(8)),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (showSenderName)
            Padding(
              padding: EdgeInsets.only(left: context.w(4), bottom: context.h(4)),
              child: Text(
                msg.senderName,
                style: TextStyle(
                  color: _senderNameColor,
                  fontSize: context.sp(12),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          Row(
            mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isMe) ...[
                Container(
                  width: context.r(32),
                  height: context.r(32),
                  margin: EdgeInsets.only(right: context.w(8)),
                  decoration: BoxDecoration(
                    color: const Color(0xFF656AF3).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      _getInitial(msg.senderName),
                      style: TextStyle(
                        color: const Color(0xFF656AF3),
                        fontSize: context.sp(12),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
              Flexible(
                child: Container(
                  constraints: BoxConstraints(maxWidth: context.w(260)),
                  decoration: BoxDecoration(
                    color: isMe ? _sentBubble : _receivedBubble,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(context.r(18)),
                      topRight: Radius.circular(context.r(18)),
                      bottomLeft: isMe ? Radius.circular(context.r(18)) : Radius.circular(context.r(4)),
                      bottomRight: isMe ? Radius.circular(context.r(4)) : Radius.circular(context.r(18)),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: context.r(8),
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (msg.type == 'image' && msg.mediaUrl != null)
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(context.r(18)),
                            topRight: Radius.circular(context.r(18)),
                            bottomLeft: isMe
                                ? Radius.circular(context.r(18))
                                : Radius.circular(context.r(4)),
                            bottomRight: isMe
                                ? Radius.circular(context.r(4))
                                : Radius.circular(context.r(18)),
                          ),
                          child: Image.network(
                            msg.mediaUrl!,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                height: context.h(200),
                                color: Colors.grey.shade300,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF656AF3),
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: context.h(200),
                                color: Colors.grey.shade300,
                                child: Icon(
                                  Icons.broken_image,
                                  color: Colors.grey.shade600,
                                ),
                              );
                            },
                          ),
                        ),
                      if (msg.type == 'voice' && msg.voiceUrl != null)
                        _buildVoiceBubble(context, msg, isMe, voiceViewModel),
                      if (msg.message.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.w(16),
                            vertical: context.h(12),
                          ),
                          child: Text(
                            msg.message,
                            style: TextStyle(
                              color: isMe ? Colors.white : _receivedTextColor,
                              fontSize: context.sp(14),
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              top: context.h(4),
              left: isMe ? 0 : context.w(40),
              right: context.w(4),
            ),
            child: Text(
              _formatTime(msg.timestamp),
              style: TextStyle(
                color: _timestampColor,
                fontSize: context.sp(11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(BuildContext context, ChatViewModel viewModel, VoiceViewModel voiceViewModel) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: context.w(16),
        vertical: context.h(12),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  _showAttachmentMenu = !_showAttachmentMenu;
                });
              },
              child: Icon(
                _showAttachmentMenu
                    ? Icons.close
                    : Icons.attach_file_outlined,
                color: _showAttachmentMenu ? const Color(0xFF656AF3) : Colors.grey.shade500,
                size: context.r(24),
              ),
            ),
            SizedBox(width: context.w(12)),
            Expanded(
              child: Container(
                height: context.h(48),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(context.r(24)),
                ),
                child: TextField(
                  controller: _messageController,
                  style: TextStyle(
                    color: const Color(0xFF2C2C2C),
                    fontSize: context.sp(14),
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _sendMessage(viewModel),
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: context.sp(14),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: context.w(20),
                      vertical: 0,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: context.w(12)),
            Icon(
              Icons.emoji_emotions_outlined,
              color: Colors.grey.shade500,
              size: context.r(24),
            ),
            SizedBox(width: context.w(12)),
            if (_messageController.text.trim().isEmpty)
              GestureDetector(
                onLongPressStart: (_) async {
                  await voiceViewModel.startRecording();
                },
                onLongPressEnd: (_) async {
                  await voiceViewModel.stopRecording();
                  if (voiceViewModel.recordingSeconds > 0 && mounted) {
                    setState(() {
                      _showVoicePreview = true;
                    });
                  } else if (mounted) {
                    await voiceViewModel.cancelRecording();
                  }
                },
                child: Container(
                  width: context.r(48),
                  height: context.r(48),
                  decoration: BoxDecoration(
                    color: const Color(0xFF656AF3),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF656AF3).withOpacity(0.35),
                        blurRadius: context.r(12),
                        offset: Offset(0, context.r(4)),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.mic,
                    color: Colors.white,
                    size: context.r(22),
                  ),
                ),
              )
            else
              GestureDetector(
                onTap: () => _sendMessage(viewModel),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: context.r(48),
                  height: context.r(48),
                  decoration: BoxDecoration(
                    color: const Color(0xFF656AF3),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF656AF3).withOpacity(0.35),
                        blurRadius: context.r(12),
                        offset: Offset(0, context.r(4)),
                      ),
                    ],
                  ),
                  child: viewModel.isSending
                      ? Padding(
                          padding: EdgeInsets.all(context.r(14)),
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                          size: context.r(22),
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── Voice bubble ─────────────────────────────────────────────────────────
  Widget _buildVoiceBubble(
    BuildContext context,
    dynamic msg,
    bool isMe,
    VoiceViewModel voiceViewModel,
  ) {
    final isThisPlaying = voiceViewModel.currentPlayingUrl == msg.voiceUrl &&
        voiceViewModel.voiceState == VoiceState.playing;
    final isThisActive = voiceViewModel.currentPlayingUrl == msg.voiceUrl;

    final Color activeColor = isMe ? Colors.white : const Color(0xFF656AF3);
    final Color trackBg = activeColor.withOpacity(0.3);
    final int totalMs = (msg.duration ?? 1) * 1000;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(4),
        vertical: context.h(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Play / Pause button
          GestureDetector(
            onTap: () {
              if (isThisPlaying) {
                voiceViewModel.pausePlayback();
              } else {
                voiceViewModel.startPlayback(url: msg.voiceUrl);
              }
            },
            child: Container(
              width: context.r(40),
              height: context.r(40),
              decoration: BoxDecoration(
                color: isThisPlaying
                    ? Colors.white
                    : activeColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isThisPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: isThisPlaying ? const Color(0xFF656AF3) : activeColor,
                size: context.r(22),
              ),
            ),
          ),
          SizedBox(width: context.w(10)),

          // Progress bar + timer — StreamBuilder so it rebuilds every tick
          Expanded(
            child: StreamBuilder<Duration>(
              stream: voiceViewModel.positionStream,
              initialData: isThisActive
                  ? voiceViewModel.playbackPosition
                  : Duration.zero,
              builder: (context, snapshot) {
                final positionMs = isThisActive
                    ? (snapshot.data?.inMilliseconds ?? 0).clamp(0, totalMs)
                    : 0;
                final progress =
                    totalMs > 0 ? positionMs / totalMs : 0.0;
                final displaySec = isThisActive
                    ? ((positionMs) / 1000).floor()
                    : (msg.duration ?? 0);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Custom track + dot
                    LayoutBuilder(builder: (ctx, constraints) {
                      final trackW = constraints.maxWidth;
                      final dotX = (trackW * progress).clamp(0.0, trackW);
                      return SizedBox(
                        height: context.r(18),
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            // Full background track
                            Container(
                              height: context.r(2.5),
                              decoration: BoxDecoration(
                                color: trackBg,
                                borderRadius:
                                    BorderRadius.circular(context.r(2)),
                              ),
                            ),
                            // Filled (played) portion
                            Container(
                              width: dotX,
                              height: context.r(2.5),
                              decoration: BoxDecoration(
                                color: activeColor,
                                borderRadius:
                                    BorderRadius.circular(context.r(2)),
                              ),
                            ),
                            // Moving dot
                            Positioned(
                              left: (dotX - context.r(5)).clamp(
                                  0.0, trackW - context.r(10)),
                              child: Container(
                                width: context.r(10),
                                height: context.r(10),
                                decoration: BoxDecoration(
                                  color: activeColor,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: activeColor.withOpacity(0.4),
                                      blurRadius: context.r(4),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    SizedBox(height: context.h(4)),
                    // Timer text
                    Text(
                      _formatDuration(displaySec),
                      style: TextStyle(
                        color: isMe
                            ? Colors.white.withOpacity(0.85)
                            : const Color(0xFF656AF3).withOpacity(0.85),
                        fontSize: context.sp(11),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
