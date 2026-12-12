import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AvatarStorageService {
  AvatarStorageService({SupabaseClient? supabase, ImagePicker? imagePicker})
    : _supabase = supabase ?? Supabase.instance.client,
      _imagePicker = imagePicker ?? ImagePicker();

  final SupabaseClient _supabase;
  final ImagePicker _imagePicker;

  static const String _bucket = 'avatars';
  static const int _maxFileSize = 5 * 1024 * 1024;

  Future<String?> pickAndUpload({required String userId}) async {
    if (userId.trim().isEmpty) {
      throw Exception('User is not authenticated.');
    }

    // Open the device gallery.
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );

    // User cancelled image selection.
    if (image == null) return null;

    // Validate image extension.
    final extension = image.name.split('.').last.toLowerCase();

    const supportedExtensions = ['jpg', 'jpeg', 'png', 'webp'];

    if (!supportedExtensions.contains(extension)) {
      throw Exception('Please select a JPG, PNG or WebP image.');
    }

    // Read image bytes.
    final bytes = await image.readAsBytes();

    // Validate file size.
    if (bytes.length > _maxFileSize) {
      throw Exception('Image must not exceed 5 MB.');
    }

    // Determine MIME type.
    final contentType = switch (extension) {
      'jpg' || 'jpeg' => 'image/jpeg',
      'png' => 'image/png',
      'webp' => 'image/webp',
      _ => throw Exception('Unsupported image format.'),
    };

    // Every user has their own folder.
    final path = '$userId/avatar.$extension';

    // Upload image to Supabase Storage.
    await _supabase.storage
        .from(_bucket)
        .uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(
            contentType: contentType,
            upsert: true,
            cacheControl: '3600',
          ),
        );

    // Return permanent public URL.
    return _supabase.storage.from(_bucket).getPublicUrl(path);
  }
}
