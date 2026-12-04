import 'package:flutter/material.dart';

class MoodItem {
  final String emotion;
  final Color color;

  const MoodItem({
    required this.emotion,
    required this.color,
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  final List<MoodItem> _moods = const [
    MoodItem(emotion: 'Happy', color: Colors.amber),
    MoodItem(emotion: 'Calm', color: Colors.tealAccent),
    MoodItem(emotion: 'Excited', color: Colors.orangeAccent),
    MoodItem(emotion: 'Sad', color: Colors.blueAccent),
    MoodItem(emotion: 'Angry', color: Colors.redAccent),
    MoodItem(emotion: 'Tired', color: Colors.purpleAccent),
    MoodItem(emotion: 'Anxious', color: Colors.limeAccent),
    MoodItem(emotion: 'Loved', color: Colors.pinkAccent),
  ];

  static const Map<String, String> _emojis = {
    'Happy': '😄',
    'Calm': '😌',
    'Excited': '🤩',
    'Sad': '😢',
    'Angry': '😠',
    'Tired': '😴',
    'Anxious': '😰',
    'Loved': '🥰',
  };

  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = _selectedIndex == null ? null : _moods[_selectedIndex!];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'How are you feeling?',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap a mood to select it.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (var i = 0; i < _moods.length; i++)
                _MoodChip(
                  mood: _moods[i],
                  emoji: _emojis[_moods[i].emotion] ?? '🙂',
                  selected: i == _selectedIndex,
                  onTap: () => setState(() => _selectedIndex = i),
                ),
            ],
          ),
          const SizedBox(height: 20),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SizeTransition(
                sizeFactor: animation,
                alignment: Alignment.topCenter,
                child: child,
              ),
            ),
            child: selected == null
                ? Text(
                    'No mood selected yet.',
                    key: const ValueKey('none'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                  )
                : Container(
                    key: ValueKey(selected.emotion),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: selected.color.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: selected.color.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _emojis[selected.emotion] ?? '🙂',
                          style: const TextStyle(fontSize: 26),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Feeling ${selected.emotion.toLowerCase()} today',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _MoodChip extends StatelessWidget {
  const _MoodChip({
    required this.mood,
    required this.emoji,
    required this.selected,
    required this.onTap,
  });

  final MoodItem mood;
  final String emoji;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      selected: selected,
      label: mood.emotion,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: selected
                ? mood.color.withValues(alpha: 0.25)
                : theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? mood.color : theme.dividerColor,
              width: selected ? 2 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: mood.color.withValues(alpha: 0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Text(
                mood.emotion,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
              if (selected) ...[
                const SizedBox(width: 6),
                Icon(Icons.check_circle, size: 18, color: mood.color),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
