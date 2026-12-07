/// Generated file. Do not edit.
///
/// Locales: 2
/// Strings: 610 (305 per locale)
///
/// Built on 2026-12-07 at 21:28 UTC

// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:flutter/widgets.dart';
import 'package:slang/builder/model/node.dart';
import 'package:slang_flutter/slang_flutter.dart';
export 'package:slang_flutter/slang_flutter.dart';

const AppLocale _baseLocale = AppLocale.en;

/// Supported locales, see extension methods below.
///
/// Usage:
/// - LocaleSettings.setLocale(AppLocale.en) // set locale
/// - Locale locale = AppLocale.en.flutterLocale // get flutter locale from enum
/// - if (LocaleSettings.currentLocale == AppLocale.en) // locale check
enum AppLocale with BaseAppLocale<AppLocale, _StringsEn> {
	en(languageCode: 'en', build: _StringsEn.build),
	id(languageCode: 'id', build: _StringsId.build);

	const AppLocale({required this.languageCode, this.scriptCode, this.countryCode, required this.build}); // ignore: unused_element

	@override final String languageCode;
	@override final String? scriptCode;
	@override final String? countryCode;
	@override final TranslationBuilder<AppLocale, _StringsEn> build;

	/// Gets current instance managed by [LocaleSettings].
	_StringsEn get translations => LocaleSettings.instance.translationMap[this]!;
}

/// Method A: Simple
///
/// No rebuild after locale change.
/// Translation happens during initialization of the widget (call of t).
/// Configurable via 'translate_var'.
///
/// Usage:
/// String a = t.someKey.anotherKey;
/// String b = t['someKey.anotherKey']; // Only for edge cases!
_StringsEn get t => LocaleSettings.instance.currentTranslations;

/// Method B: Advanced
///
/// All widgets using this method will trigger a rebuild when locale changes.
/// Use this if you have e.g. a settings page where the user can select the locale during runtime.
///
/// Step 1:
/// wrap your App with
/// TranslationProvider(
/// 	child: MyApp()
/// );
///
/// Step 2:
/// final t = Translations.of(context); // Get t variable.
/// String a = t.someKey.anotherKey; // Use t variable.
/// String b = t['someKey.anotherKey']; // Only for edge cases!
class Translations {
	Translations._(); // no constructor

	static _StringsEn of(BuildContext context) => InheritedLocaleData.of<AppLocale, _StringsEn>(context).translations;
}

/// The provider for method B
class TranslationProvider extends BaseTranslationProvider<AppLocale, _StringsEn> {
	TranslationProvider({required super.child}) : super(settings: LocaleSettings.instance);

	static InheritedLocaleData<AppLocale, _StringsEn> of(BuildContext context) => InheritedLocaleData.of<AppLocale, _StringsEn>(context);
}

/// Method B shorthand via [BuildContext] extension method.
/// Configurable via 'translate_var'.
///
/// Usage (e.g. in a widget's build method):
/// context.t.someKey.anotherKey
extension BuildContextTranslationsExtension on BuildContext {
	_StringsEn get t => TranslationProvider.of(this).translations;
}

/// Manages all translation instances and the current locale
class LocaleSettings extends BaseFlutterLocaleSettings<AppLocale, _StringsEn> {
	LocaleSettings._() : super(utils: AppLocaleUtils.instance);

	static final instance = LocaleSettings._();

	// static aliases (checkout base methods for documentation)
	static AppLocale get currentLocale => instance.currentLocale;
	static Stream<AppLocale> getLocaleStream() => instance.getLocaleStream();
	static AppLocale setLocale(AppLocale locale, {bool? listenToDeviceLocale = false}) => instance.setLocale(locale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale setLocaleRaw(String rawLocale, {bool? listenToDeviceLocale = false}) => instance.setLocaleRaw(rawLocale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale useDeviceLocale() => instance.useDeviceLocale();
	@Deprecated('Use [AppLocaleUtils.supportedLocales]') static List<Locale> get supportedLocales => instance.supportedLocales;
	@Deprecated('Use [AppLocaleUtils.supportedLocalesRaw]') static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
	static void setPluralResolver({String? language, AppLocale? locale, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver}) => instance.setPluralResolver(
		language: language,
		locale: locale,
		cardinalResolver: cardinalResolver,
		ordinalResolver: ordinalResolver,
	);
}

/// Provides utility functions without any side effects.
class AppLocaleUtils extends BaseAppLocaleUtils<AppLocale, _StringsEn> {
	AppLocaleUtils._() : super(baseLocale: _baseLocale, locales: AppLocale.values);

	static final instance = AppLocaleUtils._();

	// static aliases (checkout base methods for documentation)
	static AppLocale parse(String rawLocale) => instance.parse(rawLocale);
	static AppLocale parseLocaleParts({required String languageCode, String? scriptCode, String? countryCode}) => instance.parseLocaleParts(languageCode: languageCode, scriptCode: scriptCode, countryCode: countryCode);
	static AppLocale findDeviceLocale() => instance.findDeviceLocale();
	static List<Locale> get supportedLocales => instance.supportedLocales;
	static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
}

// translations

// Path: <root>
class _StringsEn implements BaseTranslations<AppLocale, _StringsEn> {

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsEn.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, _StringsEn> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final _StringsEn _root = this; // ignore: unused_field

	// Translations
	String get dictionary_media_type => 'Dictionary';
	String get player_media_type => 'Player';
	String get reader_media_type => 'Reader';
	String get viewer_media_type => 'Viewer';
	String get back => 'Back';
	String get search => 'Search';
	String get search_ellipsis => 'Search...';
	String get show_more => 'Show More';
	String get show_menu => 'Show Menu';
	String get stash => 'Stash';
	String get pick_image => 'Pick Image';
	String get undo => 'Undo';
	String get copy => 'Copy';
	String get clear => 'Clear';
	String get creator => 'Creator';
	String get share => 'Share';
	String get resume_last_media => 'Resume Last Media';
	String get change_source => 'Change Source';
	String get launch_source => 'Launch Source';
	String get card_creator => 'Card Creator';
	String get target_language => 'Target language';
	String get show_options => 'Show Options';
	String get switch_profiles => 'Switch Profiles';
	String get dictionaries => 'Dictionaries';
	String get enhancements => 'Enhancements';
	String get app_locale => 'App locale';
	String get app_locale_warning => 'Community addons and enhancements are managed by their respective developers, and these may appear in their original language.';
	String get dialog_play => 'PLAY';
	String get dialog_read => 'READ';
	String get dialog_view => 'VIEW';
	String get dialog_edit => 'EDIT';
	String get dialog_export => 'EXPORT';
	String get dialog_import => 'IMPORT';
	String get dialog_close => 'CLOSE';
	String get dialog_clear => 'CLEAR';
	String get dialog_create => 'CREATE';
	String get dialog_delete => 'DELETE';
	String get dialog_cancel => 'CANCEL';
	String get dialog_select => 'SELECT';
	String get dialog_stash => 'STASH';
	String get dialog_search => 'SEARCH';
	String get dialog_exit => 'EXIT';
	String get dialog_share => 'SHARE';
	String get dialog_pop => 'POP';
	String get dialog_save => 'SAVE';
	String get dialog_set => 'SET';
	String get dialog_browse => 'BROWSE';
	String get dialog_channel => 'CHANNEL';
	String get dialog_directory => 'DIRECTORY';
	String get dialog_crop => 'CROP';
	String get dialog_connect => 'CONNECT';
	String get dialog_append => 'APPEND';
	String get dialog_record => 'RECORD';
	String get dialog_manage => 'MANAGE';
	String get dialog_stop => 'STOP';
	String get dialog_done => 'DONE';
	String get reset => 'Reset';
	String get dialog_launch_ankidroid => 'LAUNCH ANKIDROID';
	String get media_item_delete_confirmation => 'This will clear this item from history. Are you sure you want to do this?';
	String get dictionaries_delete_confirmation => 'Deleting a dictionary will also clear all dictionary results from history. Are you sure you want to do this?';
	String get mappings_delete_confirmation => 'This profile will be deleted. Are you sure you want to do this?';
	String get catalog_delete_confirmation => 'This catalog will be deleted. Are you sure you want to do this?';
	String get dictionaries_deleting_data => 'Deleting dictionary data...';
	String get dictionaries_menu_empty => 'Import a dictionary for use';
	String get options_theme_light => 'Use light theme';
	String get options_theme_dark => 'Use dark theme';
	String get options_incognito_on => 'Turn on incognito mode';
	String get options_incognito_off => 'Turn off incognito mode';
	String get options_dictionaries => 'Manage dictionaries';
	String get options_profiles => 'Export profiles';
	String get options_enhancements => 'User enhancements';
	String get options_language => 'Language settings';
	String get options_github => 'View repository on GitHub';
	String get options_attribution => 'Licenses and attribution';
	String get options_copy => 'Copy';
	String get options_collapse => 'Collapse';
	String get options_expand => 'Expand';
	String get options_delete => 'Delete';
	String get options_show => 'Show';
	String get options_hide => 'Hide';
	String get options_edit => 'Edit';
	String get info_empty_home_tab => 'History is empty';
	String get delete_in_progress => 'Delete in progress';
	String get import_format => 'Import format';
	String get import_in_progress => 'Import in progress';
	String get import_start => 'Preparing for import...';
	String get import_clean => 'Cleaning working space...';
	String import_extract_count({required Object n}) => 'Extracted ${n} files...';
	String get import_extract => 'Extracting files...';
	String import_name({required Object name}) => 'Importing 『${name}』...';
	String get import_entries => 'Processing entries...';
	String import_found_entry({required Object count}) => 'Found ${count} entries...';
	String import_found_tag({required Object count}) => 'Found ${count} tags...';
	String import_found_frequency({required Object count}) => 'Found ${count} frequency entries...';
	String import_found_pitch({required Object count}) => 'Found ${count} pitch accent entries...';
	String import_write_entry({required Object count, required Object total}) => 'Writing entries:\n${count} / ${total}';
	String import_write_tag({required Object count, required Object total}) => 'Writing tags:\n${count} / ${total}';
	String import_write_frequency({required Object count, required Object total}) => 'Writing frequency entries:\n${count} / ${total}';
	String import_write_pitch({required Object count, required Object total}) => 'Writing pitch accent entries:\n${count} / ${total}';
	String get import_failed => 'Dictionary import failed.';
	String get import_complete => 'Dictionary import complete.';
	String import_duplicate({required Object name}) => 'A dictionary with the name『${name}』is already imported.';
	String get dialog_title_dictionary_clear => 'Clear all dictionaries?';
	String get dialog_content_dictionary_clear => 'Wiping the dictionary database will also clear all search results in history.';
	String dialog_title_dictionary_delete({required Object name}) => 'Delete 『${name}』?';
	String get dialog_content_dictionary_delete => 'Deleting a single dictionary may take longer than clearing the entire dictionary database. This will also clear all search results in history.';
	String get delete_dictionary_data => 'Clearing all dictionary data...';
	String dictionary_tag({required Object name}) => 'Imported from ${name}';
	String get legalese => 'A full-featured immersion language learning suite for mobile.\n\nOriginally built for the Japanese language learning community by Arianne Orpilla. Logo by suzy and Aaron Marbella.\n\njidoujisho is free and open source software. See the project repository for a comprehensive list of other licenses and attribution notices. Enjoying the application? Help out by providing feedback, making a donation, reporting issues or contributing improvements on GitHub.';
	String get same_name_dictionary_found => 'Dictionary with same name found.';
	String import_file_extension_invalid({required Object extensions}) => 'This format expects files with the following extensions: ${extensions}';
	String get field_label_empty => 'Empty';
	String get model_to_map => 'Card type to use for new profile';
	String get mapping_name => 'Profile name';
	String get mapping_name_hint => 'Name to assign to profile';
	String get error_profile_name => 'Invalid profile name';
	String get error_profile_name_content => 'A profile with this name already exists or is not valid and cannot be saved.';
	String get error_standard_profile_name => 'Invalid profile name';
	String get error_standard_profile_name_content => 'Cannot rename the standard profile.';
	String get error_ankidroid_api => 'AnkiDroid error';
	String get error_ankidroid_api_content => 'There was an issue communicating with AnkiDroid.\n\nEnsure that the AnkiDroid background service is active and all relevant app permissions are granted in order to continue.';
	String get info_standard_model => 'Standard card type added';
	String get info_standard_model_content => '『jidoujisho Kinomoto』 has been added to AnkiDroid as a new card type.\n\nSetups making use of a different card type or field order may be used by adding a new export profile.';
	String get error_model_missing => 'Missing card type';
	String get error_model_missing_content => 'The corresponding card type of the currently selected profile is missing.\n\nThe profile will be deleted, and the standard profile has now been selected in its place.';
	String get error_model_changed => 'Card type changed';
	String get error_model_changed_content => 'The number of fields of the card type corresponding to the selected profile has changed.\n\nThe fields of the currently selected profile have been reset and will require reconfiguration.';
	String get creator_exporting_as => 'Creating card with profile';
	String get creator_exporting_as_fields_editing => 'Editing fields for profile';
	String get creator_exporting_as_enhancements_editing => 'Editing enhancements for profile';
	String get creator_export_card => 'Create Card';
	String get info_enhancements => 'Enhancements enable the automation of field editing prior to card creation. Pick a slot on the right of a field to allow use of an enhancement. Up to five right slots may be utilised for each field. The enhancement in the left slot of a field will be automatically applied in instant card creation or upon launch of the Card Creator.';
	String get info_actions => 'Quick actions allow for instant card creation and other automations to be used on dictionary search results. Actions can be assigned via the slots below. Up to six slots may be utilised.';
	String get no_more_available_enhancements => 'No more available enhancements for this field';
	String get no_more_available_quick_actions => 'No more available quick actions';
	String get assign_auto_enhancement => 'Assign Auto Enhancement';
	String get assign_manual_enhancement => 'Assign Manual Enhancement';
	String get remove_enhancement => 'Remove Enhancement';
	String copy_of_mapping({required Object name}) => 'Copy of ${name}';
	String get enter_search_term => 'Enter a search term...';
	String searching_for({required Object searchTerm}) => 'Searching for 『${searchTerm}』...';
	String get no_search_results => 'No search results found.';
	String get edit_actions => 'Edit Dictionary Quick Actions';
	String get remove_action => 'Remove Action';
	String get assign_action => 'Assign Action';
	String dictionary_import_tag({required Object name}) => 'Imported from ${name}';
	String stash_added_single({required Object term}) => '『${term}』has been added to the Stash.';
	String get stash_added_multiple => 'Multiple items have been added to the Stash.';
	String stash_clear_single({required Object term}) => '『${term}』has been removed from the Stash.';
	String get stash_clear_title => 'Clear Stash';
	String get stash_clear_description => 'All contents will be cleared. Are you sure?';
	String get stash_placeholder => 'No items in the Stash';
	String get stash_nothing_to_pop => 'No items to be popped from the Stash.';
	String get no_sentences_found => 'No sentences found';
	String get failed_online_service => 'Failed to communicate with online service';
	String get search_label_before => 'Show all ';
	String get search_label_middle => 'out of ';
	String get search_label_after => 'search results found for';
	String get clear_dictionary_title => 'Clear Dictionary Result History';
	String get clear_dictionary_description => 'This will clear all dictionary results from history. Are you sure?';
	String get clear_search_title => 'Clear Search History';
	String get clear_search_description => 'This will clear all search terms for this history. Are you sure?';
	String get clear_creator_title => 'Clear Creator';
	String get clear_creator_description => 'This will clear all fields. Are you sure?';
	String get copied_to_clipboard => 'Copied to clipboard.';
	String get no_text => 'No text.';
	String get info_fields => 'Fields are pre-filled based on the term selected on instant export or prior to opening the Card Creator. In order to include a field for card export, it must be enabled below as well as mapped in the current selected export profile. Enabled fields may also be collapsed below in order to reduce clutter during editing. Use the Clear button on the top-right of the Card Creator in order to wipe these hidden fields quickly when manually editing a card.';
	String get edit_fields => 'Edit and Reorder Fields';
	String get remove_field => 'Remove Field';
	String get add_field => 'Assign Field';
	String get add_field_hint => 'Assign a field to this row';
	String get no_more_available_fields => 'No more available fields';
	String get hidden_fields => 'Additional fields';
	String field_fallback_used({required Object field, required Object secondField}) => 'The ${field} field used ${secondField} as its fallback search term.';
	String get no_text_to_search => 'No text to search.';
	String get image_search_label_before => 'Selecting image ';
	String get image_search_label_middle => 'out of ';
	String get image_search_label_after => 'found for';
	String get image_search_label_none_middle => 'no image ';
	String get image_search_label_none_before => 'Selecting ';
	String get preparing_instant_export => 'Preparing card for export...';
	String get processing_in_progress => 'Preparing images';
	String get searching_in_progress => 'Searching for ';
	String get audio_unavailable => 'No audio could be found.';
	String get no_audio_enhancements => 'No audio enhancements are assigned.';
	String card_exported({required Object deck}) => 'Card exported to 『${deck}』.';
	String get info_incognito_on => 'Incognito mode on. Dictionary, media and search history will not be tracked.';
	String get info_incognito_off => 'Incognito mode off. Dictionary, media and search history will be tracked.';
	String get exit_media_title => 'Exit Media';
	String get exit_media_description => 'This will return you to the main menu. Are you sure?';
	String get unimplemented_source => 'Unimplemented source';
	String get clear_browser_title => 'Clear Browser Data';
	String get clear_browser_description => 'This will clear all browsing data used in media sources that use web content. Are you sure?';
	String get ttu_no_books_added => 'No books added to ッツ Ebook Reader';
	String get local_media_directory_empty => 'Directory has no folders or video';
	String get pick_video_file => 'Pick Video File';
	String get navigate_up_one_directory_level => 'Navigate Up One Directory Level';
	String get play => 'Play';
	String get pause => 'Pause';
	String get record => 'Record';
	String get stop => 'Stop';
	String get replay => 'Replay';
	String get audio_subtitles => 'Audio/Subtitles';
	String get player_option_shadowing => 'Shadowing Mode';
	String get player_option_change_mode => 'Change Playback Mode';
	String get player_option_listening_comprehension => 'Listening Comprehension Mode';
	String get player_option_drag_to_select => 'Use Drag to Select Subtitle Selection';
	String get player_option_tap_to_select => 'Use Tap to Select Subtitle Selection';
	String get player_option_dictionary_menu => 'Select Active Dictionary Source';
	String get player_option_cast_video => 'Cast to Display Device';
	String get player_option_share_subtitle => 'Share Current Subtitle';
	String get player_option_export => 'Create Card from Context';
	String get player_option_audio => 'Audio';
	String get player_option_subtitle => 'Subtitle';
	String get player_option_subtitle_external => 'External';
	String get player_option_subtitle_none => 'None';
	String get player_option_select_subtitle => 'Select Subtitle Track';
	String get player_option_select_audio => 'Select Audio Track';
	String get player_option_text_filter => 'Use Regular Expression Filter';
	String get player_option_blur_preferences => 'Blur Widget Preferences';
	String get player_option_blur_use => 'Use Blur Widget';
	String get player_option_blur_radius => 'Blur radius';
	String get player_option_blur_options => 'Set Blur Widget Color and Bluriness';
	String get player_option_blur_reset => 'Reset Blur Widget Size and Position';
	String get player_align_subtitle_transcript => 'Align Subtitle with Transcript';
	String get player_option_subtitle_appearance => 'Subtitle Timing and Appearance';
	String get player_option_load_subtitles => 'Load External Subtitles';
	String get player_option_subtitle_delay => 'Subtitle delay';
	String get player_option_audio_allowance => 'Audio allowance';
	String get player_option_font_name => 'Subtitle font name';
	String get player_option_font_size => 'Subtitle font size';
	String get player_option_regex_filter => 'Regular expression filter';
	String get player_option_subtitle_background_opacity => 'Subtitle background opacity';
	String get player_option_subtitle_background_blur_radius => 'Subtitle background blur radius';
	String get player_option_outline_width => 'Subtitle outline width';
	String get player_option_subtitle_always_above_bottom_bar => 'Always show subtitle above bottom bar area';
	String get player_subtitles_transcript_empty => 'Transcript is empty.';
	String get player_prepare_export => 'Preparing card...';
	String get player_change_player_orientation => 'Change Player Orientation';
	String get no_current_media => 'Play or refresh media for lyrics';
	String get lyrics_permission_required => 'Required permission not granted';
	String get no_lyrics_found => 'No lyrics found';
	String get trending => 'Trending';
	String get caption_filter => 'Filter Closed Captions';
	String get captions_query => 'Querying for captions';
	String get captions_target => 'Target language';
	String get captions_app => 'App language';
	String get captions_other => 'Other language';
	String get captions_closed => 'Closed captioning';
	String get captions_auto => 'Automatic captioning';
	String get captions_unavailable => 'No captioning';
	String get captions_error => 'Error while querying captions';
	String get change_quality => 'Change Quality';
	String get closed_captions_query => 'Querying for captions';
	String get closed_captions_target => 'Target language captions';
	String get closed_captions_app => 'App language captions';
	String get closed_captions_other => 'Other language captions';
	String get closed_captions_unavailable => 'No captions';
	String get closed_captions_error => 'Error while querying captions';
	String get stream_url => 'Stream URL';
	String get default_option => 'Default';
	String get paste => 'Paste';
	String get select_all => 'Select all';
	String get lyrics_title => 'Title';
	String get lyrics_artist => 'Artist';
	String get set_media => 'Set Media';
	String get no_recordings_found => 'No recordings found';
	String get wrap_image_audio => 'Include image/audio HTML tags on export';
	String get server_address => 'Server Address';
	String get no_active_connection => 'No active connection';
	String get failed_server_connection => 'Failed to connect to server';
	String get no_text_received => 'No text received';
	String get text_segmentation => 'Text Segmentation';
	String get connect_disconnect => 'Connect/Disconnect';
	String get clear_text_title => 'Clear Text';
	String get clear_text_description => 'This will clear all received text. Are you sure?';
	String get close_connection_title => 'Close Connection';
	String get close_connection_description => 'This will end the WebSocket connection and clear all received text. Are you sure?';
	String get use_slow_import => 'Slow import (use if failing)';
	String get settings => 'Settings';
	String get manager => 'Manager';
	String get volume_button_page_turning => 'Volume button page turning';
	String get invert_volume_buttons => 'Invert volume buttons';
	String get volume_button_turning_speed => 'Continuous scrolling speed';
	String get extend_page_beyond_navbar => 'Extend page beyond navigation bar';
	String get tweaks => 'Tweaks';
	String get increase => 'Increase';
	String get decrease => 'Decrease';
	String get unit_milliseconds => 'ms';
	String get unit_pixels => 'px';
	String get dictionary_settings => 'Dictionary Settings';
	String get auto_search => 'Auto search';
	String get auto_search_debounce_delay => 'Auto search debounce delay';
	String get dictionary_font_size => 'Dictionary font size';
	String get close_on_export => 'Close on Export';
	String get close_on_export_on => 'The Card Creator will now automatically close upon card export.';
	String get close_on_export_off => 'The Card Creator will no longer close upon card export.';
	String get export_profile_empty => 'Your export profile has no set fields and requires configuration.';
	String get error_export_media_ankidroid => 'There was an error in exporting media to AnkiDroid.';
	String get error_add_note => 'There was an error in adding a note to AnkiDroid.';
	String get first_time_setup => 'First-Time Setup';
	String get first_time_setup_description => 'Welcome to jidoujisho! Set your target language and a default profile will be tailored for you. You can change this later at anytime.';
	String get maximum_entries => 'Maximum dictionary entry query limit';
	String get maximum_terms => 'Maximum dictionary headwords in result';
	String get use_br_tags => 'Use line break tag instead of newline on export';
	String get prepend_dictionary_names => 'Prepend dictionary name in meaning';
	String get highlight_on_tap => 'Highlight text on tap';
	String get no_audio_file => 'No audio file to save.';
	String get storage_permissions => 'Please grant the following permissions for exporting to AnkiDroid.';
	String get stream => 'Stream';
	String get network_subtitles_warning => 'Embedded subtitles are unsupported for network streams.';
	String get accessibility => 'Permission is required to capture text from accessibility events.';
	String get comments => 'Comments';
	String get replies => 'Replies';
	String get no_comments_queried => 'No comments queried';
	String get no_text_in_clipboard => 'No text to display';
	String file_downloaded({required Object name}) => 'File downloaded: ${name}';
	String get cfhange_sort_order => 'Change Sort Order';
	String get login => 'Login';
	String get send => 'Send';
	String get no_messages => 'Start a chat';
	String get enter_message => 'Enter message...';
	String get clear_message_title => 'Clear Messages';
	String get clear_message_description => 'This will clear all messages and start a new chat. Are you sure?';
	String get error_chatgpt_response => 'Request failed or rate-limited. Try again shortly or check your usage limits.';
	String get pick_file => 'Pick File';
	String get open_url => 'Open URL';
	String get catalogs => 'Catalogs';
	String get name => 'Name';
	String get url => 'URL';
	String get duplicate_catalog => 'A catalog with this URL already exists.';
	String get no_catalogs_listed => 'No catalogs listed';
	String get go_back => 'Go Back';
	String get invalid_mokuro_file => 'File is not a Mokuro generated HTML file.';
	String get create_catalog => 'Create Catalog';
	String get adapt_ttu_theme => 'Adapt dictionary popup to theme';
	String get sentence_picker => 'Sentence Picker';
	String field_locked({required Object field}) => '${field} locked and will not clear on export while Creator is active.';
	String field_unlocked({required Object field}) => '${field} unlocked and will clear on export.';
	String get field_lock => 'Lock Field';
	String get field_unlock => 'Unlock Field';
	String get use_dark_theme => 'Use dark theme';
	String get stretch_to_fill_screen => 'Stretch to Fill Screen';
	String get processing_embedded_subtitles => 'Embedded subtitles are processing. Try again later.';
	String get transcript_playback_mode => 'Transcript Playback Mode';
	String get toggle_transcript_background => 'Toggle Transcript Background';
	String get seek => 'Seek';
	String get saved_tags => 'Tags saved.';
	String structured_content_first({required Object i}) => '${i} definitions are unsupported and were omitted.';
	String get structured_content_second => 'Consider a non-structured content version of this dictionary.';
	String get missing_api_key => 'API key not provided';
	String get chatgpt_error => 'There was an error in getting a response from ChatGPT.';
	String get api_key => 'API Key';
	String subtitle_delay_set({required Object ms}) => 'Subtitle delay set to ${ms} ms.';
	String get cancel => 'Cancel';
	String get server_port_in_use => 'Local server port already in use';
	String get google_fonts => 'Google Fonts';
	String get video_show => 'Show video';
	String get video_hide => 'Hide video';
	String get subtitle_timing_show => 'Show subtitle timings';
	String get subtitle_timing_hide => 'Hide subtitle timings';
	String get find_next => 'Find Next';
	String get find_previous => 'Find Previous';
	String get shadowing_mode => 'Shadowing Mode';
	String get display_settings => 'Display Settings';
	String get cloze => 'Cloze';
	String get info_standard_update => 'New standard profile card type';
	String get info_standard_update_content => 'The standard profile now uses the『jidoujisho Kinomoto』 card type.\n\nYour legacy standard profile remains available for backwards compatibility.';
	late final _StringsRetryingInEn retrying_in = _StringsRetryingInEn._(_root);
	late final _StringsViewRepliesEn view_replies = _StringsViewRepliesEn._(_root);
	String get manage_duplicate_checks => 'Manage Duplicate Checks';
	String get playback_normal => 'Normal Playback Mode';
	String get playback_condensed => 'Condensed Playback Mode';
	String get playback_auto_pause => 'Subtitle Pause Playback Mode';
	String get player_hardware_acceleration => 'Hardware acceleration';
	String get player_use_opensles => 'OpenSL ES audio';
	String get go_forward => 'Go Forward';
	String get browse => 'Browse';
	String get bookmark => 'Bookmark';
	String get add_bookmark => 'Add Bookmark';
	String get add_to_reading_list => 'Add To Reading List';
	String get reading_list_empty => 'Reading list is empty';
	String get reading_list_add_toast => 'Added to reading list.';
	String get reading_list_remove_toast => 'Removed from the reading list.';
	String get ad_block_hosts => 'Ad-block hosts';
	String get error_parsing_hosts_file => 'Error parsing hosts file.';
	String get double_tap_seek_duration => 'Double tap seek duration';
	String get player_background_play => 'Background play';
	String get loaded_from_cache => 'Loaded from web archive cache.';
	String get player_show_subtitle_in_notification => 'Show subtitles in media notification';
	String get subtitles_processing => 'Subtitles are processing...';
	String get video_unavailable => 'Video Unavailable';
	String get video_unavailable_content => 'Cannot fetch streams. There may be restrictions in place that prevent watching this video.';
	String get video_file_error => 'Cannot Load File';
	String get video_file_error_content => 'Unable to load the video file. Please ensure this file exists and is located in a directory accessible by the application.';
	String get options_appearance => 'Appearance & theme';
	String get options_setup_guide => 'Setup guide';
	String get theme_settings_title => 'Appearance & Theme';
	String get theme_mode_label => 'Theme mode';
	String get theme_mode_light => 'Light';
	String get theme_mode_dark => 'Dark';
	String get theme_mode_amoled => 'AMOLED Black';
	String get theme_dynamic_color => 'Material You (Dynamic Color)';
	String get theme_dynamic_color_subtitle => 'Adapt app colors to your Android wallpaper';
	String get onboarding_welcome_title => 'Welcome to Jidousha';
	String get onboarding_welcome_subtitle => 'Learn languages naturally through videos, books, and instant dictionary lookups — with one-tap Anki flashcards.';
	String get onboarding_feature_player_title => 'Watch with Interactive Subtitles';
	String get onboarding_feature_player_desc => 'Play YouTube or local videos and tap any word in the subtitles to look it up immediately.';
	String get onboarding_feature_reader_title => 'Read Books, Manga & Web';
	String get onboarding_feature_reader_desc => 'Read EPUB novels, Mokuro manga, web articles, or clipboard text with a built-in pop-up dictionary.';
	String get onboarding_feature_dictionary_title => 'Fast Offline Dictionaries & Anki';
	String get onboarding_feature_dictionary_desc => 'Import Yomichan or Migaku dictionaries and mine flashcards directly into AnkiDroid.';
	String get onboarding_language_title => 'Choose Your Languages';
	String get onboarding_language_subtitle => 'Pick the app display language and the language you want to learn.';
	String get onboarding_dictionary_title => 'Install a Dictionary';
	String get onboarding_dictionary_subtitle => 'Jidousha uses offline dictionaries (Yomichan / Migaku .zip) so word lookups work anywhere, even without internet.';
	String onboarding_dictionary_installed({required Object count}) => '${count} dictionary(ies) installed';
	String get onboarding_dictionary_none => 'No dictionaries installed yet';
	String get onboarding_dictionary_import_btn => 'Import Dictionary Now';
	String get onboarding_dictionary_tip => 'Tip: Download a free Yomichan dictionary (such as JMdict for Japanese) as a .zip file, then import it here or later from the menu.';
	String get onboarding_anki_title => 'Connect AnkiDroid (Optional)';
	String get onboarding_anki_subtitle => 'Grant AnkiDroid API permission so Jidousha can export vocabulary, screenshots, and audio straight to your decks.';
	String get onboarding_anki_status_connected => 'AnkiDroid connected & ready';
	String get onboarding_anki_status_permission_needed => 'AnkiDroid detected — tap below to grant permission';
	String get onboarding_anki_status_not_installed => 'AnkiDroid not detected (you can install it anytime)';
	String get onboarding_anki_grant_btn => 'Grant AnkiDroid Permission';
	String get onboarding_anki_recheck_btn => 'Check Connection Again';
	String get onboarding_theme_title => 'Personalize Your Look';
	String get onboarding_theme_subtitle => 'Choose your preferred Material 3 theme. You can change this anytime from the top menu.';
	String get onboarding_next => 'Next';
	String get onboarding_back => 'Back';
	String get onboarding_skip => 'Skip';
	String get onboarding_finish => 'Start Learning';
	String onboarding_step_indicator({required Object current, required Object total}) => 'Step ${current} of ${total}';
	String get home_quickstart_title => 'Getting Started';
	String get home_dict_no_dicts_title => 'No dictionary installed yet';
	String get home_dict_no_dicts_desc => 'Import a Yomichan or Migaku dictionary (.zip) to start looking up words.';
	String get home_dict_ready_title => 'Ready to look up words';
	String get home_dict_ready_desc => 'Tap the search bar above to look up any word, kanji, or reading in your installed dictionaries.';
	String get home_action_search_word => 'Search Dictionary';
	String get home_action_manage_dicts => 'Manage Dictionaries';
	String get home_action_create_card => 'Create Anki Card';
	String get home_action_setup_guide => 'Setup Guide';
	String get home_player_empty_title => 'Start Watching & Mining';
	String get home_player_empty_desc => 'Open a video from YouTube, local storage, or a network stream. Tap any word in the subtitles for instant definitions.';
	String get home_player_action_launch => 'Open Active Source';
	String get home_player_action_switch => 'Switch Video Source';
	String get home_reader_empty_title => 'Start Reading with Pop-up Dictionary';
	String get home_reader_empty_desc => 'Read EPUB books, Mokuro manga, web pages, or clipboard text. Tap or select any word to look it up and make flashcards.';
	String get home_reader_action_launch => 'Open Active Reader';
	String get home_reader_action_switch => 'Switch Reader Source';
	String active_source_label({required Object source}) => 'Active source: ${source}';
}

// Path: retrying_in
class _StringsRetryingInEn {
	_StringsRetryingInEn._(this._root);

	final _StringsEn _root; // ignore: unused_field

	// Translations
	String seconds({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Retrying in ${n} second...',
		other: 'Retrying in ${n} seconds...',
	);
}

// Path: view_replies
class _StringsViewRepliesEn {
	_StringsViewRepliesEn._(this._root);

	final _StringsEn _root; // ignore: unused_field

	// Translations
	String reply({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'SHOW ${n} REPLY',
		other: 'SHOW ${n} REPLIES',
	);
}

// Path: <root>
class _StringsId extends _StringsEn {

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsId.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.id,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <id>.
	@override final TranslationMetadata<AppLocale, _StringsEn> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsId _root = this; // ignore: unused_field

	// Translations
	@override String get dictionary_media_type => 'Kamus';
	@override String get player_media_type => 'Pemutar';
	@override String get reader_media_type => 'Pembaca';
	@override String get viewer_media_type => 'Penampil';
	@override String get back => 'Kembali';
	@override String get search => 'Cari';
	@override String get search_ellipsis => 'Cari kata...';
	@override String get show_more => 'Tampilkan Lebih Banyak';
	@override String get show_menu => 'Tampilkan Menu';
	@override String get stash => 'Simpan';
	@override String get pick_image => 'Pilih Gambar';
	@override String get undo => 'Urungkan';
	@override String get copy => 'Salin';
	@override String get clear => 'Bersihkan';
	@override String get creator => 'Pembuat Kartu';
	@override String get share => 'Bagikan';
	@override String get resume_last_media => 'Lanjutkan Media Terakhir';
	@override String get change_source => 'Ganti Sumber';
	@override String get launch_source => 'Buka Sumber';
	@override String get card_creator => 'Pembuat Kartu';
	@override String get target_language => 'Bahasa target';
	@override String get show_options => 'Tampilkan Opsi';
	@override String get switch_profiles => 'Ganti Profil';
	@override String get dictionaries => 'Kamus';
	@override String get enhancements => 'Peningkatan';
	@override String get app_locale => 'Bahasa aplikasi';
	@override String get app_locale_warning => 'Addon dan peningkatan komunitas dikelola oleh pengembang masing-masing sehingga mungkin tampil dalam bahasa aslinya.';
	@override String get dialog_play => 'PUTAR';
	@override String get dialog_read => 'BACA';
	@override String get dialog_view => 'LIHAT';
	@override String get dialog_edit => 'UBAH';
	@override String get dialog_export => 'EKSPOR';
	@override String get dialog_import => 'IMPOR';
	@override String get dialog_close => 'TUTUP';
	@override String get dialog_clear => 'BERSIHKAN';
	@override String get dialog_create => 'BUAT';
	@override String get dialog_delete => 'HAPUS';
	@override String get dialog_cancel => 'BATAL';
	@override String get dialog_select => 'PILIH';
	@override String get dialog_stash => 'SIMPAN';
	@override String get dialog_search => 'CARI';
	@override String get dialog_exit => 'KELUAR';
	@override String get dialog_share => 'BAGIKAN';
	@override String get dialog_pop => 'KELUARKAN';
	@override String get dialog_save => 'SIMPAN';
	@override String get dialog_set => 'ATUR';
	@override String get dialog_browse => 'JELAJAHI';
	@override String get dialog_channel => 'KANAL';
	@override String get dialog_directory => 'DIREKTORI';
	@override String get dialog_crop => 'POTONG';
	@override String get dialog_connect => 'HUBUNGKAN';
	@override String get dialog_append => 'TAMBAHKAN';
	@override String get dialog_record => 'REKAM';
	@override String get dialog_manage => 'KELOLA';
	@override String get dialog_stop => 'BERHENTI';
	@override String get dialog_done => 'SELESAI';
	@override String get reset => 'Atur Ulang';
	@override String get dialog_launch_ankidroid => 'BUKA ANKIDROID';
	@override String get media_item_delete_confirmation => 'Item ini akan dihapus dari riwayat. Apakah kamu yakin?';
	@override String get dictionaries_delete_confirmation => 'Menghapus kamus juga akan menghapus semua riwayat pencarian kamus. Apakah kamu yakin?';
	@override String get mappings_delete_confirmation => 'Profil ini akan dihapus. Apakah kamu yakin?';
	@override String get catalog_delete_confirmation => 'Katalog ini akan dihapus. Apakah kamu yakin?';
	@override String get dictionaries_deleting_data => 'Menghapus data kamus...';
	@override String get dictionaries_menu_empty => 'Impor kamus untuk mulai menggunakan';
	@override String get options_theme_light => 'Gunakan tema terang';
	@override String get options_theme_dark => 'Gunakan tema gelap';
	@override String get options_appearance => 'Tampilan & tema';
	@override String get options_setup_guide => 'Panduan setup awal';
	@override String get options_incognito_on => 'Aktifkan mode penyamaran';
	@override String get options_incognito_off => 'Matikan mode penyamaran';
	@override String get options_dictionaries => 'Kelola kamus';
	@override String get options_profiles => 'Profil ekspor';
	@override String get options_enhancements => 'Peningkatan pengguna';
	@override String get options_language => 'Pengaturan bahasa';
	@override String get options_github => 'Lihat repositori di GitHub';
	@override String get options_attribution => 'Lisensi dan atribusi';
	@override String get options_copy => 'Salin';
	@override String get options_collapse => 'Tutup';
	@override String get options_expand => 'Perluas';
	@override String get options_delete => 'Hapus';
	@override String get options_show => 'Tampilkan';
	@override String get options_hide => 'Sembunyikan';
	@override String get options_edit => 'Ubah';
	@override String get info_empty_home_tab => 'Riwayat masih kosong';
	@override String get delete_in_progress => 'Sedang menghapus';
	@override String get import_format => 'Format impor';
	@override String get import_in_progress => 'Sedang mengimpor';
	@override String get import_start => 'Menyiapkan impor...';
	@override String get import_clean => 'Membersihkan ruang kerja...';
	@override String import_extract_count({required Object n}) => 'Mengekstrak ${n} berkas...';
	@override String get import_extract => 'Mengekstrak berkas...';
	@override String import_name({required Object name}) => 'Mengimpor 『${name}』...';
	@override String get import_entries => 'Memproses entri...';
	@override String import_found_entry({required Object count}) => 'Ditemukan ${count} entri...';
	@override String import_found_tag({required Object count}) => 'Ditemukan ${count} tag...';
	@override String import_found_frequency({required Object count}) => 'Ditemukan ${count} entri frekuensi...';
	@override String import_found_pitch({required Object count}) => 'Ditemukan ${count} entri aksen nada...';
	@override String import_write_entry({required Object count, required Object total}) => 'Menulis entri:\n${count} / ${total}';
	@override String import_write_tag({required Object count, required Object total}) => 'Menulis tag:\n${count} / ${total}';
	@override String get cancel => 'Batal';
	@override String get display_settings => 'Pengaturan Tampilan';
	@override String get theme_settings_title => 'Tampilan & Tema';
	@override String get theme_mode_label => 'Mode tema';
	@override String get theme_mode_light => 'Terang';
	@override String get theme_mode_dark => 'Gelap';
	@override String get theme_mode_amoled => 'Hitam AMOLED';
	@override String get theme_dynamic_color => 'Material You (Warna Dinamis)';
	@override String get theme_dynamic_color_subtitle => 'Sesuaikan warna aplikasi dengan wallpaper Android';
	@override String get onboarding_welcome_title => 'Selamat Datang di Jidousha';
	@override String get onboarding_welcome_subtitle => 'Belajar bahasa secara alami lewat video, buku, dan kamus instan — langsung jadi kartu Anki dalam satu ketukan.';
	@override String get onboarding_feature_player_title => 'Tonton dengan Subtitle Interaktif';
	@override String get onboarding_feature_player_desc => 'Putar video YouTube atau lokal lalu ketuk kata apa pun di subtitle untuk melihat artinya seketika.';
	@override String get onboarding_feature_reader_title => 'Baca Buku, Manga & Web';
	@override String get onboarding_feature_reader_desc => 'Baca novel EPUB, manga Mokuro, artikel web, atau teks clipboard dengan kamus pop-up terintegrasi.';
	@override String get onboarding_feature_dictionary_title => 'Kamus Offline Cepat & Anki';
	@override String get onboarding_feature_dictionary_desc => 'Impor kamus Yomichan atau Migaku dan buat kartu belajar langsung ke AnkiDroid.';
	@override String get onboarding_language_title => 'Pilih Bahasa';
	@override String get onboarding_language_subtitle => 'Pilih bahasa tampilan aplikasi dan bahasa target yang ingin kamu pelajari.';
	@override String get onboarding_dictionary_title => 'Pasang Kamus';
	@override String get onboarding_dictionary_subtitle => 'Jidousha menggunakan kamus offline (format .zip Yomichan / Migaku) agar pencarian kata bekerja cepat kapan saja, bahkan tanpa internet.';
	@override String onboarding_dictionary_installed({required Object count}) => '${count} kamus sudah terpasang';
	@override String get onboarding_dictionary_none => 'Belum ada kamus terpasang';
	@override String get onboarding_dictionary_import_btn => 'Impor Kamus Sekarang';
	@override String get onboarding_dictionary_tip => 'Tips: Unduh kamus Yomichan gratis (seperti JMdict untuk bahasa Jepang) dalam format .zip, lalu impor di sini atau nanti lewat menu.';
	@override String get onboarding_anki_title => 'Hubungkan AnkiDroid (Opsional)';
	@override String get onboarding_anki_subtitle => 'Berikan izin API AnkiDroid agar Jidousha bisa mengekspor kosakata, tangkapan layar, dan audio langsung ke deck milikmu.';
	@override String get onboarding_anki_status_connected => 'AnkiDroid terhubung & siap digunakan';
	@override String get onboarding_anki_status_permission_needed => 'AnkiDroid terdeteksi — ketuk di bawah untuk memberi izin';
	@override String get onboarding_anki_status_not_installed => 'AnkiDroid belum terpasang (bisa dipasang kapan saja nanti)';
	@override String get onboarding_anki_grant_btn => 'Berikan Izin AnkiDroid';
	@override String get onboarding_anki_recheck_btn => 'Cek Koneksi Lagi';
	@override String get onboarding_theme_title => 'Atur Tampilan';
	@override String get onboarding_theme_subtitle => 'Pilih tema Material 3 favoritmu. Kamu bisa mengubahnya kapan saja lewat menu di pojok kanan atas.';
	@override String get onboarding_next => 'Lanjut';
	@override String get onboarding_back => 'Kembali';
	@override String get onboarding_skip => 'Lewati';
	@override String get onboarding_finish => 'Mulai Belajar';
	@override String onboarding_step_indicator({required Object current, required Object total}) => 'Langkah ${current} dari ${total}';
	@override String get home_quickstart_title => 'Mulai Belajar';
	@override String get home_dict_no_dicts_title => 'Belum ada kamus terpasang';
	@override String get home_dict_no_dicts_desc => 'Impor kamus Yomichan atau Migaku (.zip) agar kamu bisa mulai mencari arti kata.';
	@override String get home_dict_ready_title => 'Siap mencari kosakata';
	@override String get home_dict_ready_desc => 'Ketuk kolom pencarian di atas untuk mencari kata, kanji, atau bacaan di kamus yang sudah terpasang.';
	@override String get home_action_search_word => 'Cari di Kamus';
	@override String get home_action_manage_dicts => 'Kelola Kamus';
	@override String get home_action_create_card => 'Buat Kartu Anki';
	@override String get home_action_setup_guide => 'Panduan Setup';
	@override String get home_player_empty_title => 'Mulai Menonton & Belajar';
	@override String get home_player_empty_desc => 'Buka video dari YouTube, penyimpanan lokal, atau stream jaringan. Ketuk kata apa pun di subtitle untuk melihat artinya seketika.';
	@override String get home_player_action_launch => 'Buka Sumber Aktif';
	@override String get home_player_action_switch => 'Ganti Sumber Video';
	@override String get home_reader_empty_title => 'Mulai Membaca dengan Kamus Pop-up';
	@override String get home_reader_empty_desc => 'Baca buku EPUB, manga Mokuro, halaman web, atau teks clipboard. Ketuk atau pilih kata untuk melihat artinya dan membuat kartu belajar.';
	@override String get home_reader_action_launch => 'Buka Pembaca Aktif';
	@override String get home_reader_action_switch => 'Ganti Sumber Bacaan';
	@override String active_source_label({required Object source}) => 'Sumber aktif: ${source}';
}

/// Flat map(s) containing all translations.
/// Only for edge cases! For simple maps, use the map function of this library.

extension on _StringsEn {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'dictionary_media_type': return 'Dictionary';
			case 'player_media_type': return 'Player';
			case 'reader_media_type': return 'Reader';
			case 'viewer_media_type': return 'Viewer';
			case 'back': return 'Back';
			case 'search': return 'Search';
			case 'search_ellipsis': return 'Search...';
			case 'show_more': return 'Show More';
			case 'show_menu': return 'Show Menu';
			case 'stash': return 'Stash';
			case 'pick_image': return 'Pick Image';
			case 'undo': return 'Undo';
			case 'copy': return 'Copy';
			case 'clear': return 'Clear';
			case 'creator': return 'Creator';
			case 'share': return 'Share';
			case 'resume_last_media': return 'Resume Last Media';
			case 'change_source': return 'Change Source';
			case 'launch_source': return 'Launch Source';
			case 'card_creator': return 'Card Creator';
			case 'target_language': return 'Target language';
			case 'show_options': return 'Show Options';
			case 'switch_profiles': return 'Switch Profiles';
			case 'dictionaries': return 'Dictionaries';
			case 'enhancements': return 'Enhancements';
			case 'app_locale': return 'App locale';
			case 'app_locale_warning': return 'Community addons and enhancements are managed by their respective developers, and these may appear in their original language.';
			case 'dialog_play': return 'PLAY';
			case 'dialog_read': return 'READ';
			case 'dialog_view': return 'VIEW';
			case 'dialog_edit': return 'EDIT';
			case 'dialog_export': return 'EXPORT';
			case 'dialog_import': return 'IMPORT';
			case 'dialog_close': return 'CLOSE';
			case 'dialog_clear': return 'CLEAR';
			case 'dialog_create': return 'CREATE';
			case 'dialog_delete': return 'DELETE';
			case 'dialog_cancel': return 'CANCEL';
			case 'dialog_select': return 'SELECT';
			case 'dialog_stash': return 'STASH';
			case 'dialog_search': return 'SEARCH';
			case 'dialog_exit': return 'EXIT';
			case 'dialog_share': return 'SHARE';
			case 'dialog_pop': return 'POP';
			case 'dialog_save': return 'SAVE';
			case 'dialog_set': return 'SET';
			case 'dialog_browse': return 'BROWSE';
			case 'dialog_channel': return 'CHANNEL';
			case 'dialog_directory': return 'DIRECTORY';
			case 'dialog_crop': return 'CROP';
			case 'dialog_connect': return 'CONNECT';
			case 'dialog_append': return 'APPEND';
			case 'dialog_record': return 'RECORD';
			case 'dialog_manage': return 'MANAGE';
			case 'dialog_stop': return 'STOP';
			case 'dialog_done': return 'DONE';
			case 'reset': return 'Reset';
			case 'dialog_launch_ankidroid': return 'LAUNCH ANKIDROID';
			case 'media_item_delete_confirmation': return 'This will clear this item from history. Are you sure you want to do this?';
			case 'dictionaries_delete_confirmation': return 'Deleting a dictionary will also clear all dictionary results from history. Are you sure you want to do this?';
			case 'mappings_delete_confirmation': return 'This profile will be deleted. Are you sure you want to do this?';
			case 'catalog_delete_confirmation': return 'This catalog will be deleted. Are you sure you want to do this?';
			case 'dictionaries_deleting_data': return 'Deleting dictionary data...';
			case 'dictionaries_menu_empty': return 'Import a dictionary for use';
			case 'options_theme_light': return 'Use light theme';
			case 'options_theme_dark': return 'Use dark theme';
			case 'options_incognito_on': return 'Turn on incognito mode';
			case 'options_incognito_off': return 'Turn off incognito mode';
			case 'options_dictionaries': return 'Manage dictionaries';
			case 'options_profiles': return 'Export profiles';
			case 'options_enhancements': return 'User enhancements';
			case 'options_language': return 'Language settings';
			case 'options_github': return 'View repository on GitHub';
			case 'options_attribution': return 'Licenses and attribution';
			case 'options_copy': return 'Copy';
			case 'options_collapse': return 'Collapse';
			case 'options_expand': return 'Expand';
			case 'options_delete': return 'Delete';
			case 'options_show': return 'Show';
			case 'options_hide': return 'Hide';
			case 'options_edit': return 'Edit';
			case 'info_empty_home_tab': return 'History is empty';
			case 'delete_in_progress': return 'Delete in progress';
			case 'import_format': return 'Import format';
			case 'import_in_progress': return 'Import in progress';
			case 'import_start': return 'Preparing for import...';
			case 'import_clean': return 'Cleaning working space...';
			case 'import_extract_count': return ({required Object n}) => 'Extracted ${n} files...';
			case 'import_extract': return 'Extracting files...';
			case 'import_name': return ({required Object name}) => 'Importing 『${name}』...';
			case 'import_entries': return 'Processing entries...';
			case 'import_found_entry': return ({required Object count}) => 'Found ${count} entries...';
			case 'import_found_tag': return ({required Object count}) => 'Found ${count} tags...';
			case 'import_found_frequency': return ({required Object count}) => 'Found ${count} frequency entries...';
			case 'import_found_pitch': return ({required Object count}) => 'Found ${count} pitch accent entries...';
			case 'import_write_entry': return ({required Object count, required Object total}) => 'Writing entries:\n${count} / ${total}';
			case 'import_write_tag': return ({required Object count, required Object total}) => 'Writing tags:\n${count} / ${total}';
			case 'import_write_frequency': return ({required Object count, required Object total}) => 'Writing frequency entries:\n${count} / ${total}';
			case 'import_write_pitch': return ({required Object count, required Object total}) => 'Writing pitch accent entries:\n${count} / ${total}';
			case 'import_failed': return 'Dictionary import failed.';
			case 'import_complete': return 'Dictionary import complete.';
			case 'import_duplicate': return ({required Object name}) => 'A dictionary with the name『${name}』is already imported.';
			case 'dialog_title_dictionary_clear': return 'Clear all dictionaries?';
			case 'dialog_content_dictionary_clear': return 'Wiping the dictionary database will also clear all search results in history.';
			case 'dialog_title_dictionary_delete': return ({required Object name}) => 'Delete 『${name}』?';
			case 'dialog_content_dictionary_delete': return 'Deleting a single dictionary may take longer than clearing the entire dictionary database. This will also clear all search results in history.';
			case 'delete_dictionary_data': return 'Clearing all dictionary data...';
			case 'dictionary_tag': return ({required Object name}) => 'Imported from ${name}';
			case 'legalese': return 'A full-featured immersion language learning suite for mobile.\n\nOriginally built for the Japanese language learning community by Arianne Orpilla. Logo by suzy and Aaron Marbella.\n\njidoujisho is free and open source software. See the project repository for a comprehensive list of other licenses and attribution notices. Enjoying the application? Help out by providing feedback, making a donation, reporting issues or contributing improvements on GitHub.';
			case 'same_name_dictionary_found': return 'Dictionary with same name found.';
			case 'import_file_extension_invalid': return ({required Object extensions}) => 'This format expects files with the following extensions: ${extensions}';
			case 'field_label_empty': return 'Empty';
			case 'model_to_map': return 'Card type to use for new profile';
			case 'mapping_name': return 'Profile name';
			case 'mapping_name_hint': return 'Name to assign to profile';
			case 'error_profile_name': return 'Invalid profile name';
			case 'error_profile_name_content': return 'A profile with this name already exists or is not valid and cannot be saved.';
			case 'error_standard_profile_name': return 'Invalid profile name';
			case 'error_standard_profile_name_content': return 'Cannot rename the standard profile.';
			case 'error_ankidroid_api': return 'AnkiDroid error';
			case 'error_ankidroid_api_content': return 'There was an issue communicating with AnkiDroid.\n\nEnsure that the AnkiDroid background service is active and all relevant app permissions are granted in order to continue.';
			case 'info_standard_model': return 'Standard card type added';
			case 'info_standard_model_content': return '『jidoujisho Kinomoto』 has been added to AnkiDroid as a new card type.\n\nSetups making use of a different card type or field order may be used by adding a new export profile.';
			case 'error_model_missing': return 'Missing card type';
			case 'error_model_missing_content': return 'The corresponding card type of the currently selected profile is missing.\n\nThe profile will be deleted, and the standard profile has now been selected in its place.';
			case 'error_model_changed': return 'Card type changed';
			case 'error_model_changed_content': return 'The number of fields of the card type corresponding to the selected profile has changed.\n\nThe fields of the currently selected profile have been reset and will require reconfiguration.';
			case 'creator_exporting_as': return 'Creating card with profile';
			case 'creator_exporting_as_fields_editing': return 'Editing fields for profile';
			case 'creator_exporting_as_enhancements_editing': return 'Editing enhancements for profile';
			case 'creator_export_card': return 'Create Card';
			case 'info_enhancements': return 'Enhancements enable the automation of field editing prior to card creation. Pick a slot on the right of a field to allow use of an enhancement. Up to five right slots may be utilised for each field. The enhancement in the left slot of a field will be automatically applied in instant card creation or upon launch of the Card Creator.';
			case 'info_actions': return 'Quick actions allow for instant card creation and other automations to be used on dictionary search results. Actions can be assigned via the slots below. Up to six slots may be utilised.';
			case 'no_more_available_enhancements': return 'No more available enhancements for this field';
			case 'no_more_available_quick_actions': return 'No more available quick actions';
			case 'assign_auto_enhancement': return 'Assign Auto Enhancement';
			case 'assign_manual_enhancement': return 'Assign Manual Enhancement';
			case 'remove_enhancement': return 'Remove Enhancement';
			case 'copy_of_mapping': return ({required Object name}) => 'Copy of ${name}';
			case 'enter_search_term': return 'Enter a search term...';
			case 'searching_for': return ({required Object searchTerm}) => 'Searching for 『${searchTerm}』...';
			case 'no_search_results': return 'No search results found.';
			case 'edit_actions': return 'Edit Dictionary Quick Actions';
			case 'remove_action': return 'Remove Action';
			case 'assign_action': return 'Assign Action';
			case 'dictionary_import_tag': return ({required Object name}) => 'Imported from ${name}';
			case 'stash_added_single': return ({required Object term}) => '『${term}』has been added to the Stash.';
			case 'stash_added_multiple': return 'Multiple items have been added to the Stash.';
			case 'stash_clear_single': return ({required Object term}) => '『${term}』has been removed from the Stash.';
			case 'stash_clear_title': return 'Clear Stash';
			case 'stash_clear_description': return 'All contents will be cleared. Are you sure?';
			case 'stash_placeholder': return 'No items in the Stash';
			case 'stash_nothing_to_pop': return 'No items to be popped from the Stash.';
			case 'no_sentences_found': return 'No sentences found';
			case 'failed_online_service': return 'Failed to communicate with online service';
			case 'search_label_before': return 'Show all ';
			case 'search_label_middle': return 'out of ';
			case 'search_label_after': return 'search results found for';
			case 'clear_dictionary_title': return 'Clear Dictionary Result History';
			case 'clear_dictionary_description': return 'This will clear all dictionary results from history. Are you sure?';
			case 'clear_search_title': return 'Clear Search History';
			case 'clear_search_description': return 'This will clear all search terms for this history. Are you sure?';
			case 'clear_creator_title': return 'Clear Creator';
			case 'clear_creator_description': return 'This will clear all fields. Are you sure?';
			case 'copied_to_clipboard': return 'Copied to clipboard.';
			case 'no_text': return 'No text.';
			case 'info_fields': return 'Fields are pre-filled based on the term selected on instant export or prior to opening the Card Creator. In order to include a field for card export, it must be enabled below as well as mapped in the current selected export profile. Enabled fields may also be collapsed below in order to reduce clutter during editing. Use the Clear button on the top-right of the Card Creator in order to wipe these hidden fields quickly when manually editing a card.';
			case 'edit_fields': return 'Edit and Reorder Fields';
			case 'remove_field': return 'Remove Field';
			case 'add_field': return 'Assign Field';
			case 'add_field_hint': return 'Assign a field to this row';
			case 'no_more_available_fields': return 'No more available fields';
			case 'hidden_fields': return 'Additional fields';
			case 'field_fallback_used': return ({required Object field, required Object secondField}) => 'The ${field} field used ${secondField} as its fallback search term.';
			case 'no_text_to_search': return 'No text to search.';
			case 'image_search_label_before': return 'Selecting image ';
			case 'image_search_label_middle': return 'out of ';
			case 'image_search_label_after': return 'found for';
			case 'image_search_label_none_middle': return 'no image ';
			case 'image_search_label_none_before': return 'Selecting ';
			case 'preparing_instant_export': return 'Preparing card for export...';
			case 'processing_in_progress': return 'Preparing images';
			case 'searching_in_progress': return 'Searching for ';
			case 'audio_unavailable': return 'No audio could be found.';
			case 'no_audio_enhancements': return 'No audio enhancements are assigned.';
			case 'card_exported': return ({required Object deck}) => 'Card exported to 『${deck}』.';
			case 'info_incognito_on': return 'Incognito mode on. Dictionary, media and search history will not be tracked.';
			case 'info_incognito_off': return 'Incognito mode off. Dictionary, media and search history will be tracked.';
			case 'exit_media_title': return 'Exit Media';
			case 'exit_media_description': return 'This will return you to the main menu. Are you sure?';
			case 'unimplemented_source': return 'Unimplemented source';
			case 'clear_browser_title': return 'Clear Browser Data';
			case 'clear_browser_description': return 'This will clear all browsing data used in media sources that use web content. Are you sure?';
			case 'ttu_no_books_added': return 'No books added to ッツ Ebook Reader';
			case 'local_media_directory_empty': return 'Directory has no folders or video';
			case 'pick_video_file': return 'Pick Video File';
			case 'navigate_up_one_directory_level': return 'Navigate Up One Directory Level';
			case 'play': return 'Play';
			case 'pause': return 'Pause';
			case 'record': return 'Record';
			case 'stop': return 'Stop';
			case 'replay': return 'Replay';
			case 'audio_subtitles': return 'Audio/Subtitles';
			case 'player_option_shadowing': return 'Shadowing Mode';
			case 'player_option_change_mode': return 'Change Playback Mode';
			case 'player_option_listening_comprehension': return 'Listening Comprehension Mode';
			case 'player_option_drag_to_select': return 'Use Drag to Select Subtitle Selection';
			case 'player_option_tap_to_select': return 'Use Tap to Select Subtitle Selection';
			case 'player_option_dictionary_menu': return 'Select Active Dictionary Source';
			case 'player_option_cast_video': return 'Cast to Display Device';
			case 'player_option_share_subtitle': return 'Share Current Subtitle';
			case 'player_option_export': return 'Create Card from Context';
			case 'player_option_audio': return 'Audio';
			case 'player_option_subtitle': return 'Subtitle';
			case 'player_option_subtitle_external': return 'External';
			case 'player_option_subtitle_none': return 'None';
			case 'player_option_select_subtitle': return 'Select Subtitle Track';
			case 'player_option_select_audio': return 'Select Audio Track';
			case 'player_option_text_filter': return 'Use Regular Expression Filter';
			case 'player_option_blur_preferences': return 'Blur Widget Preferences';
			case 'player_option_blur_use': return 'Use Blur Widget';
			case 'player_option_blur_radius': return 'Blur radius';
			case 'player_option_blur_options': return 'Set Blur Widget Color and Bluriness';
			case 'player_option_blur_reset': return 'Reset Blur Widget Size and Position';
			case 'player_align_subtitle_transcript': return 'Align Subtitle with Transcript';
			case 'player_option_subtitle_appearance': return 'Subtitle Timing and Appearance';
			case 'player_option_load_subtitles': return 'Load External Subtitles';
			case 'player_option_subtitle_delay': return 'Subtitle delay';
			case 'player_option_audio_allowance': return 'Audio allowance';
			case 'player_option_font_name': return 'Subtitle font name';
			case 'player_option_font_size': return 'Subtitle font size';
			case 'player_option_regex_filter': return 'Regular expression filter';
			case 'player_option_subtitle_background_opacity': return 'Subtitle background opacity';
			case 'player_option_subtitle_background_blur_radius': return 'Subtitle background blur radius';
			case 'player_option_outline_width': return 'Subtitle outline width';
			case 'player_option_subtitle_always_above_bottom_bar': return 'Always show subtitle above bottom bar area';
			case 'player_subtitles_transcript_empty': return 'Transcript is empty.';
			case 'player_prepare_export': return 'Preparing card...';
			case 'player_change_player_orientation': return 'Change Player Orientation';
			case 'no_current_media': return 'Play or refresh media for lyrics';
			case 'lyrics_permission_required': return 'Required permission not granted';
			case 'no_lyrics_found': return 'No lyrics found';
			case 'trending': return 'Trending';
			case 'caption_filter': return 'Filter Closed Captions';
			case 'captions_query': return 'Querying for captions';
			case 'captions_target': return 'Target language';
			case 'captions_app': return 'App language';
			case 'captions_other': return 'Other language';
			case 'captions_closed': return 'Closed captioning';
			case 'captions_auto': return 'Automatic captioning';
			case 'captions_unavailable': return 'No captioning';
			case 'captions_error': return 'Error while querying captions';
			case 'change_quality': return 'Change Quality';
			case 'closed_captions_query': return 'Querying for captions';
			case 'closed_captions_target': return 'Target language captions';
			case 'closed_captions_app': return 'App language captions';
			case 'closed_captions_other': return 'Other language captions';
			case 'closed_captions_unavailable': return 'No captions';
			case 'closed_captions_error': return 'Error while querying captions';
			case 'stream_url': return 'Stream URL';
			case 'default_option': return 'Default';
			case 'paste': return 'Paste';
			case 'select_all': return 'Select all';
			case 'lyrics_title': return 'Title';
			case 'lyrics_artist': return 'Artist';
			case 'set_media': return 'Set Media';
			case 'no_recordings_found': return 'No recordings found';
			case 'wrap_image_audio': return 'Include image/audio HTML tags on export';
			case 'server_address': return 'Server Address';
			case 'no_active_connection': return 'No active connection';
			case 'failed_server_connection': return 'Failed to connect to server';
			case 'no_text_received': return 'No text received';
			case 'text_segmentation': return 'Text Segmentation';
			case 'connect_disconnect': return 'Connect/Disconnect';
			case 'clear_text_title': return 'Clear Text';
			case 'clear_text_description': return 'This will clear all received text. Are you sure?';
			case 'close_connection_title': return 'Close Connection';
			case 'close_connection_description': return 'This will end the WebSocket connection and clear all received text. Are you sure?';
			case 'use_slow_import': return 'Slow import (use if failing)';
			case 'settings': return 'Settings';
			case 'manager': return 'Manager';
			case 'volume_button_page_turning': return 'Volume button page turning';
			case 'invert_volume_buttons': return 'Invert volume buttons';
			case 'volume_button_turning_speed': return 'Continuous scrolling speed';
			case 'extend_page_beyond_navbar': return 'Extend page beyond navigation bar';
			case 'tweaks': return 'Tweaks';
			case 'increase': return 'Increase';
			case 'decrease': return 'Decrease';
			case 'unit_milliseconds': return 'ms';
			case 'unit_pixels': return 'px';
			case 'dictionary_settings': return 'Dictionary Settings';
			case 'auto_search': return 'Auto search';
			case 'auto_search_debounce_delay': return 'Auto search debounce delay';
			case 'dictionary_font_size': return 'Dictionary font size';
			case 'close_on_export': return 'Close on Export';
			case 'close_on_export_on': return 'The Card Creator will now automatically close upon card export.';
			case 'close_on_export_off': return 'The Card Creator will no longer close upon card export.';
			case 'export_profile_empty': return 'Your export profile has no set fields and requires configuration.';
			case 'error_export_media_ankidroid': return 'There was an error in exporting media to AnkiDroid.';
			case 'error_add_note': return 'There was an error in adding a note to AnkiDroid.';
			case 'first_time_setup': return 'First-Time Setup';
			case 'first_time_setup_description': return 'Welcome to jidoujisho! Set your target language and a default profile will be tailored for you. You can change this later at anytime.';
			case 'maximum_entries': return 'Maximum dictionary entry query limit';
			case 'maximum_terms': return 'Maximum dictionary headwords in result';
			case 'use_br_tags': return 'Use line break tag instead of newline on export';
			case 'prepend_dictionary_names': return 'Prepend dictionary name in meaning';
			case 'highlight_on_tap': return 'Highlight text on tap';
			case 'no_audio_file': return 'No audio file to save.';
			case 'storage_permissions': return 'Please grant the following permissions for exporting to AnkiDroid.';
			case 'stream': return 'Stream';
			case 'network_subtitles_warning': return 'Embedded subtitles are unsupported for network streams.';
			case 'accessibility': return 'Permission is required to capture text from accessibility events.';
			case 'comments': return 'Comments';
			case 'replies': return 'Replies';
			case 'no_comments_queried': return 'No comments queried';
			case 'no_text_in_clipboard': return 'No text to display';
			case 'file_downloaded': return ({required Object name}) => 'File downloaded: ${name}';
			case 'cfhange_sort_order': return 'Change Sort Order';
			case 'login': return 'Login';
			case 'send': return 'Send';
			case 'no_messages': return 'Start a chat';
			case 'enter_message': return 'Enter message...';
			case 'clear_message_title': return 'Clear Messages';
			case 'clear_message_description': return 'This will clear all messages and start a new chat. Are you sure?';
			case 'error_chatgpt_response': return 'Request failed or rate-limited. Try again shortly or check your usage limits.';
			case 'pick_file': return 'Pick File';
			case 'open_url': return 'Open URL';
			case 'catalogs': return 'Catalogs';
			case 'name': return 'Name';
			case 'url': return 'URL';
			case 'duplicate_catalog': return 'A catalog with this URL already exists.';
			case 'no_catalogs_listed': return 'No catalogs listed';
			case 'go_back': return 'Go Back';
			case 'invalid_mokuro_file': return 'File is not a Mokuro generated HTML file.';
			case 'create_catalog': return 'Create Catalog';
			case 'adapt_ttu_theme': return 'Adapt dictionary popup to theme';
			case 'sentence_picker': return 'Sentence Picker';
			case 'field_locked': return ({required Object field}) => '${field} locked and will not clear on export while Creator is active.';
			case 'field_unlocked': return ({required Object field}) => '${field} unlocked and will clear on export.';
			case 'field_lock': return 'Lock Field';
			case 'field_unlock': return 'Unlock Field';
			case 'use_dark_theme': return 'Use dark theme';
			case 'stretch_to_fill_screen': return 'Stretch to Fill Screen';
			case 'processing_embedded_subtitles': return 'Embedded subtitles are processing. Try again later.';
			case 'transcript_playback_mode': return 'Transcript Playback Mode';
			case 'toggle_transcript_background': return 'Toggle Transcript Background';
			case 'seek': return 'Seek';
			case 'saved_tags': return 'Tags saved.';
			case 'structured_content_first': return ({required Object i}) => '${i} definitions are unsupported and were omitted.';
			case 'structured_content_second': return 'Consider a non-structured content version of this dictionary.';
			case 'missing_api_key': return 'API key not provided';
			case 'chatgpt_error': return 'There was an error in getting a response from ChatGPT.';
			case 'api_key': return 'API Key';
			case 'subtitle_delay_set': return ({required Object ms}) => 'Subtitle delay set to ${ms} ms.';
			case 'cancel': return 'Cancel';
			case 'server_port_in_use': return 'Local server port already in use';
			case 'google_fonts': return 'Google Fonts';
			case 'video_show': return 'Show video';
			case 'video_hide': return 'Hide video';
			case 'subtitle_timing_show': return 'Show subtitle timings';
			case 'subtitle_timing_hide': return 'Hide subtitle timings';
			case 'find_next': return 'Find Next';
			case 'find_previous': return 'Find Previous';
			case 'shadowing_mode': return 'Shadowing Mode';
			case 'display_settings': return 'Display Settings';
			case 'cloze': return 'Cloze';
			case 'info_standard_update': return 'New standard profile card type';
			case 'info_standard_update_content': return 'The standard profile now uses the『jidoujisho Kinomoto』 card type.\n\nYour legacy standard profile remains available for backwards compatibility.';
			case 'retrying_in.seconds': return ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
				one: 'Retrying in ${n} second...',
				other: 'Retrying in ${n} seconds...',
			);
			case 'view_replies.reply': return ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
				one: 'SHOW ${n} REPLY',
				other: 'SHOW ${n} REPLIES',
			);
			case 'manage_duplicate_checks': return 'Manage Duplicate Checks';
			case 'playback_normal': return 'Normal Playback Mode';
			case 'playback_condensed': return 'Condensed Playback Mode';
			case 'playback_auto_pause': return 'Subtitle Pause Playback Mode';
			case 'player_hardware_acceleration': return 'Hardware acceleration';
			case 'player_use_opensles': return 'OpenSL ES audio';
			case 'go_forward': return 'Go Forward';
			case 'browse': return 'Browse';
			case 'bookmark': return 'Bookmark';
			case 'add_bookmark': return 'Add Bookmark';
			case 'add_to_reading_list': return 'Add To Reading List';
			case 'reading_list_empty': return 'Reading list is empty';
			case 'reading_list_add_toast': return 'Added to reading list.';
			case 'reading_list_remove_toast': return 'Removed from the reading list.';
			case 'ad_block_hosts': return 'Ad-block hosts';
			case 'error_parsing_hosts_file': return 'Error parsing hosts file.';
			case 'double_tap_seek_duration': return 'Double tap seek duration';
			case 'player_background_play': return 'Background play';
			case 'loaded_from_cache': return 'Loaded from web archive cache.';
			case 'player_show_subtitle_in_notification': return 'Show subtitles in media notification';
			case 'subtitles_processing': return 'Subtitles are processing...';
			case 'video_unavailable': return 'Video Unavailable';
			case 'video_unavailable_content': return 'Cannot fetch streams. There may be restrictions in place that prevent watching this video.';
			case 'video_file_error': return 'Cannot Load File';
			case 'video_file_error_content': return 'Unable to load the video file. Please ensure this file exists and is located in a directory accessible by the application.';
			case 'options_appearance': return 'Appearance & theme';
			case 'options_setup_guide': return 'Setup guide';
			case 'theme_settings_title': return 'Appearance & Theme';
			case 'theme_mode_label': return 'Theme mode';
			case 'theme_mode_light': return 'Light';
			case 'theme_mode_dark': return 'Dark';
			case 'theme_mode_amoled': return 'AMOLED Black';
			case 'theme_dynamic_color': return 'Material You (Dynamic Color)';
			case 'theme_dynamic_color_subtitle': return 'Adapt app colors to your Android wallpaper';
			case 'onboarding_welcome_title': return 'Welcome to Jidousha';
			case 'onboarding_welcome_subtitle': return 'Learn languages naturally through videos, books, and instant dictionary lookups — with one-tap Anki flashcards.';
			case 'onboarding_feature_player_title': return 'Watch with Interactive Subtitles';
			case 'onboarding_feature_player_desc': return 'Play YouTube or local videos and tap any word in the subtitles to look it up immediately.';
			case 'onboarding_feature_reader_title': return 'Read Books, Manga & Web';
			case 'onboarding_feature_reader_desc': return 'Read EPUB novels, Mokuro manga, web articles, or clipboard text with a built-in pop-up dictionary.';
			case 'onboarding_feature_dictionary_title': return 'Fast Offline Dictionaries & Anki';
			case 'onboarding_feature_dictionary_desc': return 'Import Yomichan or Migaku dictionaries and mine flashcards directly into AnkiDroid.';
			case 'onboarding_language_title': return 'Choose Your Languages';
			case 'onboarding_language_subtitle': return 'Pick the app display language and the language you want to learn.';
			case 'onboarding_dictionary_title': return 'Install a Dictionary';
			case 'onboarding_dictionary_subtitle': return 'Jidousha uses offline dictionaries (Yomichan / Migaku .zip) so word lookups work anywhere, even without internet.';
			case 'onboarding_dictionary_installed': return ({required Object count}) => '${count} dictionary(ies) installed';
			case 'onboarding_dictionary_none': return 'No dictionaries installed yet';
			case 'onboarding_dictionary_import_btn': return 'Import Dictionary Now';
			case 'onboarding_dictionary_tip': return 'Tip: Download a free Yomichan dictionary (such as JMdict for Japanese) as a .zip file, then import it here or later from the menu.';
			case 'onboarding_anki_title': return 'Connect AnkiDroid (Optional)';
			case 'onboarding_anki_subtitle': return 'Grant AnkiDroid API permission so Jidousha can export vocabulary, screenshots, and audio straight to your decks.';
			case 'onboarding_anki_status_connected': return 'AnkiDroid connected & ready';
			case 'onboarding_anki_status_permission_needed': return 'AnkiDroid detected — tap below to grant permission';
			case 'onboarding_anki_status_not_installed': return 'AnkiDroid not detected (you can install it anytime)';
			case 'onboarding_anki_grant_btn': return 'Grant AnkiDroid Permission';
			case 'onboarding_anki_recheck_btn': return 'Check Connection Again';
			case 'onboarding_theme_title': return 'Personalize Your Look';
			case 'onboarding_theme_subtitle': return 'Choose your preferred Material 3 theme. You can change this anytime from the top menu.';
			case 'onboarding_next': return 'Next';
			case 'onboarding_back': return 'Back';
			case 'onboarding_skip': return 'Skip';
			case 'onboarding_finish': return 'Start Learning';
			case 'onboarding_step_indicator': return ({required Object current, required Object total}) => 'Step ${current} of ${total}';
			case 'home_quickstart_title': return 'Getting Started';
			case 'home_dict_no_dicts_title': return 'No dictionary installed yet';
			case 'home_dict_no_dicts_desc': return 'Import a Yomichan or Migaku dictionary (.zip) to start looking up words.';
			case 'home_dict_ready_title': return 'Ready to look up words';
			case 'home_dict_ready_desc': return 'Tap the search bar above to look up any word, kanji, or reading in your installed dictionaries.';
			case 'home_action_search_word': return 'Search Dictionary';
			case 'home_action_manage_dicts': return 'Manage Dictionaries';
			case 'home_action_create_card': return 'Create Anki Card';
			case 'home_action_setup_guide': return 'Setup Guide';
			case 'home_player_empty_title': return 'Start Watching & Mining';
			case 'home_player_empty_desc': return 'Open a video from YouTube, local storage, or a network stream. Tap any word in the subtitles for instant definitions.';
			case 'home_player_action_launch': return 'Open Active Source';
			case 'home_player_action_switch': return 'Switch Video Source';
			case 'home_reader_empty_title': return 'Start Reading with Pop-up Dictionary';
			case 'home_reader_empty_desc': return 'Read EPUB books, Mokuro manga, web pages, or clipboard text. Tap or select any word to look it up and make flashcards.';
			case 'home_reader_action_launch': return 'Open Active Reader';
			case 'home_reader_action_switch': return 'Switch Reader Source';
			case 'active_source_label': return ({required Object source}) => 'Active source: ${source}';
			default: return null;
		}
	}
}

extension on _StringsId {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'dictionary_media_type': return 'Kamus';
			case 'player_media_type': return 'Pemutar';
			case 'reader_media_type': return 'Pembaca';
			case 'viewer_media_type': return 'Penampil';
			case 'back': return 'Kembali';
			case 'search': return 'Cari';
			case 'search_ellipsis': return 'Cari kata...';
			case 'show_more': return 'Tampilkan Lebih Banyak';
			case 'show_menu': return 'Tampilkan Menu';
			case 'stash': return 'Simpan';
			case 'pick_image': return 'Pilih Gambar';
			case 'undo': return 'Urungkan';
			case 'copy': return 'Salin';
			case 'clear': return 'Bersihkan';
			case 'creator': return 'Pembuat Kartu';
			case 'share': return 'Bagikan';
			case 'resume_last_media': return 'Lanjutkan Media Terakhir';
			case 'change_source': return 'Ganti Sumber';
			case 'launch_source': return 'Buka Sumber';
			case 'card_creator': return 'Pembuat Kartu';
			case 'target_language': return 'Bahasa target';
			case 'show_options': return 'Tampilkan Opsi';
			case 'switch_profiles': return 'Ganti Profil';
			case 'dictionaries': return 'Kamus';
			case 'enhancements': return 'Peningkatan';
			case 'app_locale': return 'Bahasa aplikasi';
			case 'app_locale_warning': return 'Addon dan peningkatan komunitas dikelola oleh pengembang masing-masing sehingga mungkin tampil dalam bahasa aslinya.';
			case 'dialog_play': return 'PUTAR';
			case 'dialog_read': return 'BACA';
			case 'dialog_view': return 'LIHAT';
			case 'dialog_edit': return 'UBAH';
			case 'dialog_export': return 'EKSPOR';
			case 'dialog_import': return 'IMPOR';
			case 'dialog_close': return 'TUTUP';
			case 'dialog_clear': return 'BERSIHKAN';
			case 'dialog_create': return 'BUAT';
			case 'dialog_delete': return 'HAPUS';
			case 'dialog_cancel': return 'BATAL';
			case 'dialog_select': return 'PILIH';
			case 'dialog_stash': return 'SIMPAN';
			case 'dialog_search': return 'CARI';
			case 'dialog_exit': return 'KELUAR';
			case 'dialog_share': return 'BAGIKAN';
			case 'dialog_pop': return 'KELUARKAN';
			case 'dialog_save': return 'SIMPAN';
			case 'dialog_set': return 'ATUR';
			case 'dialog_browse': return 'JELAJAHI';
			case 'dialog_channel': return 'KANAL';
			case 'dialog_directory': return 'DIREKTORI';
			case 'dialog_crop': return 'POTONG';
			case 'dialog_connect': return 'HUBUNGKAN';
			case 'dialog_append': return 'TAMBAHKAN';
			case 'dialog_record': return 'REKAM';
			case 'dialog_manage': return 'KELOLA';
			case 'dialog_stop': return 'BERHENTI';
			case 'dialog_done': return 'SELESAI';
			case 'reset': return 'Atur Ulang';
			case 'dialog_launch_ankidroid': return 'BUKA ANKIDROID';
			case 'media_item_delete_confirmation': return 'Item ini akan dihapus dari riwayat. Apakah kamu yakin?';
			case 'dictionaries_delete_confirmation': return 'Menghapus kamus juga akan menghapus semua riwayat pencarian kamus. Apakah kamu yakin?';
			case 'mappings_delete_confirmation': return 'Profil ini akan dihapus. Apakah kamu yakin?';
			case 'catalog_delete_confirmation': return 'Katalog ini akan dihapus. Apakah kamu yakin?';
			case 'dictionaries_deleting_data': return 'Menghapus data kamus...';
			case 'dictionaries_menu_empty': return 'Impor kamus untuk mulai menggunakan';
			case 'options_theme_light': return 'Gunakan tema terang';
			case 'options_theme_dark': return 'Gunakan tema gelap';
			case 'options_appearance': return 'Tampilan & tema';
			case 'options_setup_guide': return 'Panduan setup awal';
			case 'options_incognito_on': return 'Aktifkan mode penyamaran';
			case 'options_incognito_off': return 'Matikan mode penyamaran';
			case 'options_dictionaries': return 'Kelola kamus';
			case 'options_profiles': return 'Profil ekspor';
			case 'options_enhancements': return 'Peningkatan pengguna';
			case 'options_language': return 'Pengaturan bahasa';
			case 'options_github': return 'Lihat repositori di GitHub';
			case 'options_attribution': return 'Lisensi dan atribusi';
			case 'options_copy': return 'Salin';
			case 'options_collapse': return 'Tutup';
			case 'options_expand': return 'Perluas';
			case 'options_delete': return 'Hapus';
			case 'options_show': return 'Tampilkan';
			case 'options_hide': return 'Sembunyikan';
			case 'options_edit': return 'Ubah';
			case 'info_empty_home_tab': return 'Riwayat masih kosong';
			case 'delete_in_progress': return 'Sedang menghapus';
			case 'import_format': return 'Format impor';
			case 'import_in_progress': return 'Sedang mengimpor';
			case 'import_start': return 'Menyiapkan impor...';
			case 'import_clean': return 'Membersihkan ruang kerja...';
			case 'import_extract_count': return ({required Object n}) => 'Mengekstrak ${n} berkas...';
			case 'import_extract': return 'Mengekstrak berkas...';
			case 'import_name': return ({required Object name}) => 'Mengimpor 『${name}』...';
			case 'import_entries': return 'Memproses entri...';
			case 'import_found_entry': return ({required Object count}) => 'Ditemukan ${count} entri...';
			case 'import_found_tag': return ({required Object count}) => 'Ditemukan ${count} tag...';
			case 'import_found_frequency': return ({required Object count}) => 'Ditemukan ${count} entri frekuensi...';
			case 'import_found_pitch': return ({required Object count}) => 'Ditemukan ${count} entri aksen nada...';
			case 'import_write_entry': return ({required Object count, required Object total}) => 'Menulis entri:\n${count} / ${total}';
			case 'import_write_tag': return ({required Object count, required Object total}) => 'Menulis tag:\n${count} / ${total}';
			case 'cancel': return 'Batal';
			case 'display_settings': return 'Pengaturan Tampilan';
			case 'theme_settings_title': return 'Tampilan & Tema';
			case 'theme_mode_label': return 'Mode tema';
			case 'theme_mode_light': return 'Terang';
			case 'theme_mode_dark': return 'Gelap';
			case 'theme_mode_amoled': return 'Hitam AMOLED';
			case 'theme_dynamic_color': return 'Material You (Warna Dinamis)';
			case 'theme_dynamic_color_subtitle': return 'Sesuaikan warna aplikasi dengan wallpaper Android';
			case 'onboarding_welcome_title': return 'Selamat Datang di Jidousha';
			case 'onboarding_welcome_subtitle': return 'Belajar bahasa secara alami lewat video, buku, dan kamus instan — langsung jadi kartu Anki dalam satu ketukan.';
			case 'onboarding_feature_player_title': return 'Tonton dengan Subtitle Interaktif';
			case 'onboarding_feature_player_desc': return 'Putar video YouTube atau lokal lalu ketuk kata apa pun di subtitle untuk melihat artinya seketika.';
			case 'onboarding_feature_reader_title': return 'Baca Buku, Manga & Web';
			case 'onboarding_feature_reader_desc': return 'Baca novel EPUB, manga Mokuro, artikel web, atau teks clipboard dengan kamus pop-up terintegrasi.';
			case 'onboarding_feature_dictionary_title': return 'Kamus Offline Cepat & Anki';
			case 'onboarding_feature_dictionary_desc': return 'Impor kamus Yomichan atau Migaku dan buat kartu belajar langsung ke AnkiDroid.';
			case 'onboarding_language_title': return 'Pilih Bahasa';
			case 'onboarding_language_subtitle': return 'Pilih bahasa tampilan aplikasi dan bahasa target yang ingin kamu pelajari.';
			case 'onboarding_dictionary_title': return 'Pasang Kamus';
			case 'onboarding_dictionary_subtitle': return 'Jidousha menggunakan kamus offline (format .zip Yomichan / Migaku) agar pencarian kata bekerja cepat kapan saja, bahkan tanpa internet.';
			case 'onboarding_dictionary_installed': return ({required Object count}) => '${count} kamus sudah terpasang';
			case 'onboarding_dictionary_none': return 'Belum ada kamus terpasang';
			case 'onboarding_dictionary_import_btn': return 'Impor Kamus Sekarang';
			case 'onboarding_dictionary_tip': return 'Tips: Unduh kamus Yomichan gratis (seperti JMdict untuk bahasa Jepang) dalam format .zip, lalu impor di sini atau nanti lewat menu.';
			case 'onboarding_anki_title': return 'Hubungkan AnkiDroid (Opsional)';
			case 'onboarding_anki_subtitle': return 'Berikan izin API AnkiDroid agar Jidousha bisa mengekspor kosakata, tangkapan layar, dan audio langsung ke deck milikmu.';
			case 'onboarding_anki_status_connected': return 'AnkiDroid terhubung & siap digunakan';
			case 'onboarding_anki_status_permission_needed': return 'AnkiDroid terdeteksi — ketuk di bawah untuk memberi izin';
			case 'onboarding_anki_status_not_installed': return 'AnkiDroid belum terpasang (bisa dipasang kapan saja nanti)';
			case 'onboarding_anki_grant_btn': return 'Berikan Izin AnkiDroid';
			case 'onboarding_anki_recheck_btn': return 'Cek Koneksi Lagi';
			case 'onboarding_theme_title': return 'Atur Tampilan';
			case 'onboarding_theme_subtitle': return 'Pilih tema Material 3 favoritmu. Kamu bisa mengubahnya kapan saja lewat menu di pojok kanan atas.';
			case 'onboarding_next': return 'Lanjut';
			case 'onboarding_back': return 'Kembali';
			case 'onboarding_skip': return 'Lewati';
			case 'onboarding_finish': return 'Mulai Belajar';
			case 'onboarding_step_indicator': return ({required Object current, required Object total}) => 'Langkah ${current} dari ${total}';
			case 'home_quickstart_title': return 'Mulai Belajar';
			case 'home_dict_no_dicts_title': return 'Belum ada kamus terpasang';
			case 'home_dict_no_dicts_desc': return 'Impor kamus Yomichan atau Migaku (.zip) agar kamu bisa mulai mencari arti kata.';
			case 'home_dict_ready_title': return 'Siap mencari kosakata';
			case 'home_dict_ready_desc': return 'Ketuk kolom pencarian di atas untuk mencari kata, kanji, atau bacaan di kamus yang sudah terpasang.';
			case 'home_action_search_word': return 'Cari di Kamus';
			case 'home_action_manage_dicts': return 'Kelola Kamus';
			case 'home_action_create_card': return 'Buat Kartu Anki';
			case 'home_action_setup_guide': return 'Panduan Setup';
			case 'home_player_empty_title': return 'Mulai Menonton & Belajar';
			case 'home_player_empty_desc': return 'Buka video dari YouTube, penyimpanan lokal, atau stream jaringan. Ketuk kata apa pun di subtitle untuk melihat artinya seketika.';
			case 'home_player_action_launch': return 'Buka Sumber Aktif';
			case 'home_player_action_switch': return 'Ganti Sumber Video';
			case 'home_reader_empty_title': return 'Mulai Membaca dengan Kamus Pop-up';
			case 'home_reader_empty_desc': return 'Baca buku EPUB, manga Mokuro, halaman web, atau teks clipboard. Ketuk atau pilih kata untuk melihat artinya dan membuat kartu belajar.';
			case 'home_reader_action_launch': return 'Buka Pembaca Aktif';
			case 'home_reader_action_switch': return 'Ganti Sumber Bacaan';
			case 'active_source_label': return ({required Object source}) => 'Sumber aktif: ${source}';
			default: return null;
		}
	}
}
