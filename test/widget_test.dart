import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio_flutter/core/constant.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/bd_analog_clock_widget.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/moving_globe_widget.dart';
import 'package:my_portfolio_flutter/main.dart';

void main() {
  setUpAll(() {
    HttpOverrides.global = _MockAssetHttpOverrides();
  });

  testWidgets('Desktop portfolio renders sections, filters, and toggles theme', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Hero copy and CTAs
    expect(find.text(Constant.fullName), findsWidgets);
    expect(find.text(Constant.roleTitle), findsWidgets);
    expect(find.text('Explore Selected Work'), findsOneWidget);
    expect(find.text('Download Resume'), findsOneWidget);
    expect(find.text('Java'), findsOneWidget);
    expect(find.text('Spring Boot'), findsOneWidget);
    expect(find.text('PostgreSQL'), findsOneWidget);
    expect(find.text('Xcode'), findsOneWidget);
    expect(find.text('Antigravity'), findsOneWidget);
    expect(find.byType(BdAnalogClockCard), findsOneWidget);
    expect(find.byType(MovingGlobeCard), findsOneWidget);

    // Editorial section eyebrows
    expect(find.text('01 / ABOUT'), findsOneWidget);
    expect(find.text('02 / EXPERIENCE'), findsOneWidget);
    expect(find.text('03 / SELECTED WORK'), findsOneWidget);
    expect(find.text('04 / CONTACT'), findsOneWidget);

    // Theme toggle switches from dark to light mode
    final toggleFinder = find.byIcon(Icons.light_mode_outlined);
    expect(toggleFinder, findsOneWidget);
    await tester.tap(toggleFinder);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
  });

  testWidgets('Mobile portfolio renders without layout overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text(Constant.fullName), findsWidgets);
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
  });

  test('MoonPhaseInfo computes accurate new and full moon phases', () {
    final newMoon = MoonPhaseInfo.fromUtc(DateTime.utc(2000, 1, 6, 18, 14));
    expect(newMoon.name, 'New Moon');
    expect(newMoon.illuminationPercent, 0);

    final fullMoon = MoonPhaseInfo.fromUtc(
      DateTime.utc(2000, 1, 6, 18, 14).add(const Duration(days: 14, hours: 18)),
    );
    expect(fullMoon.name, 'Full Moon');
    expect(fullMoon.illuminationPercent, greaterThanOrEqualTo(99));
  });
}

class _MockAssetHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _MockHttpClient();
}

class _MockHttpClient implements HttpClient {
  static final _transparentPng = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
  );
  static final _minimalSvg = utf8.encode(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1 1"></svg>',
  );

  @override
  bool autoUncompress = true;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    final isSvg = url.path.toLowerCase().endsWith('.svg');
    return _MockHttpClientRequest(isSvg ? _minimalSvg : _transparentPng);
  }

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) => getUrl(url);

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockHttpClientRequest implements HttpClientRequest {
  _MockHttpClientRequest(this._bytes);

  final List<int> _bytes;

  @override
  final HttpHeaders headers = _MockHttpHeaders();

  @override
  bool followRedirects = true;

  @override
  int maxRedirects = 5;

  @override
  bool persistentConnection = false;

  @override
  int contentLength = -1;

  @override
  Future<void> addStream(Stream<List<int>> stream) async {
    await stream.drain<void>();
  }

  @override
  Future<HttpClientResponse> close() async => _MockHttpClientResponse(_bytes);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockHttpClientResponse extends Stream<List<int>>
    implements HttpClientResponse {
  _MockHttpClientResponse(this._bytes);

  final List<int> _bytes;

  @override
  int get statusCode => 200;

  @override
  String get reasonPhrase => 'OK';

  @override
  bool get isRedirect => false;

  @override
  List<RedirectInfo> get redirects => const [];

  @override
  final HttpHeaders headers = _MockHttpHeaders();

  @override
  bool get persistentConnection => false;

  @override
  int get contentLength => _bytes.length;

  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return Stream<List<int>>.fromIterable([_bytes]).listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockHttpHeaders implements HttpHeaders {
  @override
  void add(String name, Object value, {bool preserveHeaderCase = false}) {}

  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {}

  @override
  void forEach(void Function(String name, List<String> values) action) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
