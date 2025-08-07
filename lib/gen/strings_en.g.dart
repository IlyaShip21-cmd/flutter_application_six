///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations implements BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Tears Of Steel'
	String get tears_of_steel => 'Tears Of Steel';

	/// en: 'Sintel'
	String get sintel => 'Sintel';

	/// en: 'Big Buck Bunny'
	String get big_buck_bunny => 'Big Buck Bunny';

	/// en: 'Elephant Dream'
	String get elephant_dream => 'Elephant Dream';

	/// en: 'HD Video Player'
	String get hd_video_player => 'HD Video Player';

	/// en: 'HD'
	String get hd => 'HD';

	/// en: 'Mute'
	String get mute => 'Mute';

	/// en: 'Unmute'
	String get unmute => 'Unmute';

	/// en: 'Volume'
	String get volume => 'Volume';

	/// en: 'Could not upload video'
	String get could_not_upload_video => 'Could not upload video';
}

/// Flat map(s) containing all translations.
/// Only for edge cases! For simple maps, use the map function of this library.
extension on Translations {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'tears_of_steel': return 'Tears Of Steel';
			case 'sintel': return 'Sintel';
			case 'big_buck_bunny': return 'Big Buck Bunny';
			case 'elephant_dream': return 'Elephant Dream';
			case 'hd_video_player': return 'HD Video Player';
			case 'hd': return 'HD';
			case 'mute': return 'Mute';
			case 'unmute': return 'Unmute';
			case 'volume': return 'Volume';
			case 'could_not_upload_video': return 'Could not upload video';
			default: return null;
		}
	}
}

