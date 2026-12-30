import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/story.dart';
import '../../l10n/app_localizations.dart';
import '../../core/utils/error_message.dart';

/// Add / edit story screen (Admin).
///
/// - `title == null`: create a new story.
/// - `title != null`: edit the story named `title`.
class StoryEditScreen extends ConsumerStatefulWidget {
  final String? title;

  const StoryEditScreen({super.key, this.title});

  @override
  ConsumerState<StoryEditScreen> createState() => _StoryEditScreenState();
}

class _StoryEditScreenState extends ConsumerState<StoryEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late final TextEditingController _imageUrlController;
  String _category = '';
  bool _saving = false;

  bool get _isEdit => widget.title != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _contentController = TextEditingController();
    _imageUrlController = TextEditingController();

    if (_isEdit) {
      final stories = ref.read(storiesProvider).value ?? const <Story>[];
      Story? story;
      for (final s in stories) {
        if (s.title == widget.title) {
          story = s;
          break;
        }
      }
      if (story != null) {
        _titleController.text = story.title;
        _contentController.text = story.content;
        _imageUrlController.text = story.imageUrl;
        _category = story.category;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(storyRepositoryProvider);
    setState(() => _saving = true);
    try {
      Story? existing;
      if (_isEdit) {
        final stories = ref.read(storiesProvider).value ?? const <Story>[];
        for (final s in stories) {
          if (s.title == widget.title) {
            existing = s;
            break;
          }
        }
      }
      final story = Story(
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        imageUrl: _imageUrlController.text.trim().isEmpty
            ? AppConstants.defaultCover
            : _imageUrlController.text.trim(),
        favoriteCount: existing?.favoriteCount ?? 0,
        createdAt: existing?.createdAt ?? DateTime.now().millisecondsSinceEpoch,
        category: _category,
      );
      if (_isEdit) {
        await repo.updateStory(story, oldTitle: widget.title);
      } else {
        await repo.addStory(story);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.storySaved)),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(localizedErrorMessage(AppLocalizations.of(context), e))));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _buildCoverPreview() {
    final url = _imageUrlController.text.trim();
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 140,
        height: 186,
        child: url.isEmpty
            ? Container(
                color: Colors.grey.shade300,
                child: const Icon(Icons.image_outlined, size: 40, color: Colors.white),
              )
            : CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey.shade200,
                  child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.broken_image, size: 40, color: Colors.white),
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categoryItems = AppConstants.categories
        .where((c) => c.viLabel != AppConstants.categories.first.viLabel)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? l10n.editStoryTitle : l10n.addStoryTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              enabled: !_isEdit,
              decoration: InputDecoration(
                labelText: l10n.storyTitleField,
                prefixIcon: const Icon(Icons.title),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.storyTitleRequired : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _category.isEmpty ? null : _category,
              items: categoryItems
                  .map((c) =>
                      DropdownMenuItem(value: c.viLabel, child: Text(c.labelFor(context))))
                  .toList(),
              onChanged: (value) => setState(() => _category = value ?? ''),
              decoration: InputDecoration(
                labelText: l10n.categoryField,
                prefixIcon: const Icon(Icons.category_outlined),
              ),
              validator: (v) => (v == null || v.isEmpty) ? l10n.categoryRequired : null,
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCoverPreview(),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _imageUrlController,
                    keyboardType: TextInputType.url,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: l10n.imageUrlLabel,
                      prefixIcon: const Icon(Icons.link),
                      alignLabelWithHint: true,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.imageHint,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _contentController,
              maxLines: 12,
              decoration: InputDecoration(
                labelText: l10n.storyContent,
                alignLabelWithHint: true,
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.contentRequired : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.saveStory),
            ),
          ],
        ),
      ),
    );
  }
}
