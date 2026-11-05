import 'package:flutter/material.dart';

class AvatarGroup extends StatelessWidget {
  const AvatarGroup({
    required this.members,
    required this.extraCount,
    this.size = 32,
    super.key,
  });

  final List<String> members;
  final int extraCount;
  final double size;

  static const _colors = [
    Color(0xFFFFC7B5),
    Color(0xFFB9D8F7),
    Color(0xFFC9E8D0),
    Color(0xFFEBD0F4),
    Color(0xFFFFE2A8),
  ];

  @override
  Widget build(BuildContext context) {
    final shownMembers = members.take(3).toList();
    final overlap = size * 0.58;
    final overflowWidth = size * 0.82;
    final width = shownMembers.isEmpty
        ? overflowWidth
        : size + (shownMembers.length - 1) * overlap + overflowWidth;

    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var index = 0; index < shownMembers.length; index++)
            Positioned(
              left: index * overlap,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: CircleAvatar(
                  backgroundColor: _colors[index % _colors.length],
                  child: Text(
                    shownMembers[index],
                    style: TextStyle(
                      color: const Color(0xFF424650),
                      fontSize: size * 0.34,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            left: shownMembers.isEmpty ? 0 : shownMembers.length * overlap,
            child: Container(
              width: overflowWidth,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F1F4),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Text(
                '$extraCount+',
                style: TextStyle(
                  color: const Color(0xFF5F636D),
                  fontSize: size * 0.27,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
