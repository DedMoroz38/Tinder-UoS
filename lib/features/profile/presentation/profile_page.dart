import 'package:flutter/material.dart';
import '../domain/entities/profile_entity.dart';
import '../domain/usecases/get_profile.dart';
import '../../../service_locator.dart';
import '../../../shared/utils/image_utils.dart';
import 'image_editor_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  ProfileEntity? _profile;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });
      
      final getProfile = sl<GetProfile>();
      final profile = await getProfile();
      
      setState(() {
        _profile = profile;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Error: $_error'),
                        ElevatedButton(
                          onPressed: _loadProfile,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      if (_profile != null) ...[
                        Text(
                          _profile!.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _profile!.email,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                      ],
                      AspectRatio(
                        aspectRatio: 3, // 1 row x 3 columns
                        child: Row(
                          children: List.generate(3, (index) {
                            final hasImage = _profile != null && 
                                           index < _profile!.images.length;
                            
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(left: index == 0 ? 0 : 8),
                                child: _ImageFrame(
                                  imageUrl: hasImage ? _profile!.images[index].url : null,
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const ProfileImageEditorPage(maxImages: 3),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }
}

class _ImageFrame extends StatelessWidget {
  final VoidCallback onTap;
  final String? imageUrl;
  
  const _ImageFrame({required this.onTap, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
        child: imageUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  ImageUtils.formatImageUrl(imageUrl!),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 36,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                ),
              )
            : Center(
                child: Icon(
                  Icons.add,
                  size: 36,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
      ),
    );
  }
}
