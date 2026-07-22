import 'package:image_picker/image_picker.dart';
import 'package:uni_hieve/core/utils/base_viewmodel.dart';
import 'package:uni_hieve/features/shared_media/data/models/media_metadata.dart';
import 'package:uni_hieve/features/shared_media/data/repositories/media_repository.dart';

class MediaViewModel extends BaseViewModel {
  final IMediaRepository _mediaRepository;

  MediaViewModel({required IMediaRepository mediaRepository})
      : _mediaRepository = mediaRepository;

  MediaMetadata? _lastUploadedMedia;
  MediaMetadata? get lastUploadedMedia => _lastUploadedMedia;

  XFile? _selectedFile;
  XFile? get selectedFile => _selectedFile;

  void selectFile(XFile file) {
    _selectedFile = file;
    notifyListeners();
  }

  void clearSelection() {
    _selectedFile = null;
    setState(ViewState.idle);
    notifyListeners();
  }

  Future<MediaMetadata?> uploadImage(XFile file, {String? folder = 'chat_images'}) async {
    setState(ViewState.busy);
    try {
      final metadata = await _mediaRepository.uploadImage(file, folder: folder);
      if (metadata != null) {
        _lastUploadedMedia = metadata;
        setState(ViewState.idle);
        return metadata;
      } else {
        setError('Failed to upload image');
        return null;
      }
    } catch (e) {
      setError(e.toString());
      return null;
    }
  }

  Future<MediaMetadata?> uploadPoster(XFile file, {String? folder = 'posters'}) async {
    setState(ViewState.busy);
    try {
      final metadata = await _mediaRepository.uploadPoster(file, folder: folder);
      if (metadata != null) {
        _lastUploadedMedia = metadata;
        setState(ViewState.idle);
        return metadata;
      } else {
        setError('Failed to upload poster');
        return null;
      }
    } catch (e) {
      setError(e.toString());
      return null;
    }
  }
}
