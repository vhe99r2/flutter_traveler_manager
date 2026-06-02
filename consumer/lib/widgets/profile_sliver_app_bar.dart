import 'package:flutter/material.dart';

class ProfileSliverAppBar extends StatelessWidget {
  final String name;
  final String profileImageUrl;
  final String bannerImageUrl;
  final double expandedHeight;

  const ProfileSliverAppBar({
    Key? key,
    required this.name,
    required this.profileImageUrl,
    required this.bannerImageUrl,
    this.expandedHeight = 115.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: expandedHeight,
      pinned: false,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: bannerImageUrl.isNotEmpty
                  ? NetworkImage(bannerImageUrl) as ImageProvider
                  : const AssetImage('assets/other_images/temp.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 10), // Reduced from 25 because SliverAppBar handles some padding
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: SizedBox(
                    height: 60,
                    width: 60,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        backgroundImage: profileImageUrl.isNotEmpty
                            ? NetworkImage(profileImageUrl) as ImageProvider
                            : const AssetImage('assets/profile/profile_picture.png'),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 22,
                        shadows: [
                          Shadow(
                            offset: const Offset(1.0, 1.0),
                            blurRadius: 3.0,
                            color: Colors.black.withOpacity(0.6),
                          ),
                        ],
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
