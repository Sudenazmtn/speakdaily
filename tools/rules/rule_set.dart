/// SpeakDaily kod kuralları (bkz. `.claude/skills/speakdaily-*`, kural tablosu:
/// `speakdaily-rules-ci` § 17.1).
///
/// Buradaki kurallar makineyle kontrol edilebilen kısımdır; yargı gerektiren
/// kurallar (cubit kapsamı, 4 durum, domain state'in yeri…)
/// skill'iyle gözden geçirilir (`speakdaily-pr-check`).
library;

enum Severity { error, warning }

/// Satır bazlı kural: [pattern] eşleşen her satır bir ihlaldir.
final class LineRule {
  const new({
    required this.id,
    required this.pattern,
    required this.message,
    required this.section,
    this.severity = Severity.error,
    this.allowedPaths = const [],
    this.onlyPaths = const [],
  });

  final String id;
  final RegExp pattern;
  final String message;

  /// SKILL.md bölümü (ör. `§ 9A`).
  final String section;
  final Severity severity;

  /// Bu yolları içeren dosyalar kuraldan muaftır (ör. kaynak dosyası).
  final List<String> allowedPaths;

  /// Boş değilse kural yalnızca bu yolları içeren dosyalara uygulanır.
  final List<String> onlyPaths;

  bool appliesTo(String path) {
    if (allowedPaths.any(path.contains)) return false;
    return onlyPaths.isEmpty || onlyPaths.any(path.contains);
  }
}

const _components = 'lib/product/components/';
const _theme = 'lib/product/init/theme/';
const _constants = 'lib/product/utils/constants/';
const _services = 'lib/product/services/';

final List<LineRule> lineRules = [
  // ── § 8 Design token'ları
  LineRule(
    id: 'edge-insets-literal',
    pattern: RegExp(r'EdgeInsets\.(all|symmetric|only|fromLTRB)\(\s*[\d.]'),
    message: 'Sayısal EdgeInsets yerine AppPaddings kullanın.',
    section: '§ 8.2',
    allowedPaths: [_constants],
  ),
  LineRule(
    id: 'border-radius-literal',
    pattern: RegExp(r'BorderRadius\.circular\(|Radius\.circular\(\s*\d'),
    message: 'BorderRadius/Radius literal yerine AppRadius kullanın.',
    section: '§ 8.3',
    allowedPaths: [_constants, _components],
  ),
  LineRule(
    id: 'color-literal',
    pattern: RegExp(r'\bColor\(0x|Color\.fromARGB\(|Color\.fromRGBO\('),
    message: 'Renk literal yerine AppColors kullanın.',
    section: '§ 8.5',
    allowedPaths: [_constants, _theme],
  ),
  LineRule(
    id: 'sized-box-literal',
    pattern: RegExp(r'SizedBox\((height|width):\s*\d'),
    message: 'SizedBox ölçüsü için AppSizes kullanın.',
    section: '§ 8.4',
  ),
  // ── § 9A Ortak UI katmanı
  LineRule(
    id: 'text-style',
    pattern: RegExp(r'\bTextStyle\(|\bfontSize:'),
    message: 'TextStyle/fontSize yerine context.textTheme.<slot> kullanın.',
    section: '§ 9A',
    allowedPaths: [_components, _theme],
  ),
  LineRule(
    id: 'box-shadow',
    pattern: RegExp(r'\bBoxShadow\('),
    message: 'BoxShadow yerine AppShadows kullanın.',
    section: '§ 9A',
    allowedPaths: [_components, _constants],
  ),
  LineRule(
    id: 'snack-bar',
    pattern: RegExp(
      r'ScaffoldMessenger|\bSnackBar\(|\.notify\(|showAppSnackBar',
    ),
    message: 'Snackbar için AppSnackBar.info/success/error kullanın.',
    section: '§ 9A',
    allowedPaths: [_components, 'lib/product/utils/helpers/app_messenger'],
  ),
  LineRule(
    id: 'show-dialog',
    pattern: RegExp(r'\bshowDialog(<[^>]*>)?\(|\bAlertDialog\('),
    message: 'Dialog açmak için AppDialog.* kullanın.',
    section: '§ 9A',
    allowedPaths: [_components],
  ),
  LineRule(
    id: 'bottom-sheet',
    pattern: RegExp(r'\bshowModalBottomSheet(<[^>]*>)?\('),
    message: 'Bottom sheet için AppSheet.show/select kullanın.',
    section: '§ 9A',
    allowedPaths: [_components],
  ),
  LineRule(
    id: 'date-time-picker',
    pattern: RegExp(r'\bshowDatePicker\(|\bshowTimePicker\('),
    message: 'Tarih/saat seçimi için AppPicker kullanın.',
    section: '§ 9A',
    allowedPaths: [_components],
  ),
  LineRule(
    id: 'progress-indicator',
    pattern: RegExp(r'\bCircularProgressIndicator\('),
    message: 'AppLoadingIndicator ya da LoadingShimmer kullanın.',
    section: '§ 9A',
    allowedPaths: [_components],
  ),
  LineRule(
    id: 'button-style-from',
    pattern: RegExp(r'(?<!IconButton)\.styleFrom\('),
    message: 'Butonlar için AppButton kullanın; styleFrom yalnızca temada.',
    section: '§ 9A',
    allowedPaths: [_components, _theme],
  ),
  LineRule(
    id: 'date-format',
    pattern: RegExp(r'\bDateFormat\('),
    message: 'Tarih biçimi için AppDateFormat uzantılarını kullanın.',
    section: '§ 9A',
    allowedPaths: ['lib/product/utils/formatters/'],
  ),
  LineRule(
    id: 'launcher',
    pattern: RegExp(r'\blaunchUrl\(|\bMapLauncher\.'),
    message: 'Dış uygulama açmak için AppLauncher kullanın.',
    section: '§ 9A',
    allowedPaths: ['lib/product/utils/launchers/'],
  ),
  LineRule(
    id: 'local-constant',
    pattern: RegExp(r'^\s*static const\b(?! String path\b)'),
    message: 'Sabiti utils/constants/ altındaki konu dosyasına taşıyın.',
    section: '§ 8.4',
    onlyPaths: ['lib/features/', _components, _services],
    allowedPaths: ['lib/product/services/ai/conversation_prompts.dart'],
  ),
  LineRule(
    id: 'curve-literal',
    pattern: RegExp(r'(?<!App)\bCurves\.'),
    message: 'Animasyon eğrisi için AppCurves kullanın.',
    section: '§ 8.4',
    allowedPaths: [_constants],
  ),
  LineRule(
    id: 'log-tag-literal',
    pattern: RegExp(r"""\breason:\s*['"]"""),
    message: 'Hata etiketi için AppLogTags kullanın.',
    section: '§ 13.2',
  ),
  // ── § 4.3 Ekran dosyasında mantık olmaz
  LineRule(
    id: 'view-logic',
    pattern: RegExp(
      r'\)\s*async\b|\bTextEditingController\(|\bGlobalKey<|'
      r'\bsetState\(|\bDIManager\.',
    ),
    message: 'Mantığı cubit, mixin/ ya da widget/ dosyasına taşıyın.',
    section: '§ 4.3.2',
    onlyPaths: ['/view/'],
  ),
  // ── § 5 Widget kuralları
  LineRule(
    id: 'build-method',
    pattern: RegExp(r'\bWidget\s+_build[A-Z]\w*\('),
    message: 'Widget döndüren metot yerine ayrı bir widget sınıfı yazın.',
    section: '§ 5.4',
  ),
  LineRule(
    id: 'non-final-class',
    pattern: RegExp(
      r'^class \w+ extends (StatelessWidget|StatefulWidget|State<)',
    ),
    message: 'Widget ve State sınıfları final class olmalı.',
    section: '§ 5.3',
  ),
  // ── § 7 / § 10 / § 12 Mimari
  LineRule(
    id: 'service-constructor',
    pattern: RegExp(r'\b[A-Z]\w*Service\(\)'),
    message: 'Servisi kurmayın; DIManager.xService kullanın.',
    section: '§ 7.2',
    allowedPaths: [_services, 'lib/product/init/di/'],
  ),
  LineRule(
    id: 'firebase-outside-services',
    pattern: RegExp(
      r'\b(FirebaseFirestore|FirebaseAuth|FirebaseRemoteConfig|'
      r'FirebaseAppCheck|FirebaseCrashlytics)\.instance|'
      r'\bFirebaseAI\.(googleAI|vertexAI)\(',
    ),
    message: 'Firebase SDK yalnızca product/services/ altında çağrılır.',
    section: '§ 12.1',
    allowedPaths: [
      _services,
      'lib/product/init/firebase/',
      'lib/product/utils/error/crashlytics_error_reporter.dart',
    ],
  ),
  LineRule(
    id: 'voice-plugin-outside-services',
    pattern: RegExp(r'\b(SpeechToText|FlutterTts)\(\)'),
    message: 'Ses eklentileri yalnızca SpeechService uygulamasında kurulur.',
    section: '§ 20.1',
    allowedPaths: ['lib/product/services/speech/'],
  ),
  LineRule(
    id: 'generative-model-outside-ai',
    pattern: RegExp(r'\.generativeModel\(|\bstartChat\('),
    message: 'Gemini modeli yalnızca product/services/ai/ altında kurulur.',
    section: '§ 20.2',
    allowedPaths: ['lib/product/services/ai/'],
  ),
  LineRule(
    id: 'navigator-push',
    pattern: RegExp(
      r'Navigator\.(push|of\([^)]*\)\.push)|\bMaterialPageRoute\(',
    ),
    message: 'Typed route kullanın (XRoute().push(context)).',
    section: '§ 10',
    allowedPaths: [_components],
  ),
  LineRule(
    id: 'part-directive',
    pattern: RegExp(r"^part '(?![^']*\.(g|freezed)\.dart')"),
    message: 'Dosyayı part ile bölmeyin; ayrı library yapın.',
    section: '§ 4A.2',
    allowedPaths: ['lib/product/init/router/app_routes.dart'],
  ),
  // ── Uyarılar (yargı gerektirir; PR'ı kırmaz)
  LineRule(
    id: 'hardcoded-text',
    pattern: RegExp(r"""\bText\(\s*['"][^'"$]*[A-Za-zÇĞİÖŞÜçğıöşü]{2}"""),
    message: 'Kullanıcıya görünen metin LocaleKeys ile TR ve EN olmalı.',
    section: '§ 14',
    severity: Severity.warning,
  ),
  LineRule(
    id: 'unawaited',
    pattern: RegExp(r'\bunawaited\('),
    message: 'unawaited yalnızca § 7.4 izinli durumlarda; gerekçe yazın.',
    section: '§ 7.4',
    severity: Severity.warning,
  ),
];

/// Dosya bazlı sınır (§ 4A).
const int maxFileLines = 300;

/// Generated dosyalar kontrol dışıdır.
bool isGenerated(String path) =>
    path.endsWith('.g.dart') ||
    path.endsWith('.freezed.dart') ||
    path.contains('firebase_options');

/// `// rules-ignore: id1, id2 — gerekçe` aynı satırda ya da bir üstünde.
final RegExp ignoreComment = RegExp(r'//\s*rules-ignore:\s*([\w\-, ]+)');
