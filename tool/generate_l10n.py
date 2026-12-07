#!/usr/bin/env python3
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
L10N_DIR = os.path.join(ROOT, 'lib', 'l10n')
GEN_DIR = os.path.join(ROOT, 'lib', 'generated')
INTL_DIR = os.path.join(GEN_DIR, 'intl')


def dart_str(s: str) -> str:
    s = s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$').replace('\n', '\\n')
    return f"'{s}'"


def extract_placeholders(en_val: str, meta: dict) -> list[str]:
    if meta and 'placeholders' in meta and isinstance(meta['placeholders'], dict):
        return list(meta['placeholders'].keys())
    return list(dict.fromkeys(re.findall(r'\{([a-zA-Z_][a-zA-Z0-9_]*)\}', en_val)))


def format_msg_expr(template: str, placeholders: list[str]) -> str:
    if not placeholders:
        return dart_str(template)
    # Build Dart string with ${arg} interpolation
    parts = re.split(r'(\{[a-zA-Z_][a-zA-Z0-9_]*\})', template)
    out = []
    for part in parts:
        if part.startswith('{') and part.endswith('}') and part[1:-1] in placeholders:
            name = part[1:-1]
            out.append(f'${{{name}}}')
        else:
            escaped = part.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$').replace('\n', '\\n')
            out.append(escaped)
    return "'" + ''.join(out) + "'"


def generate():
    with open(os.path.join(L10N_DIR, 'intl_en.arb'), 'r', encoding='utf-8') as f:
        en_arb = json.load(f)
    with open(os.path.join(L10N_DIR, 'intl_ko.arb'), 'r', encoding='utf-8') as f:
        ko_arb = json.load(f)

    keys = [k for k in en_arb.keys() if not k.startswith('@')]

    # Generate l10n.dart
    members = []
    for k in keys:
        en_val = en_arb[k]
        meta = en_arb.get(f'@{k}', {})
        placeholders = extract_placeholders(en_val, meta)
        if not placeholders:
            members.append(
                f"  String get {k} => Intl.message(\n"
                f"    {dart_str(en_val)},\n"
                f"    name: '{k}',\n"
                f"    desc: '',\n"
                f"  );"
            )
        else:
            params = ', '.join(f'Object {p}' for p in placeholders)
            args = ', '.join(placeholders)
            expr = format_msg_expr(en_val, placeholders)
            members.append(
                f"  String {k}({params}) => Intl.message(\n"
                f"    {expr},\n"
                f"    name: '{k}',\n"
                f"    desc: '',\n"
                f"    args: [{args}],\n"
                f"  );"
            )

    l10n_dart = f"""// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {{
  S();

  static S? _current;

  static S get current => _current ?? S();

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {{
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {{
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;
      return instance;
    }});
  }}

  static S of(BuildContext context) => S.maybeOf(context) ?? S.current;

  static S? maybeOf(BuildContext context) {{
    return Localizations.of<S>(context, S);
  }}

{chr(10).join(members)}
}}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {{
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {{
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ko'),
    ];
  }}

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {{
    for (var supportedLocale in supportedLocales) {{
      if (supportedLocale.languageCode == locale.languageCode) {{
        return true;
      }}
    }}
    return false;
  }}
}}
"""
    with open(os.path.join(GEN_DIR, 'l10n.dart'), 'w', encoding='utf-8') as f:
        f.write(l10n_dart)

    # Generate messages_en.dart and messages_ko.dart
    for loc, arb in [('en', en_arb), ('ko', ko_arb)]:
        entries = []
        for k in keys:
            val = arb.get(k, en_arb[k])
            meta = en_arb.get(f'@{k}', {})
            placeholders = extract_placeholders(en_arb[k], meta)
            if not placeholders:
                entries.append(f"    '{k}': MessageLookupByLibrary.simpleMessage({dart_str(val)}),")
            else:
                params = ', '.join(placeholders)
                expr = format_msg_expr(val, placeholders)
                entries.append(f"    '{k}': ({params}) => {expr},")

        msg_dart = f"""// DO NOT EDIT. This is code generated via tool/generate_l10n.py
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {{
  String get localeName => '{loc}';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{{
{chr(10).join(entries)}
  }};
}}
"""
        with open(os.path.join(INTL_DIR, f'messages_{loc}.dart'), 'w', encoding='utf-8') as f:
            f.write(msg_dart)

    # Generate messages_all.dart
    messages_all = """// DO NOT EDIT. This is code generated via tool/generate_l10n.py
// ignore_for_file:implementation_imports, file_names, unnecessary_new
// ignore_for_file:unnecessary_brace_in_string_interps, directives_ordering
// ignore_for_file:argument_type_not_assignable, invalid_assignment
// ignore_for_file:prefer_single_quotes, prefer_generic_function_type_aliases
// ignore_for_file:comment_references

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';
import 'package:intl/src/intl_helpers.dart';

import 'messages_en.dart' as messages_en;
import 'messages_ko.dart' as messages_ko;

typedef Future<dynamic> LibraryLoader();
Map<String, LibraryLoader> _deferredLibraries = {
  'en': () => new SynchronousFuture(null),
  'ko': () => new SynchronousFuture(null),
};

MessageLookupByLibrary? _findExact(String localeName) {
  switch (localeName) {
    case 'en':
      return messages_en.messages;
    case 'ko':
      return messages_ko.messages;
    default:
      return null;
  }
}

Future<bool> initializeMessages(String localeName) {
  var availableLocale = Intl.verifiedLocale(
    localeName,
    (locale) => _deferredLibraries[locale] != null,
    onFailure: (_) => null,
  );
  if (availableLocale == null) {
    return new SynchronousFuture(false);
  }
  var lib = _deferredLibraries[availableLocale];
  lib == null ? new SynchronousFuture(false) : lib();
  initializeInternalMessageLookup(() => new CompositeMessageLookup());
  messageLookup.addLocale(availableLocale, _findGeneratedMessagesFor);
  return new SynchronousFuture(true);
}

bool _messagesExistFor(String locale) {
  try {
    return _findExact(locale) != null;
  } catch (e) {
    return false;
  }
}

MessageLookupByLibrary? _findGeneratedMessagesFor(String locale) {
  var actualLocale = Intl.verifiedLocale(
    locale,
    _messagesExistFor,
    onFailure: (_) => null,
  );
  if (actualLocale == null) return null;
  return _findExact(actualLocale);
}
"""
    with open(os.path.join(INTL_DIR, 'messages_all.dart'), 'w', encoding='utf-8') as f:
        f.write(messages_all)

    print(f'Generated {len(keys)} l10n keys for en and ko.')


if __name__ == '__main__':
    generate()
