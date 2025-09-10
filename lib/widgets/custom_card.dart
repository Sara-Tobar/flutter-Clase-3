import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final String description;
  final Color cardColor;
  final String? imageUrl;
  final String? assetImagePath;
  final bool isProfileCard;

  const CustomCard({
    super.key,
    required this.title,
    required this.description,
    this.cardColor = const Color(0xFFFFB6C1),
    this.imageUrl,
    this.assetImagePath,
    this.isProfileCard = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: isProfileCard
          ? _buildProfileLayout(context)
          : _buildDefaultLayout(context),
    );
  }

  Widget _buildProfileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Image section
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
          child: imageUrl != null
              ? Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  height: 150,
                  width: double.infinity,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      height: 150,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    print('Network image load error: $error');
                    return Container(
                      height: 150,
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.error, color: Colors.red)),
                    );
                  },
                )
              : assetImagePath != null
                  ? Image.asset(
                      assetImagePath!,
                      fit: BoxFit.cover,
                      height: 150,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        print('Asset image load error: $error');
                        return Container(
                          height: 150,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Text(
                              'Error al cargar la imagen',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        );
                      },
                    )
                  : Container(
                      height: 150,
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                    ),
        ),
        // Text section
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: cardColor.computeLuminance() > 0.5 ? Colors.black : Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: cardColor.computeLuminance() > 0.5 ? Colors.black87 : Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDefaultLayout(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          // Image section
          if (imageUrl != null)
            SizedBox(
              width: 80,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                ),
                child: Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  width: 80,
                  height: 80,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stackTrace) {
                    print('Image load error: $error');
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.error, color: Colors.red)),
                    );
                  },
                ),
              ),
            )
          else
            Container(
              width: 80,
              height: 80,
              color: Colors.grey[300],
            ),
          const SizedBox(width: 8),
          // Text section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: cardColor.computeLuminance() > 0.5 ? Colors.black : Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: cardColor.computeLuminance() > 0.5 ? Colors.black87 : Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}