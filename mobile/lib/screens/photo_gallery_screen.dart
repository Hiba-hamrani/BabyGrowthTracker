import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:drift/drift.dart' hide Column;
import '../services/database_helper.dart';
import '../widgets/custom_drawer.dart';
import 'photo_viewer_screen.dart';
import '../services/l10n.dart';

class PhotoGalleryScreen extends ConsumerStatefulWidget {
  final int babyId;
  final String babyName;

  const PhotoGalleryScreen({
    super.key,
    required this.babyId,
    required this.babyName,
  });

  @override
  ConsumerState<PhotoGalleryScreen> createState() => _PhotoGalleryScreenState();
}

class _PhotoGalleryScreenState extends ConsumerState<PhotoGalleryScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _addPhoto(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        // Save to app directory
        final appDir = await getApplicationDocumentsDirectory();
        final photosDir = Directory('${appDir.path}/photos');
        if (!await photosDir.exists()) {
          await photosDir.create(recursive: true);
        }

        final fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(pickedFile.path)}';
        final savedPath = '${photosDir.path}/$fileName';
        await File(pickedFile.path).copy(savedPath);

        // Save to database
        final db = ref.read(databaseProvider);
        await db.addPhoto(BabyPhotosCompanion(
          babyId: Value(widget.babyId),
          photoPath: Value(savedPath),
          dateTaken: Value(DateTime.now()),
        ));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(L10n.t(context, 'photo_added_success')),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showAddPhotoOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                L10n.t(context, 'add_photo'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE91E63),
                  child: Icon(Icons.camera_alt, color: Colors.white),
                ),
                title: Text(L10n.t(context, 'take_photo')),
                subtitle: Text(L10n.t(context, 'camera')),
                onTap: () {
                  Navigator.pop(context);
                  _addPhoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF00BCD4),
                  child: Icon(Icons.photo_library, color: Colors.white),
                ),
                title: Text(L10n.t(context, 'choose_gallery')),
                subtitle: Text(L10n.t(context, 'gallery_sub')),
                onTap: () {
                  Navigator.pop(context);
                  _addPhoto(ImageSource.gallery);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _deletePhoto(BabyPhoto photo) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(L10n.t(context, 'delete_photo_confirm')),
        content: Text(L10n.t(context, 'irreversible')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(L10n.t(context, 'cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(L10n.t(context, 'delete')),
          ),
        ],
      ),
    );

    if (confirm == true) {
      // Delete file
      try {
        final file = File(photo.photoPath);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {}

      // Delete from database
      final db = ref.read(databaseProvider);
      await db.deletePhoto(photo.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L10n.t(context, 'photo_deleted'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('${L10n.t(context, 'photos_of')} ${widget.babyName}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_a_photo),
            onPressed: _showAddPhotoOptions,
          ),
        ],
      ),
      drawer: const CustomDrawer(currentScreen: 'photos'),
      body: StreamBuilder<List<BabyPhoto>>(
        stream: db.watchPhotosForBaby(widget.babyId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final photos = snapshot.data ?? [];

          if (photos.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.photo_library_outlined,
                    size: 100,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    L10n.t(context, 'no_photos_yet'),
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    L10n.t(context, 'add_memories'),
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: _showAddPhotoOptions,
                    icon: const Icon(Icons.add_a_photo),
                    label: Text(L10n.t(context, 'add_photo')),
                  ),
                ],
              ),
            );
          }

          // Group photos by month
          final groupedPhotos = <String, List<BabyPhoto>>{};
          for (final photo in photos) {
            final locale = Localizations.localeOf(context).languageCode == 'en' ? 'en_US' : 'fr_FR';
            final monthKey = DateFormat('MMMM yyyy', locale).format(photo.dateTaken);
            groupedPhotos.putIfAbsent(monthKey, () => []).add(photo);
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: groupedPhotos.length,
            itemBuilder: (context, index) {
              final month = groupedPhotos.keys.elementAt(index);
              final monthPhotos = groupedPhotos[month]!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Text(
                      month.toUpperCase(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[600],
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                    ),
                    itemCount: monthPhotos.length,
                    itemBuilder: (context, photoIndex) {
                      final photo = monthPhotos[photoIndex];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PhotoViewerScreen(
                              photo: photo,
                              onDelete: () => _deletePhoto(photo),
                            ),
                          ),
                        ),
                        onLongPress: () => _deletePhoto(photo),
                        child: Hero(
                          tag: 'photo_${photo.id}',
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: FileImage(File(photo.photoPath)),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPhotoOptions,
        backgroundColor: const Color(0xFFE91E63),
        child: const Icon(Icons.add_a_photo, color: Colors.white),
      ),
    );
  }
}
