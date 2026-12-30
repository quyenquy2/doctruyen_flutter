import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/auth_controller.dart';
import '../../app/data_controllers.dart';
import '../../app/providers.dart';
import '../../data/models/rating.dart';
import '../../l10n/app_localizations.dart';
import '../../core/utils/error_message.dart';
import '../../shared/widgets/status_views.dart';

/// Screen to view and add ratings for a story.
class RatingsScreen extends ConsumerStatefulWidget {
  final String title;

  const RatingsScreen({super.key, required this.title});

  @override
  ConsumerState<RatingsScreen> createState() => _RatingsScreenState();
}

class _RatingsScreenState extends ConsumerState<RatingsScreen> {
  final _controller = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final username = ref.read(authControllerProvider).user?.username ?? '';
    if (username.isEmpty) return;
    setState(() => _submitting = true);
    try {
      await ref.read(storyRepositoryProvider).addRating(
            Rating(
              id: '',
              content: text,
              username: username,
              storyTitle: widget.title,
            ),
          );
      _controller.clear();
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).ratingSent)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(localizedErrorMessage(AppLocalizations.of(context), e))));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _showAddSheet() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.writeRating,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              maxLines: 4,
              decoration: InputDecoration(hintText: l10n.ratingHint),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.send),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ratingsAsync = ref.watch(ratingsProvider(widget.title));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.ratingsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddSheet,
        icon: const Icon(Icons.add_comment_outlined),
        label: Text(l10n.rate),
      ),
      body: ratingsAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppError(
          message: '$e',
          onRetry: () => ref.invalidate(ratingsProvider(widget.title)),
        ),
        data: (ratings) {
          if (ratings.isEmpty) {
            return EmptyView(
              message: l10n.noRatings,
              icon: Icons.rate_review_outlined,
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: ratings.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final rating = ratings[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(
                      rating.username.isNotEmpty ? rating.username[0].toUpperCase() : '?',
                    ),
                  ),
                  title: Text(
                    rating.username,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(rating.content),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
