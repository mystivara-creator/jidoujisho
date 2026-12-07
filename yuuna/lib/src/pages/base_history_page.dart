import 'package:flutter/material.dart';
import 'package:yuuna/media.dart';
import 'package:yuuna/pages.dart';
import 'package:yuuna/utils.dart';

/// A template for a single media type's history body content in the main menu
/// given a selected media source.
abstract class BaseHistoryPage extends BasePage {
  /// Create an instance of this tab page.
  const BaseHistoryPage({
    super.key,
  });

  @override
  BaseHistoryPageState<BaseHistoryPage> createState();
}

/// A base class for providing all tabs in the main menu. In large part, this
/// was implemented to define shortcuts for common lengthy methods across UI
/// code.
abstract class BaseHistoryPageState<T extends BaseHistoryPage>
    extends BasePageState<T> {
  /// Each tab in the home page represents a media type.
  MediaType get mediaType;

  /// Get the active media source for the current media type.
  MediaSource get mediaSource;

  /// This variable is true when the [buildPlaceholder] should be shown.
  /// For example, if a certain media type does not have any media items to
  /// show in its history.
  bool get shouldPlaceholderBeShown => true;

  /// Whether or not to allow edit and delete.
  bool get isHistory => true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context);

  /// This is shown as the body when [shouldPlaceholderBeShown] is true.
  Widget buildPlaceholder() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final bool isPlayer = mediaType is PlayerMediaType;
    final bool isReader = mediaType is ReaderMediaType;

    if (!isPlayer && !isReader) {
      return Center(
        child: JidoujishoPlaceholderMessage(
          icon: mediaType.outlinedIcon,
          message: t.info_empty_home_tab,
        ),
      );
    }

    final String title =
        isPlayer ? t.home_player_empty_title : t.home_reader_empty_title;
    final String description =
        isPlayer ? t.home_player_empty_desc : t.home_reader_empty_desc;
    final String launchLabel =
        isPlayer ? t.home_player_action_launch : t.home_reader_action_launch;
    final String switchLabel =
        isPlayer ? t.home_player_action_switch : t.home_reader_action_switch;
    final String sourceName = mediaSource.getLocalisedSourceName(appModel);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 76, 20, 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      mediaSource.icon,
                      size: 36,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Chip(
                    avatar: Icon(
                      mediaSource.icon,
                      size: 16,
                      color: colorScheme.onSecondaryContainer,
                    ),
                    label: Text(
                      t.active_source_label(source: sourceName),
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    backgroundColor: colorScheme.secondaryContainer,
                    side: BorderSide.none,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () async {
                        if (mediaSource.implementsSearch) {
                          mediaType.floatingSearchBarController.open();
                        } else {
                          await mediaSource.onSearchBarTap(
                            context: context,
                            ref: ref,
                            appModel: appModel,
                          );
                        }
                      },
                      icon: Icon(isPlayer
                          ? Icons.play_arrow_rounded
                          : Icons.menu_book_rounded),
                      label: Text(launchLabel),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await showDialog(
                          barrierDismissible: true,
                          context: context,
                          builder: (context) => MediaSourcePickerDialogPage(
                            mediaType: mediaType,
                          ),
                        );
                        mediaType.refreshTab();
                      },
                      icon: const Icon(Icons.swap_horiz_rounded),
                      label: Text(switchLabel),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// This is shown as the body when [shouldPlaceholderBeShown] is false.
  Widget buildHistory(List<MediaItem> items) {
    return Container();
  }

  /// Wraps the [MediaItem] and adds interaction functionality for tapping
  /// and long pressing.
  Widget buildMediaItem(MediaItem item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () async {
          MediaSource mediaSource = item.getMediaSource(appModel: appModel);

          await appModel.openMedia(
            ref: ref,
            mediaSource: mediaSource,
            item: item,
          );
        },
        onLongPress: () async {
          await showDialog(
            context: context,
            builder: (context) => MediaItemDialogPage(
              item: item,
              isHistory: isHistory,
              extraActions: extraActions,
            ),
          );
          if (isHistory) {
            setState(() {});
          }
        },
        child: buildMediaItemContent(item),
      ),
    );
  }

  /// Extra actions to supply to a history page.
  List<Widget> extraActions(MediaItem item) {
    return [];
  }

  /// Build the widget visually representing the [MediaItem]'s history tile.
  Widget buildMediaItemContent(MediaItem item);
}
