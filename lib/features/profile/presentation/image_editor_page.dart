import 'dart:io';

import 'package:dating_front/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileImageEditorPage extends ConsumerStatefulWidget {
  final int maxImages;
  const ProfileImageEditorPage({super.key, required this.maxImages});

  @override
  ConsumerState<ProfileImageEditorPage> createState() => _ProfileImageEditorPageState();
}

class _ProfileImageEditorPageState extends ConsumerState<ProfileImageEditorPage> {
  final ImagePicker _picker = ImagePicker();
  final List<XFile> _selected = [];
  bool _isUploading = false;

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from Gallery'),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Take a Photo'),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
            ],
          ),
        );
      },
    );

    if (source == null) return;
    if (_selected.length >= widget.maxImages) return;

    final XFile? picked = await _picker.pickImage(source: source, imageQuality: 90, maxWidth: 2000);
    if (picked != null) {
      setState(() => _selected.add(picked));
    }
  }

  Future<void> _upload() async {
    if (_selected.isEmpty) return;
    setState(() => _isUploading = true);
    try {
      final Dio dio = ref.read(dioClientProvider).dio;
      final formData = FormData();
      for (var i = 0; i < _selected.length; i++) {
        final file = File(_selected[i].path);
        formData.files.add(
          MapEntry(
            'images',
            await MultipartFile.fromFile(file.path, filename: 'image_${i + 1}.jpg'),
          ),
        );
      }

      await dio.post('/user/images', data: formData, options: Options(contentType: 'multipart/form-data'));
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  void _cancel() {
    setState(() => _selected.clear());
    Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.maxImages - _selected.length;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: const Text('Select photos'),
        actions: [
          TextButton(
            onPressed: _isUploading ? null : _cancel,
            child: const Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: _isUploading || _selected.isEmpty ? null : _upload,
            child: _isUploading
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _selected.isEmpty
                ? Center(
                    child: TextButton.icon(
                      style: TextButton.styleFrom(foregroundColor: Colors.white),
                      onPressed: _pickImage,
                      icon: const Icon(Icons.add_a_photo),
                      label: const Text('Add a photo'),
                    ),
                  )
                : PageView.builder(
                    itemCount: _selected.length,
                    itemBuilder: (context, index) {
                      return InteractiveViewer(
                        child: Image.file(
                          File(_selected[index].path),
                          fit: BoxFit.contain,
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                for (int i = 0; i < widget.maxImages; i++)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: _slot(i),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: remaining > 0
          ? FloatingActionButton.extended(
              onPressed: _pickImage,
              icon: const Icon(Icons.add),
              label: Text('Add ($remaining)'),
            )
          : null,
    );
  }

  Widget _slot(int index) {
    final isFilled = index < _selected.length;
    if (isFilled) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.file(File(_selected[index].path), fit: BoxFit.cover),
            Positioned(
              top: 4,
              right: 4,
              child: InkWell(
                onTap: () => setState(() => _selected.removeAt(index)),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.close, color: Colors.white, size: 16),
                ),
              ),
            ),
          ],
        ),
      );
    }
    return InkWell(
      onTap: _pickImage,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white24),
          color: Colors.white10,
        ),
        child: const Center(
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}


