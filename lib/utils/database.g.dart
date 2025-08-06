// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SubtitlesTable extends Subtitles
    with TableInfo<$SubtitlesTable, Subtitle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubtitlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subtitles';
  @override
  VerificationContext validateIntegrity(Insertable<Subtitle> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Subtitle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subtitle(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $SubtitlesTable createAlias(String alias) {
    return $SubtitlesTable(attachedDatabase, alias);
  }
}

class Subtitle extends DataClass implements Insertable<Subtitle> {
  final int id;
  final String name;
  const Subtitle({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  SubtitlesCompanion toCompanion(bool nullToAbsent) {
    return SubtitlesCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory Subtitle.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subtitle(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  Subtitle copyWith({int? id, String? name}) => Subtitle(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  Subtitle copyWithCompanion(SubtitlesCompanion data) {
    return Subtitle(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subtitle(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subtitle && other.id == this.id && other.name == this.name);
}

class SubtitlesCompanion extends UpdateCompanion<Subtitle> {
  final Value<int> id;
  final Value<String> name;
  const SubtitlesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  SubtitlesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<Subtitle> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  SubtitlesCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return SubtitlesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubtitlesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $LinesTable extends Lines with TableInfo<$LinesTable, Line> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _stringMeta = const VerificationMeta('string');
  @override
  late final GeneratedColumn<String> string = GeneratedColumn<String>(
      'string', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hiraganaMeta =
      const VerificationMeta('hiragana');
  @override
  late final GeneratedColumn<String> hiragana = GeneratedColumn<String>(
      'hiragana', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationMeta =
      const VerificationMeta('translation');
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
      'translation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _indexMeta = const VerificationMeta('index');
  @override
  late final GeneratedColumn<int> index = GeneratedColumn<int>(
      'index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sidMeta = const VerificationMeta('sid');
  @override
  late final GeneratedColumn<int> sid = GeneratedColumn<int>(
      'sid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES subtitles (id)'));
  static const VerificationMeta _geminiExplanationMeta =
      const VerificationMeta('geminiExplanation');
  @override
  late final GeneratedColumn<String> geminiExplanation =
      GeneratedColumn<String>('gemini_explanation', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _subtitleStartTimeMeta =
      const VerificationMeta('subtitleStartTime');
  @override
  late final GeneratedColumn<double> subtitleStartTime =
      GeneratedColumn<double>('subtitle_start_time', aliasedName, false,
          type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _subtitleEndTimeMeta =
      const VerificationMeta('subtitleEndTime');
  @override
  late final GeneratedColumn<double> subtitleEndTime = GeneratedColumn<double>(
      'subtitle_end_time', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        string,
        hiragana,
        translation,
        index,
        sid,
        geminiExplanation,
        subtitleStartTime,
        subtitleEndTime
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lines';
  @override
  VerificationContext validateIntegrity(Insertable<Line> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('string')) {
      context.handle(_stringMeta,
          string.isAcceptableOrUnknown(data['string']!, _stringMeta));
    } else if (isInserting) {
      context.missing(_stringMeta);
    }
    if (data.containsKey('hiragana')) {
      context.handle(_hiraganaMeta,
          hiragana.isAcceptableOrUnknown(data['hiragana']!, _hiraganaMeta));
    } else if (isInserting) {
      context.missing(_hiraganaMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
          _translationMeta,
          translation.isAcceptableOrUnknown(
              data['translation']!, _translationMeta));
    } else if (isInserting) {
      context.missing(_translationMeta);
    }
    if (data.containsKey('index')) {
      context.handle(
          _indexMeta, index.isAcceptableOrUnknown(data['index']!, _indexMeta));
    } else if (isInserting) {
      context.missing(_indexMeta);
    }
    if (data.containsKey('sid')) {
      context.handle(
          _sidMeta, sid.isAcceptableOrUnknown(data['sid']!, _sidMeta));
    } else if (isInserting) {
      context.missing(_sidMeta);
    }
    if (data.containsKey('gemini_explanation')) {
      context.handle(
          _geminiExplanationMeta,
          geminiExplanation.isAcceptableOrUnknown(
              data['gemini_explanation']!, _geminiExplanationMeta));
    }
    if (data.containsKey('subtitle_start_time')) {
      context.handle(
          _subtitleStartTimeMeta,
          subtitleStartTime.isAcceptableOrUnknown(
              data['subtitle_start_time']!, _subtitleStartTimeMeta));
    } else if (isInserting) {
      context.missing(_subtitleStartTimeMeta);
    }
    if (data.containsKey('subtitle_end_time')) {
      context.handle(
          _subtitleEndTimeMeta,
          subtitleEndTime.isAcceptableOrUnknown(
              data['subtitle_end_time']!, _subtitleEndTimeMeta));
    } else if (isInserting) {
      context.missing(_subtitleEndTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Line map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Line(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      string: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}string'])!,
      hiragana: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hiragana'])!,
      translation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}translation'])!,
      index: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}index'])!,
      sid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sid'])!,
      geminiExplanation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}gemini_explanation']),
      subtitleStartTime: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}subtitle_start_time'])!,
      subtitleEndTime: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}subtitle_end_time'])!,
    );
  }

  @override
  $LinesTable createAlias(String alias) {
    return $LinesTable(attachedDatabase, alias);
  }
}

class Line extends DataClass implements Insertable<Line> {
  final int id;
  final String string;
  final String hiragana;
  final String translation;
  final int index;
  final int sid;
  final String? geminiExplanation;
  final double subtitleStartTime;
  final double subtitleEndTime;
  const Line(
      {required this.id,
      required this.string,
      required this.hiragana,
      required this.translation,
      required this.index,
      required this.sid,
      this.geminiExplanation,
      required this.subtitleStartTime,
      required this.subtitleEndTime});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['string'] = Variable<String>(string);
    map['hiragana'] = Variable<String>(hiragana);
    map['translation'] = Variable<String>(translation);
    map['index'] = Variable<int>(index);
    map['sid'] = Variable<int>(sid);
    if (!nullToAbsent || geminiExplanation != null) {
      map['gemini_explanation'] = Variable<String>(geminiExplanation);
    }
    map['subtitle_start_time'] = Variable<double>(subtitleStartTime);
    map['subtitle_end_time'] = Variable<double>(subtitleEndTime);
    return map;
  }

  LinesCompanion toCompanion(bool nullToAbsent) {
    return LinesCompanion(
      id: Value(id),
      string: Value(string),
      hiragana: Value(hiragana),
      translation: Value(translation),
      index: Value(index),
      sid: Value(sid),
      geminiExplanation: geminiExplanation == null && nullToAbsent
          ? const Value.absent()
          : Value(geminiExplanation),
      subtitleStartTime: Value(subtitleStartTime),
      subtitleEndTime: Value(subtitleEndTime),
    );
  }

  factory Line.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Line(
      id: serializer.fromJson<int>(json['id']),
      string: serializer.fromJson<String>(json['string']),
      hiragana: serializer.fromJson<String>(json['hiragana']),
      translation: serializer.fromJson<String>(json['translation']),
      index: serializer.fromJson<int>(json['index']),
      sid: serializer.fromJson<int>(json['sid']),
      geminiExplanation:
          serializer.fromJson<String?>(json['geminiExplanation']),
      subtitleStartTime: serializer.fromJson<double>(json['subtitleStartTime']),
      subtitleEndTime: serializer.fromJson<double>(json['subtitleEndTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'string': serializer.toJson<String>(string),
      'hiragana': serializer.toJson<String>(hiragana),
      'translation': serializer.toJson<String>(translation),
      'index': serializer.toJson<int>(index),
      'sid': serializer.toJson<int>(sid),
      'geminiExplanation': serializer.toJson<String?>(geminiExplanation),
      'subtitleStartTime': serializer.toJson<double>(subtitleStartTime),
      'subtitleEndTime': serializer.toJson<double>(subtitleEndTime),
    };
  }

  Line copyWith(
          {int? id,
          String? string,
          String? hiragana,
          String? translation,
          int? index,
          int? sid,
          Value<String?> geminiExplanation = const Value.absent(),
          double? subtitleStartTime,
          double? subtitleEndTime}) =>
      Line(
        id: id ?? this.id,
        string: string ?? this.string,
        hiragana: hiragana ?? this.hiragana,
        translation: translation ?? this.translation,
        index: index ?? this.index,
        sid: sid ?? this.sid,
        geminiExplanation: geminiExplanation.present
            ? geminiExplanation.value
            : this.geminiExplanation,
        subtitleStartTime: subtitleStartTime ?? this.subtitleStartTime,
        subtitleEndTime: subtitleEndTime ?? this.subtitleEndTime,
      );
  Line copyWithCompanion(LinesCompanion data) {
    return Line(
      id: data.id.present ? data.id.value : this.id,
      string: data.string.present ? data.string.value : this.string,
      hiragana: data.hiragana.present ? data.hiragana.value : this.hiragana,
      translation:
          data.translation.present ? data.translation.value : this.translation,
      index: data.index.present ? data.index.value : this.index,
      sid: data.sid.present ? data.sid.value : this.sid,
      geminiExplanation: data.geminiExplanation.present
          ? data.geminiExplanation.value
          : this.geminiExplanation,
      subtitleStartTime: data.subtitleStartTime.present
          ? data.subtitleStartTime.value
          : this.subtitleStartTime,
      subtitleEndTime: data.subtitleEndTime.present
          ? data.subtitleEndTime.value
          : this.subtitleEndTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Line(')
          ..write('id: $id, ')
          ..write('string: $string, ')
          ..write('hiragana: $hiragana, ')
          ..write('translation: $translation, ')
          ..write('index: $index, ')
          ..write('sid: $sid, ')
          ..write('geminiExplanation: $geminiExplanation, ')
          ..write('subtitleStartTime: $subtitleStartTime, ')
          ..write('subtitleEndTime: $subtitleEndTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, string, hiragana, translation, index, sid,
      geminiExplanation, subtitleStartTime, subtitleEndTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Line &&
          other.id == this.id &&
          other.string == this.string &&
          other.hiragana == this.hiragana &&
          other.translation == this.translation &&
          other.index == this.index &&
          other.sid == this.sid &&
          other.geminiExplanation == this.geminiExplanation &&
          other.subtitleStartTime == this.subtitleStartTime &&
          other.subtitleEndTime == this.subtitleEndTime);
}

class LinesCompanion extends UpdateCompanion<Line> {
  final Value<int> id;
  final Value<String> string;
  final Value<String> hiragana;
  final Value<String> translation;
  final Value<int> index;
  final Value<int> sid;
  final Value<String?> geminiExplanation;
  final Value<double> subtitleStartTime;
  final Value<double> subtitleEndTime;
  const LinesCompanion({
    this.id = const Value.absent(),
    this.string = const Value.absent(),
    this.hiragana = const Value.absent(),
    this.translation = const Value.absent(),
    this.index = const Value.absent(),
    this.sid = const Value.absent(),
    this.geminiExplanation = const Value.absent(),
    this.subtitleStartTime = const Value.absent(),
    this.subtitleEndTime = const Value.absent(),
  });
  LinesCompanion.insert({
    this.id = const Value.absent(),
    required String string,
    required String hiragana,
    required String translation,
    required int index,
    required int sid,
    this.geminiExplanation = const Value.absent(),
    required double subtitleStartTime,
    required double subtitleEndTime,
  })  : string = Value(string),
        hiragana = Value(hiragana),
        translation = Value(translation),
        index = Value(index),
        sid = Value(sid),
        subtitleStartTime = Value(subtitleStartTime),
        subtitleEndTime = Value(subtitleEndTime);
  static Insertable<Line> custom({
    Expression<int>? id,
    Expression<String>? string,
    Expression<String>? hiragana,
    Expression<String>? translation,
    Expression<int>? index,
    Expression<int>? sid,
    Expression<String>? geminiExplanation,
    Expression<double>? subtitleStartTime,
    Expression<double>? subtitleEndTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (string != null) 'string': string,
      if (hiragana != null) 'hiragana': hiragana,
      if (translation != null) 'translation': translation,
      if (index != null) 'index': index,
      if (sid != null) 'sid': sid,
      if (geminiExplanation != null) 'gemini_explanation': geminiExplanation,
      if (subtitleStartTime != null) 'subtitle_start_time': subtitleStartTime,
      if (subtitleEndTime != null) 'subtitle_end_time': subtitleEndTime,
    });
  }

  LinesCompanion copyWith(
      {Value<int>? id,
      Value<String>? string,
      Value<String>? hiragana,
      Value<String>? translation,
      Value<int>? index,
      Value<int>? sid,
      Value<String?>? geminiExplanation,
      Value<double>? subtitleStartTime,
      Value<double>? subtitleEndTime}) {
    return LinesCompanion(
      id: id ?? this.id,
      string: string ?? this.string,
      hiragana: hiragana ?? this.hiragana,
      translation: translation ?? this.translation,
      index: index ?? this.index,
      sid: sid ?? this.sid,
      geminiExplanation: geminiExplanation ?? this.geminiExplanation,
      subtitleStartTime: subtitleStartTime ?? this.subtitleStartTime,
      subtitleEndTime: subtitleEndTime ?? this.subtitleEndTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (string.present) {
      map['string'] = Variable<String>(string.value);
    }
    if (hiragana.present) {
      map['hiragana'] = Variable<String>(hiragana.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (index.present) {
      map['index'] = Variable<int>(index.value);
    }
    if (sid.present) {
      map['sid'] = Variable<int>(sid.value);
    }
    if (geminiExplanation.present) {
      map['gemini_explanation'] = Variable<String>(geminiExplanation.value);
    }
    if (subtitleStartTime.present) {
      map['subtitle_start_time'] = Variable<double>(subtitleStartTime.value);
    }
    if (subtitleEndTime.present) {
      map['subtitle_end_time'] = Variable<double>(subtitleEndTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LinesCompanion(')
          ..write('id: $id, ')
          ..write('string: $string, ')
          ..write('hiragana: $hiragana, ')
          ..write('translation: $translation, ')
          ..write('index: $index, ')
          ..write('sid: $sid, ')
          ..write('geminiExplanation: $geminiExplanation, ')
          ..write('subtitleStartTime: $subtitleStartTime, ')
          ..write('subtitleEndTime: $subtitleEndTime')
          ..write(')'))
        .toString();
  }
}

class $WordsTable extends Words with TableInfo<$WordsTable, Word> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _stringMeta = const VerificationMeta('string');
  @override
  late final GeneratedColumn<String> string = GeneratedColumn<String>(
      'string', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hiraganaMeta =
      const VerificationMeta('hiragana');
  @override
  late final GeneratedColumn<String> hiragana = GeneratedColumn<String>(
      'hiragana', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationMeta =
      const VerificationMeta('translation');
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
      'translation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [string, hiragana, translation, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'words';
  @override
  VerificationContext validateIntegrity(Insertable<Word> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('string')) {
      context.handle(_stringMeta,
          string.isAcceptableOrUnknown(data['string']!, _stringMeta));
    } else if (isInserting) {
      context.missing(_stringMeta);
    }
    if (data.containsKey('hiragana')) {
      context.handle(_hiraganaMeta,
          hiragana.isAcceptableOrUnknown(data['hiragana']!, _hiraganaMeta));
    } else if (isInserting) {
      context.missing(_hiraganaMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
          _translationMeta,
          translation.isAcceptableOrUnknown(
              data['translation']!, _translationMeta));
    } else if (isInserting) {
      context.missing(_translationMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {string};
  @override
  Word map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Word(
      string: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}string'])!,
      hiragana: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hiragana'])!,
      translation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}translation'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
    );
  }

  @override
  $WordsTable createAlias(String alias) {
    return $WordsTable(attachedDatabase, alias);
  }
}

class Word extends DataClass implements Insertable<Word> {
  final String string;
  final String hiragana;
  final String translation;
  final String type;
  const Word(
      {required this.string,
      required this.hiragana,
      required this.translation,
      required this.type});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['string'] = Variable<String>(string);
    map['hiragana'] = Variable<String>(hiragana);
    map['translation'] = Variable<String>(translation);
    map['type'] = Variable<String>(type);
    return map;
  }

  WordsCompanion toCompanion(bool nullToAbsent) {
    return WordsCompanion(
      string: Value(string),
      hiragana: Value(hiragana),
      translation: Value(translation),
      type: Value(type),
    );
  }

  factory Word.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Word(
      string: serializer.fromJson<String>(json['string']),
      hiragana: serializer.fromJson<String>(json['hiragana']),
      translation: serializer.fromJson<String>(json['translation']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'string': serializer.toJson<String>(string),
      'hiragana': serializer.toJson<String>(hiragana),
      'translation': serializer.toJson<String>(translation),
      'type': serializer.toJson<String>(type),
    };
  }

  Word copyWith(
          {String? string,
          String? hiragana,
          String? translation,
          String? type}) =>
      Word(
        string: string ?? this.string,
        hiragana: hiragana ?? this.hiragana,
        translation: translation ?? this.translation,
        type: type ?? this.type,
      );
  Word copyWithCompanion(WordsCompanion data) {
    return Word(
      string: data.string.present ? data.string.value : this.string,
      hiragana: data.hiragana.present ? data.hiragana.value : this.hiragana,
      translation:
          data.translation.present ? data.translation.value : this.translation,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Word(')
          ..write('string: $string, ')
          ..write('hiragana: $hiragana, ')
          ..write('translation: $translation, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(string, hiragana, translation, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Word &&
          other.string == this.string &&
          other.hiragana == this.hiragana &&
          other.translation == this.translation &&
          other.type == this.type);
}

class WordsCompanion extends UpdateCompanion<Word> {
  final Value<String> string;
  final Value<String> hiragana;
  final Value<String> translation;
  final Value<String> type;
  final Value<int> rowid;
  const WordsCompanion({
    this.string = const Value.absent(),
    this.hiragana = const Value.absent(),
    this.translation = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordsCompanion.insert({
    required String string,
    required String hiragana,
    required String translation,
    required String type,
    this.rowid = const Value.absent(),
  })  : string = Value(string),
        hiragana = Value(hiragana),
        translation = Value(translation),
        type = Value(type);
  static Insertable<Word> custom({
    Expression<String>? string,
    Expression<String>? hiragana,
    Expression<String>? translation,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (string != null) 'string': string,
      if (hiragana != null) 'hiragana': hiragana,
      if (translation != null) 'translation': translation,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordsCompanion copyWith(
      {Value<String>? string,
      Value<String>? hiragana,
      Value<String>? translation,
      Value<String>? type,
      Value<int>? rowid}) {
    return WordsCompanion(
      string: string ?? this.string,
      hiragana: hiragana ?? this.hiragana,
      translation: translation ?? this.translation,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (string.present) {
      map['string'] = Variable<String>(string.value);
    }
    if (hiragana.present) {
      map['hiragana'] = Variable<String>(hiragana.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordsCompanion(')
          ..write('string: $string, ')
          ..write('hiragana: $hiragana, ')
          ..write('translation: $translation, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KanjiTable extends Kanji with TableInfo<$KanjiTable, KanjiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KanjiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _stringMeta = const VerificationMeta('string');
  @override
  late final GeneratedColumn<String> string = GeneratedColumn<String>(
      'string', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [string];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kanji';
  @override
  VerificationContext validateIntegrity(Insertable<KanjiData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('string')) {
      context.handle(_stringMeta,
          string.isAcceptableOrUnknown(data['string']!, _stringMeta));
    } else if (isInserting) {
      context.missing(_stringMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {string};
  @override
  KanjiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KanjiData(
      string: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}string'])!,
    );
  }

  @override
  $KanjiTable createAlias(String alias) {
    return $KanjiTable(attachedDatabase, alias);
  }
}

class KanjiData extends DataClass implements Insertable<KanjiData> {
  final String string;
  const KanjiData({required this.string});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['string'] = Variable<String>(string);
    return map;
  }

  KanjiCompanion toCompanion(bool nullToAbsent) {
    return KanjiCompanion(
      string: Value(string),
    );
  }

  factory KanjiData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KanjiData(
      string: serializer.fromJson<String>(json['string']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'string': serializer.toJson<String>(string),
    };
  }

  KanjiData copyWith({String? string}) => KanjiData(
        string: string ?? this.string,
      );
  KanjiData copyWithCompanion(KanjiCompanion data) {
    return KanjiData(
      string: data.string.present ? data.string.value : this.string,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KanjiData(')
          ..write('string: $string')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => string.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KanjiData && other.string == this.string);
}

class KanjiCompanion extends UpdateCompanion<KanjiData> {
  final Value<String> string;
  final Value<int> rowid;
  const KanjiCompanion({
    this.string = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KanjiCompanion.insert({
    required String string,
    this.rowid = const Value.absent(),
  }) : string = Value(string);
  static Insertable<KanjiData> custom({
    Expression<String>? string,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (string != null) 'string': string,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KanjiCompanion copyWith({Value<String>? string, Value<int>? rowid}) {
    return KanjiCompanion(
      string: string ?? this.string,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (string.present) {
      map['string'] = Variable<String>(string.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KanjiCompanion(')
          ..write('string: $string, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NestedWordsTable extends NestedWords
    with TableInfo<$NestedWordsTable, NestedWord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NestedWordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _parentWordMeta =
      const VerificationMeta('parentWord');
  @override
  late final GeneratedColumn<String> parentWord = GeneratedColumn<String>(
      'pid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  static const VerificationMeta _childWordMeta =
      const VerificationMeta('childWord');
  @override
  late final GeneratedColumn<String> childWord = GeneratedColumn<String>(
      'cid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  @override
  List<GeneratedColumn> get $columns => [parentWord, childWord];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nested_words';
  @override
  VerificationContext validateIntegrity(Insertable<NestedWord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pid')) {
      context.handle(_parentWordMeta,
          parentWord.isAcceptableOrUnknown(data['pid']!, _parentWordMeta));
    } else if (isInserting) {
      context.missing(_parentWordMeta);
    }
    if (data.containsKey('cid')) {
      context.handle(_childWordMeta,
          childWord.isAcceptableOrUnknown(data['cid']!, _childWordMeta));
    } else if (isInserting) {
      context.missing(_childWordMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {parentWord, childWord};
  @override
  NestedWord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NestedWord(
      parentWord: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pid'])!,
      childWord: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cid'])!,
    );
  }

  @override
  $NestedWordsTable createAlias(String alias) {
    return $NestedWordsTable(attachedDatabase, alias);
  }
}

class NestedWord extends DataClass implements Insertable<NestedWord> {
  final String parentWord;
  final String childWord;
  const NestedWord({required this.parentWord, required this.childWord});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pid'] = Variable<String>(parentWord);
    map['cid'] = Variable<String>(childWord);
    return map;
  }

  NestedWordsCompanion toCompanion(bool nullToAbsent) {
    return NestedWordsCompanion(
      parentWord: Value(parentWord),
      childWord: Value(childWord),
    );
  }

  factory NestedWord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NestedWord(
      parentWord: serializer.fromJson<String>(json['parentWord']),
      childWord: serializer.fromJson<String>(json['childWord']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'parentWord': serializer.toJson<String>(parentWord),
      'childWord': serializer.toJson<String>(childWord),
    };
  }

  NestedWord copyWith({String? parentWord, String? childWord}) => NestedWord(
        parentWord: parentWord ?? this.parentWord,
        childWord: childWord ?? this.childWord,
      );
  NestedWord copyWithCompanion(NestedWordsCompanion data) {
    return NestedWord(
      parentWord:
          data.parentWord.present ? data.parentWord.value : this.parentWord,
      childWord: data.childWord.present ? data.childWord.value : this.childWord,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NestedWord(')
          ..write('parentWord: $parentWord, ')
          ..write('childWord: $childWord')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(parentWord, childWord);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NestedWord &&
          other.parentWord == this.parentWord &&
          other.childWord == this.childWord);
}

class NestedWordsCompanion extends UpdateCompanion<NestedWord> {
  final Value<String> parentWord;
  final Value<String> childWord;
  final Value<int> rowid;
  const NestedWordsCompanion({
    this.parentWord = const Value.absent(),
    this.childWord = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NestedWordsCompanion.insert({
    required String parentWord,
    required String childWord,
    this.rowid = const Value.absent(),
  })  : parentWord = Value(parentWord),
        childWord = Value(childWord);
  static Insertable<NestedWord> custom({
    Expression<String>? parentWord,
    Expression<String>? childWord,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (parentWord != null) 'pid': parentWord,
      if (childWord != null) 'cid': childWord,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NestedWordsCompanion copyWith(
      {Value<String>? parentWord,
      Value<String>? childWord,
      Value<int>? rowid}) {
    return NestedWordsCompanion(
      parentWord: parentWord ?? this.parentWord,
      childWord: childWord ?? this.childWord,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (parentWord.present) {
      map['pid'] = Variable<String>(parentWord.value);
    }
    if (childWord.present) {
      map['cid'] = Variable<String>(childWord.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NestedWordsCompanion(')
          ..write('parentWord: $parentWord, ')
          ..write('childWord: $childWord, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LineWordsTable extends LineWords
    with TableInfo<$LineWordsTable, LineWord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LineWordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lidMeta = const VerificationMeta('lid');
  @override
  late final GeneratedColumn<int> lid = GeneratedColumn<int>(
      'lid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES lines (id)'));
  static const VerificationMeta _widMeta = const VerificationMeta('wid');
  @override
  late final GeneratedColumn<String> wid = GeneratedColumn<String>(
      'wid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  @override
  List<GeneratedColumn> get $columns => [lid, wid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'line_words';
  @override
  VerificationContext validateIntegrity(Insertable<LineWord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lid')) {
      context.handle(
          _lidMeta, lid.isAcceptableOrUnknown(data['lid']!, _lidMeta));
    } else if (isInserting) {
      context.missing(_lidMeta);
    }
    if (data.containsKey('wid')) {
      context.handle(
          _widMeta, wid.isAcceptableOrUnknown(data['wid']!, _widMeta));
    } else if (isInserting) {
      context.missing(_widMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lid, wid};
  @override
  LineWord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LineWord(
      lid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lid'])!,
      wid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wid'])!,
    );
  }

  @override
  $LineWordsTable createAlias(String alias) {
    return $LineWordsTable(attachedDatabase, alias);
  }
}

class LineWord extends DataClass implements Insertable<LineWord> {
  final int lid;
  final String wid;
  const LineWord({required this.lid, required this.wid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lid'] = Variable<int>(lid);
    map['wid'] = Variable<String>(wid);
    return map;
  }

  LineWordsCompanion toCompanion(bool nullToAbsent) {
    return LineWordsCompanion(
      lid: Value(lid),
      wid: Value(wid),
    );
  }

  factory LineWord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LineWord(
      lid: serializer.fromJson<int>(json['lid']),
      wid: serializer.fromJson<String>(json['wid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lid': serializer.toJson<int>(lid),
      'wid': serializer.toJson<String>(wid),
    };
  }

  LineWord copyWith({int? lid, String? wid}) => LineWord(
        lid: lid ?? this.lid,
        wid: wid ?? this.wid,
      );
  LineWord copyWithCompanion(LineWordsCompanion data) {
    return LineWord(
      lid: data.lid.present ? data.lid.value : this.lid,
      wid: data.wid.present ? data.wid.value : this.wid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LineWord(')
          ..write('lid: $lid, ')
          ..write('wid: $wid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lid, wid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LineWord && other.lid == this.lid && other.wid == this.wid);
}

class LineWordsCompanion extends UpdateCompanion<LineWord> {
  final Value<int> lid;
  final Value<String> wid;
  final Value<int> rowid;
  const LineWordsCompanion({
    this.lid = const Value.absent(),
    this.wid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LineWordsCompanion.insert({
    required int lid,
    required String wid,
    this.rowid = const Value.absent(),
  })  : lid = Value(lid),
        wid = Value(wid);
  static Insertable<LineWord> custom({
    Expression<int>? lid,
    Expression<String>? wid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lid != null) 'lid': lid,
      if (wid != null) 'wid': wid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LineWordsCompanion copyWith(
      {Value<int>? lid, Value<String>? wid, Value<int>? rowid}) {
    return LineWordsCompanion(
      lid: lid ?? this.lid,
      wid: wid ?? this.wid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lid.present) {
      map['lid'] = Variable<int>(lid.value);
    }
    if (wid.present) {
      map['wid'] = Variable<String>(wid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LineWordsCompanion(')
          ..write('lid: $lid, ')
          ..write('wid: $wid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WordKanjiTable extends WordKanji
    with TableInfo<$WordKanjiTable, WordKanjiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordKanjiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _widMeta = const VerificationMeta('wid');
  @override
  late final GeneratedColumn<String> wid = GeneratedColumn<String>(
      'wid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  static const VerificationMeta _kidMeta = const VerificationMeta('kid');
  @override
  late final GeneratedColumn<String> kid = GeneratedColumn<String>(
      'kid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES kanji (string)'));
  @override
  List<GeneratedColumn> get $columns => [wid, kid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_kanji';
  @override
  VerificationContext validateIntegrity(Insertable<WordKanjiData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('wid')) {
      context.handle(
          _widMeta, wid.isAcceptableOrUnknown(data['wid']!, _widMeta));
    } else if (isInserting) {
      context.missing(_widMeta);
    }
    if (data.containsKey('kid')) {
      context.handle(
          _kidMeta, kid.isAcceptableOrUnknown(data['kid']!, _kidMeta));
    } else if (isInserting) {
      context.missing(_kidMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {wid, kid};
  @override
  WordKanjiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordKanjiData(
      wid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wid'])!,
      kid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kid'])!,
    );
  }

  @override
  $WordKanjiTable createAlias(String alias) {
    return $WordKanjiTable(attachedDatabase, alias);
  }
}

class WordKanjiData extends DataClass implements Insertable<WordKanjiData> {
  final String wid;
  final String kid;
  const WordKanjiData({required this.wid, required this.kid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['wid'] = Variable<String>(wid);
    map['kid'] = Variable<String>(kid);
    return map;
  }

  WordKanjiCompanion toCompanion(bool nullToAbsent) {
    return WordKanjiCompanion(
      wid: Value(wid),
      kid: Value(kid),
    );
  }

  factory WordKanjiData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordKanjiData(
      wid: serializer.fromJson<String>(json['wid']),
      kid: serializer.fromJson<String>(json['kid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'wid': serializer.toJson<String>(wid),
      'kid': serializer.toJson<String>(kid),
    };
  }

  WordKanjiData copyWith({String? wid, String? kid}) => WordKanjiData(
        wid: wid ?? this.wid,
        kid: kid ?? this.kid,
      );
  WordKanjiData copyWithCompanion(WordKanjiCompanion data) {
    return WordKanjiData(
      wid: data.wid.present ? data.wid.value : this.wid,
      kid: data.kid.present ? data.kid.value : this.kid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordKanjiData(')
          ..write('wid: $wid, ')
          ..write('kid: $kid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(wid, kid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordKanjiData &&
          other.wid == this.wid &&
          other.kid == this.kid);
}

class WordKanjiCompanion extends UpdateCompanion<WordKanjiData> {
  final Value<String> wid;
  final Value<String> kid;
  final Value<int> rowid;
  const WordKanjiCompanion({
    this.wid = const Value.absent(),
    this.kid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordKanjiCompanion.insert({
    required String wid,
    required String kid,
    this.rowid = const Value.absent(),
  })  : wid = Value(wid),
        kid = Value(kid);
  static Insertable<WordKanjiData> custom({
    Expression<String>? wid,
    Expression<String>? kid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (wid != null) 'wid': wid,
      if (kid != null) 'kid': kid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordKanjiCompanion copyWith(
      {Value<String>? wid, Value<String>? kid, Value<int>? rowid}) {
    return WordKanjiCompanion(
      wid: wid ?? this.wid,
      kid: kid ?? this.kid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (wid.present) {
      map['wid'] = Variable<String>(wid.value);
    }
    if (kid.present) {
      map['kid'] = Variable<String>(kid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordKanjiCompanion(')
          ..write('wid: $wid, ')
          ..write('kid: $kid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GrammarRulesTable extends GrammarRules
    with TableInfo<$GrammarRulesTable, GrammarRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grammar_rules';
  @override
  VerificationContext validateIntegrity(Insertable<GrammarRule> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrammarRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarRule(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
    );
  }

  @override
  $GrammarRulesTable createAlias(String alias) {
    return $GrammarRulesTable(attachedDatabase, alias);
  }
}

class GrammarRule extends DataClass implements Insertable<GrammarRule> {
  final int id;
  final String name;
  final String description;
  const GrammarRule(
      {required this.id, required this.name, required this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    return map;
  }

  GrammarRulesCompanion toCompanion(bool nullToAbsent) {
    return GrammarRulesCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
    );
  }

  factory GrammarRule.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarRule(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
    };
  }

  GrammarRule copyWith({int? id, String? name, String? description}) =>
      GrammarRule(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
      );
  GrammarRule copyWithCompanion(GrammarRulesCompanion data) {
    return GrammarRule(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrammarRule(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarRule &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description);
}

class GrammarRulesCompanion extends UpdateCompanion<GrammarRule> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  const GrammarRulesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
  });
  GrammarRulesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String description,
  })  : name = Value(name),
        description = Value(description);
  static Insertable<GrammarRule> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
    });
  }

  GrammarRulesCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<String>? description}) {
    return GrammarRulesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrammarRulesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $GrammarRuleWordsTable extends GrammarRuleWords
    with TableInfo<$GrammarRuleWordsTable, GrammarRuleWord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarRuleWordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _gidMeta = const VerificationMeta('gid');
  @override
  late final GeneratedColumn<int> gid = GeneratedColumn<int>(
      'gid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES grammar_rules (id)'));
  static const VerificationMeta _widMeta = const VerificationMeta('wid');
  @override
  late final GeneratedColumn<String> wid = GeneratedColumn<String>(
      'wid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  @override
  List<GeneratedColumn> get $columns => [gid, wid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grammar_rule_words';
  @override
  VerificationContext validateIntegrity(Insertable<GrammarRuleWord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('gid')) {
      context.handle(
          _gidMeta, gid.isAcceptableOrUnknown(data['gid']!, _gidMeta));
    } else if (isInserting) {
      context.missing(_gidMeta);
    }
    if (data.containsKey('wid')) {
      context.handle(
          _widMeta, wid.isAcceptableOrUnknown(data['wid']!, _widMeta));
    } else if (isInserting) {
      context.missing(_widMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {gid, wid};
  @override
  GrammarRuleWord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarRuleWord(
      gid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}gid'])!,
      wid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wid'])!,
    );
  }

  @override
  $GrammarRuleWordsTable createAlias(String alias) {
    return $GrammarRuleWordsTable(attachedDatabase, alias);
  }
}

class GrammarRuleWord extends DataClass implements Insertable<GrammarRuleWord> {
  final int gid;
  final String wid;
  const GrammarRuleWord({required this.gid, required this.wid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['gid'] = Variable<int>(gid);
    map['wid'] = Variable<String>(wid);
    return map;
  }

  GrammarRuleWordsCompanion toCompanion(bool nullToAbsent) {
    return GrammarRuleWordsCompanion(
      gid: Value(gid),
      wid: Value(wid),
    );
  }

  factory GrammarRuleWord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarRuleWord(
      gid: serializer.fromJson<int>(json['gid']),
      wid: serializer.fromJson<String>(json['wid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'gid': serializer.toJson<int>(gid),
      'wid': serializer.toJson<String>(wid),
    };
  }

  GrammarRuleWord copyWith({int? gid, String? wid}) => GrammarRuleWord(
        gid: gid ?? this.gid,
        wid: wid ?? this.wid,
      );
  GrammarRuleWord copyWithCompanion(GrammarRuleWordsCompanion data) {
    return GrammarRuleWord(
      gid: data.gid.present ? data.gid.value : this.gid,
      wid: data.wid.present ? data.wid.value : this.wid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrammarRuleWord(')
          ..write('gid: $gid, ')
          ..write('wid: $wid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(gid, wid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarRuleWord &&
          other.gid == this.gid &&
          other.wid == this.wid);
}

class GrammarRuleWordsCompanion extends UpdateCompanion<GrammarRuleWord> {
  final Value<int> gid;
  final Value<String> wid;
  final Value<int> rowid;
  const GrammarRuleWordsCompanion({
    this.gid = const Value.absent(),
    this.wid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GrammarRuleWordsCompanion.insert({
    required int gid,
    required String wid,
    this.rowid = const Value.absent(),
  })  : gid = Value(gid),
        wid = Value(wid);
  static Insertable<GrammarRuleWord> custom({
    Expression<int>? gid,
    Expression<String>? wid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (gid != null) 'gid': gid,
      if (wid != null) 'wid': wid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GrammarRuleWordsCompanion copyWith(
      {Value<int>? gid, Value<String>? wid, Value<int>? rowid}) {
    return GrammarRuleWordsCompanion(
      gid: gid ?? this.gid,
      wid: wid ?? this.wid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (gid.present) {
      map['gid'] = Variable<int>(gid.value);
    }
    if (wid.present) {
      map['wid'] = Variable<String>(wid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrammarRuleWordsCompanion(')
          ..write('gid: $gid, ')
          ..write('wid: $wid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WordGrammarModificationsTable extends WordGrammarModifications
    with TableInfo<$WordGrammarModificationsTable, WordGrammarModification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordGrammarModificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _gidMeta = const VerificationMeta('gid');
  @override
  late final GeneratedColumn<int> gid = GeneratedColumn<int>(
      'gid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES grammar_rules (id)'));
  static const VerificationMeta _widMeta = const VerificationMeta('wid');
  @override
  late final GeneratedColumn<String> wid = GeneratedColumn<String>(
      'wid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  @override
  List<GeneratedColumn> get $columns => [gid, wid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_grammar_modifications';
  @override
  VerificationContext validateIntegrity(
      Insertable<WordGrammarModification> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('gid')) {
      context.handle(
          _gidMeta, gid.isAcceptableOrUnknown(data['gid']!, _gidMeta));
    } else if (isInserting) {
      context.missing(_gidMeta);
    }
    if (data.containsKey('wid')) {
      context.handle(
          _widMeta, wid.isAcceptableOrUnknown(data['wid']!, _widMeta));
    } else if (isInserting) {
      context.missing(_widMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {gid, wid};
  @override
  WordGrammarModification map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordGrammarModification(
      gid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}gid'])!,
      wid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wid'])!,
    );
  }

  @override
  $WordGrammarModificationsTable createAlias(String alias) {
    return $WordGrammarModificationsTable(attachedDatabase, alias);
  }
}

class WordGrammarModification extends DataClass
    implements Insertable<WordGrammarModification> {
  final int gid;
  final String wid;
  const WordGrammarModification({required this.gid, required this.wid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['gid'] = Variable<int>(gid);
    map['wid'] = Variable<String>(wid);
    return map;
  }

  WordGrammarModificationsCompanion toCompanion(bool nullToAbsent) {
    return WordGrammarModificationsCompanion(
      gid: Value(gid),
      wid: Value(wid),
    );
  }

  factory WordGrammarModification.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordGrammarModification(
      gid: serializer.fromJson<int>(json['gid']),
      wid: serializer.fromJson<String>(json['wid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'gid': serializer.toJson<int>(gid),
      'wid': serializer.toJson<String>(wid),
    };
  }

  WordGrammarModification copyWith({int? gid, String? wid}) =>
      WordGrammarModification(
        gid: gid ?? this.gid,
        wid: wid ?? this.wid,
      );
  WordGrammarModification copyWithCompanion(
      WordGrammarModificationsCompanion data) {
    return WordGrammarModification(
      gid: data.gid.present ? data.gid.value : this.gid,
      wid: data.wid.present ? data.wid.value : this.wid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordGrammarModification(')
          ..write('gid: $gid, ')
          ..write('wid: $wid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(gid, wid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordGrammarModification &&
          other.gid == this.gid &&
          other.wid == this.wid);
}

class WordGrammarModificationsCompanion
    extends UpdateCompanion<WordGrammarModification> {
  final Value<int> gid;
  final Value<String> wid;
  final Value<int> rowid;
  const WordGrammarModificationsCompanion({
    this.gid = const Value.absent(),
    this.wid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordGrammarModificationsCompanion.insert({
    required int gid,
    required String wid,
    this.rowid = const Value.absent(),
  })  : gid = Value(gid),
        wid = Value(wid);
  static Insertable<WordGrammarModification> custom({
    Expression<int>? gid,
    Expression<String>? wid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (gid != null) 'gid': gid,
      if (wid != null) 'wid': wid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordGrammarModificationsCompanion copyWith(
      {Value<int>? gid, Value<String>? wid, Value<int>? rowid}) {
    return WordGrammarModificationsCompanion(
      gid: gid ?? this.gid,
      wid: wid ?? this.wid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (gid.present) {
      map['gid'] = Variable<int>(gid.value);
    }
    if (wid.present) {
      map['wid'] = Variable<String>(wid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordGrammarModificationsCompanion(')
          ..write('gid: $gid, ')
          ..write('wid: $wid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuizsTable extends Quizs with TableInfo<$QuizsTable, Quiz> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuizsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  List<GeneratedColumn> get $columns => [id];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quizs';
  @override
  VerificationContext validateIntegrity(Insertable<Quiz> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Quiz map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Quiz(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
    );
  }

  @override
  $QuizsTable createAlias(String alias) {
    return $QuizsTable(attachedDatabase, alias);
  }
}

class Quiz extends DataClass implements Insertable<Quiz> {
  final int id;
  const Quiz({required this.id});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    return map;
  }

  QuizsCompanion toCompanion(bool nullToAbsent) {
    return QuizsCompanion(
      id: Value(id),
    );
  }

  factory Quiz.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Quiz(
      id: serializer.fromJson<int>(json['id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
    };
  }

  Quiz copyWith({int? id}) => Quiz(
        id: id ?? this.id,
      );
  Quiz copyWithCompanion(QuizsCompanion data) {
    return Quiz(
      id: data.id.present ? data.id.value : this.id,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Quiz(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => id.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Quiz && other.id == this.id);
}

class QuizsCompanion extends UpdateCompanion<Quiz> {
  final Value<int> id;
  const QuizsCompanion({
    this.id = const Value.absent(),
  });
  QuizsCompanion.insert({
    this.id = const Value.absent(),
  });
  static Insertable<Quiz> custom({
    Expression<int>? id,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
    });
  }

  QuizsCompanion copyWith({Value<int>? id}) {
    return QuizsCompanion(
      id: id ?? this.id,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuizsCompanion(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }
}

class $WordQuizQuestionsTable extends WordQuizQuestions
    with TableInfo<$WordQuizQuestionsTable, WordQuizQuestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordQuizQuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _qidMeta = const VerificationMeta('qid');
  @override
  late final GeneratedColumn<int> qid = GeneratedColumn<int>(
      'qid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES quizs (id)'));
  static const VerificationMeta _widMeta = const VerificationMeta('wid');
  @override
  late final GeneratedColumn<String> wid = GeneratedColumn<String>(
      'wid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES words (string)'));
  static const VerificationMeta _questionMeta =
      const VerificationMeta('question');
  @override
  late final GeneratedColumn<String> question = GeneratedColumn<String>(
      'question', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _selectedAnswerMeta =
      const VerificationMeta('selectedAnswer');
  @override
  late final GeneratedColumn<String> selectedAnswer = GeneratedColumn<String>(
      'selected_answer', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, qid, wid, question, selectedAnswer];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_quiz_questions';
  @override
  VerificationContext validateIntegrity(Insertable<WordQuizQuestion> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('qid')) {
      context.handle(
          _qidMeta, qid.isAcceptableOrUnknown(data['qid']!, _qidMeta));
    } else if (isInserting) {
      context.missing(_qidMeta);
    }
    if (data.containsKey('wid')) {
      context.handle(
          _widMeta, wid.isAcceptableOrUnknown(data['wid']!, _widMeta));
    } else if (isInserting) {
      context.missing(_widMeta);
    }
    if (data.containsKey('question')) {
      context.handle(_questionMeta,
          question.isAcceptableOrUnknown(data['question']!, _questionMeta));
    } else if (isInserting) {
      context.missing(_questionMeta);
    }
    if (data.containsKey('selected_answer')) {
      context.handle(
          _selectedAnswerMeta,
          selectedAnswer.isAcceptableOrUnknown(
              data['selected_answer']!, _selectedAnswerMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WordQuizQuestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordQuizQuestion(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      qid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qid'])!,
      wid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wid'])!,
      question: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}question'])!,
      selectedAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}selected_answer']),
    );
  }

  @override
  $WordQuizQuestionsTable createAlias(String alias) {
    return $WordQuizQuestionsTable(attachedDatabase, alias);
  }
}

class WordQuizQuestion extends DataClass
    implements Insertable<WordQuizQuestion> {
  final int id;
  final int qid;
  final String wid;
  final String question;
  final String? selectedAnswer;
  const WordQuizQuestion(
      {required this.id,
      required this.qid,
      required this.wid,
      required this.question,
      this.selectedAnswer});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['qid'] = Variable<int>(qid);
    map['wid'] = Variable<String>(wid);
    map['question'] = Variable<String>(question);
    if (!nullToAbsent || selectedAnswer != null) {
      map['selected_answer'] = Variable<String>(selectedAnswer);
    }
    return map;
  }

  WordQuizQuestionsCompanion toCompanion(bool nullToAbsent) {
    return WordQuizQuestionsCompanion(
      id: Value(id),
      qid: Value(qid),
      wid: Value(wid),
      question: Value(question),
      selectedAnswer: selectedAnswer == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedAnswer),
    );
  }

  factory WordQuizQuestion.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordQuizQuestion(
      id: serializer.fromJson<int>(json['id']),
      qid: serializer.fromJson<int>(json['qid']),
      wid: serializer.fromJson<String>(json['wid']),
      question: serializer.fromJson<String>(json['question']),
      selectedAnswer: serializer.fromJson<String?>(json['selectedAnswer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'qid': serializer.toJson<int>(qid),
      'wid': serializer.toJson<String>(wid),
      'question': serializer.toJson<String>(question),
      'selectedAnswer': serializer.toJson<String?>(selectedAnswer),
    };
  }

  WordQuizQuestion copyWith(
          {int? id,
          int? qid,
          String? wid,
          String? question,
          Value<String?> selectedAnswer = const Value.absent()}) =>
      WordQuizQuestion(
        id: id ?? this.id,
        qid: qid ?? this.qid,
        wid: wid ?? this.wid,
        question: question ?? this.question,
        selectedAnswer:
            selectedAnswer.present ? selectedAnswer.value : this.selectedAnswer,
      );
  WordQuizQuestion copyWithCompanion(WordQuizQuestionsCompanion data) {
    return WordQuizQuestion(
      id: data.id.present ? data.id.value : this.id,
      qid: data.qid.present ? data.qid.value : this.qid,
      wid: data.wid.present ? data.wid.value : this.wid,
      question: data.question.present ? data.question.value : this.question,
      selectedAnswer: data.selectedAnswer.present
          ? data.selectedAnswer.value
          : this.selectedAnswer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordQuizQuestion(')
          ..write('id: $id, ')
          ..write('qid: $qid, ')
          ..write('wid: $wid, ')
          ..write('question: $question, ')
          ..write('selectedAnswer: $selectedAnswer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, qid, wid, question, selectedAnswer);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordQuizQuestion &&
          other.id == this.id &&
          other.qid == this.qid &&
          other.wid == this.wid &&
          other.question == this.question &&
          other.selectedAnswer == this.selectedAnswer);
}

class WordQuizQuestionsCompanion extends UpdateCompanion<WordQuizQuestion> {
  final Value<int> id;
  final Value<int> qid;
  final Value<String> wid;
  final Value<String> question;
  final Value<String?> selectedAnswer;
  const WordQuizQuestionsCompanion({
    this.id = const Value.absent(),
    this.qid = const Value.absent(),
    this.wid = const Value.absent(),
    this.question = const Value.absent(),
    this.selectedAnswer = const Value.absent(),
  });
  WordQuizQuestionsCompanion.insert({
    this.id = const Value.absent(),
    required int qid,
    required String wid,
    required String question,
    this.selectedAnswer = const Value.absent(),
  })  : qid = Value(qid),
        wid = Value(wid),
        question = Value(question);
  static Insertable<WordQuizQuestion> custom({
    Expression<int>? id,
    Expression<int>? qid,
    Expression<String>? wid,
    Expression<String>? question,
    Expression<String>? selectedAnswer,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (qid != null) 'qid': qid,
      if (wid != null) 'wid': wid,
      if (question != null) 'question': question,
      if (selectedAnswer != null) 'selected_answer': selectedAnswer,
    });
  }

  WordQuizQuestionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? qid,
      Value<String>? wid,
      Value<String>? question,
      Value<String?>? selectedAnswer}) {
    return WordQuizQuestionsCompanion(
      id: id ?? this.id,
      qid: qid ?? this.qid,
      wid: wid ?? this.wid,
      question: question ?? this.question,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (qid.present) {
      map['qid'] = Variable<int>(qid.value);
    }
    if (wid.present) {
      map['wid'] = Variable<String>(wid.value);
    }
    if (question.present) {
      map['question'] = Variable<String>(question.value);
    }
    if (selectedAnswer.present) {
      map['selected_answer'] = Variable<String>(selectedAnswer.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordQuizQuestionsCompanion(')
          ..write('id: $id, ')
          ..write('qid: $qid, ')
          ..write('wid: $wid, ')
          ..write('question: $question, ')
          ..write('selectedAnswer: $selectedAnswer')
          ..write(')'))
        .toString();
  }
}

class $KanjiQuizQuestionsTable extends KanjiQuizQuestions
    with TableInfo<$KanjiQuizQuestionsTable, KanjiQuizQuestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KanjiQuizQuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _qidMeta = const VerificationMeta('qid');
  @override
  late final GeneratedColumn<int> qid = GeneratedColumn<int>(
      'qid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES quizs (id)'));
  static const VerificationMeta _kidMeta = const VerificationMeta('kid');
  @override
  late final GeneratedColumn<String> kid = GeneratedColumn<String>(
      'kid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES kanji (string)'));
  static const VerificationMeta _questionMeta =
      const VerificationMeta('question');
  @override
  late final GeneratedColumn<String> question = GeneratedColumn<String>(
      'question', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _selectedAnswerMeta =
      const VerificationMeta('selectedAnswer');
  @override
  late final GeneratedColumn<String> selectedAnswer = GeneratedColumn<String>(
      'selected_answer', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, qid, kid, question, selectedAnswer];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kanji_quiz_questions';
  @override
  VerificationContext validateIntegrity(Insertable<KanjiQuizQuestion> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('qid')) {
      context.handle(
          _qidMeta, qid.isAcceptableOrUnknown(data['qid']!, _qidMeta));
    } else if (isInserting) {
      context.missing(_qidMeta);
    }
    if (data.containsKey('kid')) {
      context.handle(
          _kidMeta, kid.isAcceptableOrUnknown(data['kid']!, _kidMeta));
    } else if (isInserting) {
      context.missing(_kidMeta);
    }
    if (data.containsKey('question')) {
      context.handle(_questionMeta,
          question.isAcceptableOrUnknown(data['question']!, _questionMeta));
    } else if (isInserting) {
      context.missing(_questionMeta);
    }
    if (data.containsKey('selected_answer')) {
      context.handle(
          _selectedAnswerMeta,
          selectedAnswer.isAcceptableOrUnknown(
              data['selected_answer']!, _selectedAnswerMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KanjiQuizQuestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KanjiQuizQuestion(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      qid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qid'])!,
      kid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kid'])!,
      question: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}question'])!,
      selectedAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}selected_answer']),
    );
  }

  @override
  $KanjiQuizQuestionsTable createAlias(String alias) {
    return $KanjiQuizQuestionsTable(attachedDatabase, alias);
  }
}

class KanjiQuizQuestion extends DataClass
    implements Insertable<KanjiQuizQuestion> {
  final int id;
  final int qid;
  final String kid;
  final String question;
  final String? selectedAnswer;
  const KanjiQuizQuestion(
      {required this.id,
      required this.qid,
      required this.kid,
      required this.question,
      this.selectedAnswer});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['qid'] = Variable<int>(qid);
    map['kid'] = Variable<String>(kid);
    map['question'] = Variable<String>(question);
    if (!nullToAbsent || selectedAnswer != null) {
      map['selected_answer'] = Variable<String>(selectedAnswer);
    }
    return map;
  }

  KanjiQuizQuestionsCompanion toCompanion(bool nullToAbsent) {
    return KanjiQuizQuestionsCompanion(
      id: Value(id),
      qid: Value(qid),
      kid: Value(kid),
      question: Value(question),
      selectedAnswer: selectedAnswer == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedAnswer),
    );
  }

  factory KanjiQuizQuestion.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KanjiQuizQuestion(
      id: serializer.fromJson<int>(json['id']),
      qid: serializer.fromJson<int>(json['qid']),
      kid: serializer.fromJson<String>(json['kid']),
      question: serializer.fromJson<String>(json['question']),
      selectedAnswer: serializer.fromJson<String?>(json['selectedAnswer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'qid': serializer.toJson<int>(qid),
      'kid': serializer.toJson<String>(kid),
      'question': serializer.toJson<String>(question),
      'selectedAnswer': serializer.toJson<String?>(selectedAnswer),
    };
  }

  KanjiQuizQuestion copyWith(
          {int? id,
          int? qid,
          String? kid,
          String? question,
          Value<String?> selectedAnswer = const Value.absent()}) =>
      KanjiQuizQuestion(
        id: id ?? this.id,
        qid: qid ?? this.qid,
        kid: kid ?? this.kid,
        question: question ?? this.question,
        selectedAnswer:
            selectedAnswer.present ? selectedAnswer.value : this.selectedAnswer,
      );
  KanjiQuizQuestion copyWithCompanion(KanjiQuizQuestionsCompanion data) {
    return KanjiQuizQuestion(
      id: data.id.present ? data.id.value : this.id,
      qid: data.qid.present ? data.qid.value : this.qid,
      kid: data.kid.present ? data.kid.value : this.kid,
      question: data.question.present ? data.question.value : this.question,
      selectedAnswer: data.selectedAnswer.present
          ? data.selectedAnswer.value
          : this.selectedAnswer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KanjiQuizQuestion(')
          ..write('id: $id, ')
          ..write('qid: $qid, ')
          ..write('kid: $kid, ')
          ..write('question: $question, ')
          ..write('selectedAnswer: $selectedAnswer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, qid, kid, question, selectedAnswer);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KanjiQuizQuestion &&
          other.id == this.id &&
          other.qid == this.qid &&
          other.kid == this.kid &&
          other.question == this.question &&
          other.selectedAnswer == this.selectedAnswer);
}

class KanjiQuizQuestionsCompanion extends UpdateCompanion<KanjiQuizQuestion> {
  final Value<int> id;
  final Value<int> qid;
  final Value<String> kid;
  final Value<String> question;
  final Value<String?> selectedAnswer;
  const KanjiQuizQuestionsCompanion({
    this.id = const Value.absent(),
    this.qid = const Value.absent(),
    this.kid = const Value.absent(),
    this.question = const Value.absent(),
    this.selectedAnswer = const Value.absent(),
  });
  KanjiQuizQuestionsCompanion.insert({
    this.id = const Value.absent(),
    required int qid,
    required String kid,
    required String question,
    this.selectedAnswer = const Value.absent(),
  })  : qid = Value(qid),
        kid = Value(kid),
        question = Value(question);
  static Insertable<KanjiQuizQuestion> custom({
    Expression<int>? id,
    Expression<int>? qid,
    Expression<String>? kid,
    Expression<String>? question,
    Expression<String>? selectedAnswer,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (qid != null) 'qid': qid,
      if (kid != null) 'kid': kid,
      if (question != null) 'question': question,
      if (selectedAnswer != null) 'selected_answer': selectedAnswer,
    });
  }

  KanjiQuizQuestionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? qid,
      Value<String>? kid,
      Value<String>? question,
      Value<String?>? selectedAnswer}) {
    return KanjiQuizQuestionsCompanion(
      id: id ?? this.id,
      qid: qid ?? this.qid,
      kid: kid ?? this.kid,
      question: question ?? this.question,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (qid.present) {
      map['qid'] = Variable<int>(qid.value);
    }
    if (kid.present) {
      map['kid'] = Variable<String>(kid.value);
    }
    if (question.present) {
      map['question'] = Variable<String>(question.value);
    }
    if (selectedAnswer.present) {
      map['selected_answer'] = Variable<String>(selectedAnswer.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KanjiQuizQuestionsCompanion(')
          ..write('id: $id, ')
          ..write('qid: $qid, ')
          ..write('kid: $kid, ')
          ..write('question: $question, ')
          ..write('selectedAnswer: $selectedAnswer')
          ..write(')'))
        .toString();
  }
}

class $GrammarQuizQuestionsTable extends GrammarQuizQuestions
    with TableInfo<$GrammarQuizQuestionsTable, GrammarQuizQuestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarQuizQuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _qidMeta = const VerificationMeta('qid');
  @override
  late final GeneratedColumn<int> qid = GeneratedColumn<int>(
      'qid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES quizs (id)'));
  static const VerificationMeta _gidMeta = const VerificationMeta('gid');
  @override
  late final GeneratedColumn<int> gid = GeneratedColumn<int>(
      'gid', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES grammar_rules (id)'));
  static const VerificationMeta _questionMeta =
      const VerificationMeta('question');
  @override
  late final GeneratedColumn<String> question = GeneratedColumn<String>(
      'question', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _selectedAnswerMeta =
      const VerificationMeta('selectedAnswer');
  @override
  late final GeneratedColumn<String> selectedAnswer = GeneratedColumn<String>(
      'selected_answer', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, qid, gid, question, selectedAnswer];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grammar_quiz_questions';
  @override
  VerificationContext validateIntegrity(
      Insertable<GrammarQuizQuestion> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('qid')) {
      context.handle(
          _qidMeta, qid.isAcceptableOrUnknown(data['qid']!, _qidMeta));
    } else if (isInserting) {
      context.missing(_qidMeta);
    }
    if (data.containsKey('gid')) {
      context.handle(
          _gidMeta, gid.isAcceptableOrUnknown(data['gid']!, _gidMeta));
    } else if (isInserting) {
      context.missing(_gidMeta);
    }
    if (data.containsKey('question')) {
      context.handle(_questionMeta,
          question.isAcceptableOrUnknown(data['question']!, _questionMeta));
    } else if (isInserting) {
      context.missing(_questionMeta);
    }
    if (data.containsKey('selected_answer')) {
      context.handle(
          _selectedAnswerMeta,
          selectedAnswer.isAcceptableOrUnknown(
              data['selected_answer']!, _selectedAnswerMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrammarQuizQuestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarQuizQuestion(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      qid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qid'])!,
      gid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}gid'])!,
      question: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}question'])!,
      selectedAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}selected_answer']),
    );
  }

  @override
  $GrammarQuizQuestionsTable createAlias(String alias) {
    return $GrammarQuizQuestionsTable(attachedDatabase, alias);
  }
}

class GrammarQuizQuestion extends DataClass
    implements Insertable<GrammarQuizQuestion> {
  final int id;
  final int qid;
  final int gid;
  final String question;
  final String? selectedAnswer;
  const GrammarQuizQuestion(
      {required this.id,
      required this.qid,
      required this.gid,
      required this.question,
      this.selectedAnswer});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['qid'] = Variable<int>(qid);
    map['gid'] = Variable<int>(gid);
    map['question'] = Variable<String>(question);
    if (!nullToAbsent || selectedAnswer != null) {
      map['selected_answer'] = Variable<String>(selectedAnswer);
    }
    return map;
  }

  GrammarQuizQuestionsCompanion toCompanion(bool nullToAbsent) {
    return GrammarQuizQuestionsCompanion(
      id: Value(id),
      qid: Value(qid),
      gid: Value(gid),
      question: Value(question),
      selectedAnswer: selectedAnswer == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedAnswer),
    );
  }

  factory GrammarQuizQuestion.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarQuizQuestion(
      id: serializer.fromJson<int>(json['id']),
      qid: serializer.fromJson<int>(json['qid']),
      gid: serializer.fromJson<int>(json['gid']),
      question: serializer.fromJson<String>(json['question']),
      selectedAnswer: serializer.fromJson<String?>(json['selectedAnswer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'qid': serializer.toJson<int>(qid),
      'gid': serializer.toJson<int>(gid),
      'question': serializer.toJson<String>(question),
      'selectedAnswer': serializer.toJson<String?>(selectedAnswer),
    };
  }

  GrammarQuizQuestion copyWith(
          {int? id,
          int? qid,
          int? gid,
          String? question,
          Value<String?> selectedAnswer = const Value.absent()}) =>
      GrammarQuizQuestion(
        id: id ?? this.id,
        qid: qid ?? this.qid,
        gid: gid ?? this.gid,
        question: question ?? this.question,
        selectedAnswer:
            selectedAnswer.present ? selectedAnswer.value : this.selectedAnswer,
      );
  GrammarQuizQuestion copyWithCompanion(GrammarQuizQuestionsCompanion data) {
    return GrammarQuizQuestion(
      id: data.id.present ? data.id.value : this.id,
      qid: data.qid.present ? data.qid.value : this.qid,
      gid: data.gid.present ? data.gid.value : this.gid,
      question: data.question.present ? data.question.value : this.question,
      selectedAnswer: data.selectedAnswer.present
          ? data.selectedAnswer.value
          : this.selectedAnswer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrammarQuizQuestion(')
          ..write('id: $id, ')
          ..write('qid: $qid, ')
          ..write('gid: $gid, ')
          ..write('question: $question, ')
          ..write('selectedAnswer: $selectedAnswer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, qid, gid, question, selectedAnswer);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarQuizQuestion &&
          other.id == this.id &&
          other.qid == this.qid &&
          other.gid == this.gid &&
          other.question == this.question &&
          other.selectedAnswer == this.selectedAnswer);
}

class GrammarQuizQuestionsCompanion
    extends UpdateCompanion<GrammarQuizQuestion> {
  final Value<int> id;
  final Value<int> qid;
  final Value<int> gid;
  final Value<String> question;
  final Value<String?> selectedAnswer;
  const GrammarQuizQuestionsCompanion({
    this.id = const Value.absent(),
    this.qid = const Value.absent(),
    this.gid = const Value.absent(),
    this.question = const Value.absent(),
    this.selectedAnswer = const Value.absent(),
  });
  GrammarQuizQuestionsCompanion.insert({
    this.id = const Value.absent(),
    required int qid,
    required int gid,
    required String question,
    this.selectedAnswer = const Value.absent(),
  })  : qid = Value(qid),
        gid = Value(gid),
        question = Value(question);
  static Insertable<GrammarQuizQuestion> custom({
    Expression<int>? id,
    Expression<int>? qid,
    Expression<int>? gid,
    Expression<String>? question,
    Expression<String>? selectedAnswer,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (qid != null) 'qid': qid,
      if (gid != null) 'gid': gid,
      if (question != null) 'question': question,
      if (selectedAnswer != null) 'selected_answer': selectedAnswer,
    });
  }

  GrammarQuizQuestionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? qid,
      Value<int>? gid,
      Value<String>? question,
      Value<String?>? selectedAnswer}) {
    return GrammarQuizQuestionsCompanion(
      id: id ?? this.id,
      qid: qid ?? this.qid,
      gid: gid ?? this.gid,
      question: question ?? this.question,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (qid.present) {
      map['qid'] = Variable<int>(qid.value);
    }
    if (gid.present) {
      map['gid'] = Variable<int>(gid.value);
    }
    if (question.present) {
      map['question'] = Variable<String>(question.value);
    }
    if (selectedAnswer.present) {
      map['selected_answer'] = Variable<String>(selectedAnswer.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrammarQuizQuestionsCompanion(')
          ..write('id: $id, ')
          ..write('qid: $qid, ')
          ..write('gid: $gid, ')
          ..write('question: $question, ')
          ..write('selectedAnswer: $selectedAnswer')
          ..write(')'))
        .toString();
  }
}

class $FlashCardsTable extends FlashCards
    with TableInfo<$FlashCardsTable, FlashCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _widMeta = const VerificationMeta('wid');
  @override
  late final GeneratedColumn<String> wid = GeneratedColumn<String>(
      'wid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'UNIQUE REFERENCES words (string)'));
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<int> state = GeneratedColumn<int>(
      'state', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _intervalMeta =
      const VerificationMeta('interval');
  @override
  late final GeneratedColumn<double> interval = GeneratedColumn<double>(
      'interval', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _efMeta = const VerificationMeta('ef');
  @override
  late final GeneratedColumn<double> ef = GeneratedColumn<double>(
      'ef', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, wid, state, interval, ef, dueDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flash_cards';
  @override
  VerificationContext validateIntegrity(Insertable<FlashCard> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('wid')) {
      context.handle(
          _widMeta, wid.isAcceptableOrUnknown(data['wid']!, _widMeta));
    } else if (isInserting) {
      context.missing(_widMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('interval')) {
      context.handle(_intervalMeta,
          interval.isAcceptableOrUnknown(data['interval']!, _intervalMeta));
    } else if (isInserting) {
      context.missing(_intervalMeta);
    }
    if (data.containsKey('ef')) {
      context.handle(_efMeta, ef.isAcceptableOrUnknown(data['ef']!, _efMeta));
    } else if (isInserting) {
      context.missing(_efMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlashCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlashCard(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      wid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wid'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}state'])!,
      interval: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}interval'])!,
      ef: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}ef'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date']),
    );
  }

  @override
  $FlashCardsTable createAlias(String alias) {
    return $FlashCardsTable(attachedDatabase, alias);
  }
}

class FlashCard extends DataClass implements Insertable<FlashCard> {
  final int id;
  final String wid;
  final int state;
  final double interval;
  final double ef;
  final DateTime? dueDate;
  const FlashCard(
      {required this.id,
      required this.wid,
      required this.state,
      required this.interval,
      required this.ef,
      this.dueDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['wid'] = Variable<String>(wid);
    map['state'] = Variable<int>(state);
    map['interval'] = Variable<double>(interval);
    map['ef'] = Variable<double>(ef);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    return map;
  }

  FlashCardsCompanion toCompanion(bool nullToAbsent) {
    return FlashCardsCompanion(
      id: Value(id),
      wid: Value(wid),
      state: Value(state),
      interval: Value(interval),
      ef: Value(ef),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
    );
  }

  factory FlashCard.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlashCard(
      id: serializer.fromJson<int>(json['id']),
      wid: serializer.fromJson<String>(json['wid']),
      state: serializer.fromJson<int>(json['state']),
      interval: serializer.fromJson<double>(json['interval']),
      ef: serializer.fromJson<double>(json['ef']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'wid': serializer.toJson<String>(wid),
      'state': serializer.toJson<int>(state),
      'interval': serializer.toJson<double>(interval),
      'ef': serializer.toJson<double>(ef),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
    };
  }

  FlashCard copyWith(
          {int? id,
          String? wid,
          int? state,
          double? interval,
          double? ef,
          Value<DateTime?> dueDate = const Value.absent()}) =>
      FlashCard(
        id: id ?? this.id,
        wid: wid ?? this.wid,
        state: state ?? this.state,
        interval: interval ?? this.interval,
        ef: ef ?? this.ef,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
      );
  FlashCard copyWithCompanion(FlashCardsCompanion data) {
    return FlashCard(
      id: data.id.present ? data.id.value : this.id,
      wid: data.wid.present ? data.wid.value : this.wid,
      state: data.state.present ? data.state.value : this.state,
      interval: data.interval.present ? data.interval.value : this.interval,
      ef: data.ef.present ? data.ef.value : this.ef,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlashCard(')
          ..write('id: $id, ')
          ..write('wid: $wid, ')
          ..write('state: $state, ')
          ..write('interval: $interval, ')
          ..write('ef: $ef, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, wid, state, interval, ef, dueDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlashCard &&
          other.id == this.id &&
          other.wid == this.wid &&
          other.state == this.state &&
          other.interval == this.interval &&
          other.ef == this.ef &&
          other.dueDate == this.dueDate);
}

class FlashCardsCompanion extends UpdateCompanion<FlashCard> {
  final Value<int> id;
  final Value<String> wid;
  final Value<int> state;
  final Value<double> interval;
  final Value<double> ef;
  final Value<DateTime?> dueDate;
  const FlashCardsCompanion({
    this.id = const Value.absent(),
    this.wid = const Value.absent(),
    this.state = const Value.absent(),
    this.interval = const Value.absent(),
    this.ef = const Value.absent(),
    this.dueDate = const Value.absent(),
  });
  FlashCardsCompanion.insert({
    this.id = const Value.absent(),
    required String wid,
    required int state,
    required double interval,
    required double ef,
    this.dueDate = const Value.absent(),
  })  : wid = Value(wid),
        state = Value(state),
        interval = Value(interval),
        ef = Value(ef);
  static Insertable<FlashCard> custom({
    Expression<int>? id,
    Expression<String>? wid,
    Expression<int>? state,
    Expression<double>? interval,
    Expression<double>? ef,
    Expression<DateTime>? dueDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (wid != null) 'wid': wid,
      if (state != null) 'state': state,
      if (interval != null) 'interval': interval,
      if (ef != null) 'ef': ef,
      if (dueDate != null) 'due_date': dueDate,
    });
  }

  FlashCardsCompanion copyWith(
      {Value<int>? id,
      Value<String>? wid,
      Value<int>? state,
      Value<double>? interval,
      Value<double>? ef,
      Value<DateTime?>? dueDate}) {
    return FlashCardsCompanion(
      id: id ?? this.id,
      wid: wid ?? this.wid,
      state: state ?? this.state,
      interval: interval ?? this.interval,
      ef: ef ?? this.ef,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (wid.present) {
      map['wid'] = Variable<String>(wid.value);
    }
    if (state.present) {
      map['state'] = Variable<int>(state.value);
    }
    if (interval.present) {
      map['interval'] = Variable<double>(interval.value);
    }
    if (ef.present) {
      map['ef'] = Variable<double>(ef.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlashCardsCompanion(')
          ..write('id: $id, ')
          ..write('wid: $wid, ')
          ..write('state: $state, ')
          ..write('interval: $interval, ')
          ..write('ef: $ef, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }
}

class $FlashCardDayLogsTable extends FlashCardDayLogs
    with TableInfo<$FlashCardDayLogsTable, FlashCardDayLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashCardDayLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<DateTime> day = GeneratedColumn<DateTime>(
      'day', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _completedMeta =
      const VerificationMeta('completed');
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
      'completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("completed" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [day, completed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flash_card_day_logs';
  @override
  VerificationContext validateIntegrity(Insertable<FlashCardDayLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
          _dayMeta, day.isAcceptableOrUnknown(data['day']!, _dayMeta));
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(_completedMeta,
          completed.isAcceptableOrUnknown(data['completed']!, _completedMeta));
    } else if (isInserting) {
      context.missing(_completedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  FlashCardDayLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlashCardDayLog(
      day: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}day'])!,
      completed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}completed'])!,
    );
  }

  @override
  $FlashCardDayLogsTable createAlias(String alias) {
    return $FlashCardDayLogsTable(attachedDatabase, alias);
  }
}

class FlashCardDayLog extends DataClass implements Insertable<FlashCardDayLog> {
  final DateTime day;
  final bool completed;
  const FlashCardDayLog({required this.day, required this.completed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<DateTime>(day);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  FlashCardDayLogsCompanion toCompanion(bool nullToAbsent) {
    return FlashCardDayLogsCompanion(
      day: Value(day),
      completed: Value(completed),
    );
  }

  factory FlashCardDayLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlashCardDayLog(
      day: serializer.fromJson<DateTime>(json['day']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<DateTime>(day),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  FlashCardDayLog copyWith({DateTime? day, bool? completed}) => FlashCardDayLog(
        day: day ?? this.day,
        completed: completed ?? this.completed,
      );
  FlashCardDayLog copyWithCompanion(FlashCardDayLogsCompanion data) {
    return FlashCardDayLog(
      day: data.day.present ? data.day.value : this.day,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlashCardDayLog(')
          ..write('day: $day, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(day, completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlashCardDayLog &&
          other.day == this.day &&
          other.completed == this.completed);
}

class FlashCardDayLogsCompanion extends UpdateCompanion<FlashCardDayLog> {
  final Value<DateTime> day;
  final Value<bool> completed;
  final Value<int> rowid;
  const FlashCardDayLogsCompanion({
    this.day = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FlashCardDayLogsCompanion.insert({
    required DateTime day,
    required bool completed,
    this.rowid = const Value.absent(),
  })  : day = Value(day),
        completed = Value(completed);
  static Insertable<FlashCardDayLog> custom({
    Expression<DateTime>? day,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FlashCardDayLogsCompanion copyWith(
      {Value<DateTime>? day, Value<bool>? completed, Value<int>? rowid}) {
    return FlashCardDayLogsCompanion(
      day: day ?? this.day,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<DateTime>(day.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlashCardDayLogsCompanion(')
          ..write('day: $day, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(e);
  $DatabaseManager get managers => $DatabaseManager(this);
  late final $SubtitlesTable subtitles = $SubtitlesTable(this);
  late final $LinesTable lines = $LinesTable(this);
  late final $WordsTable words = $WordsTable(this);
  late final $KanjiTable kanji = $KanjiTable(this);
  late final $NestedWordsTable nestedWords = $NestedWordsTable(this);
  late final $LineWordsTable lineWords = $LineWordsTable(this);
  late final $WordKanjiTable wordKanji = $WordKanjiTable(this);
  late final $GrammarRulesTable grammarRules = $GrammarRulesTable(this);
  late final $GrammarRuleWordsTable grammarRuleWords =
      $GrammarRuleWordsTable(this);
  late final $WordGrammarModificationsTable wordGrammarModifications =
      $WordGrammarModificationsTable(this);
  late final $QuizsTable quizs = $QuizsTable(this);
  late final $WordQuizQuestionsTable wordQuizQuestions =
      $WordQuizQuestionsTable(this);
  late final $KanjiQuizQuestionsTable kanjiQuizQuestions =
      $KanjiQuizQuestionsTable(this);
  late final $GrammarQuizQuestionsTable grammarQuizQuestions =
      $GrammarQuizQuestionsTable(this);
  late final $FlashCardsTable flashCards = $FlashCardsTable(this);
  late final $FlashCardDayLogsTable flashCardDayLogs =
      $FlashCardDayLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        subtitles,
        lines,
        words,
        kanji,
        nestedWords,
        lineWords,
        wordKanji,
        grammarRules,
        grammarRuleWords,
        wordGrammarModifications,
        quizs,
        wordQuizQuestions,
        kanjiQuizQuestions,
        grammarQuizQuestions,
        flashCards,
        flashCardDayLogs
      ];
}

typedef $$SubtitlesTableCreateCompanionBuilder = SubtitlesCompanion Function({
  Value<int> id,
  required String name,
});
typedef $$SubtitlesTableUpdateCompanionBuilder = SubtitlesCompanion Function({
  Value<int> id,
  Value<String> name,
});

final class $$SubtitlesTableReferences
    extends BaseReferences<_$Database, $SubtitlesTable, Subtitle> {
  $$SubtitlesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LinesTable, List<Line>> _linesRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.lines,
          aliasName: $_aliasNameGenerator(db.subtitles.id, db.lines.sid));

  $$LinesTableProcessedTableManager get linesRefs {
    final manager = $$LinesTableTableManager($_db, $_db.lines)
        .filter((f) => f.sid.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_linesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SubtitlesTableFilterComposer
    extends Composer<_$Database, $SubtitlesTable> {
  $$SubtitlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  Expression<bool> linesRefs(
      Expression<bool> Function($$LinesTableFilterComposer f) f) {
    final $$LinesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lines,
        getReferencedColumn: (t) => t.sid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LinesTableFilterComposer(
              $db: $db,
              $table: $db.lines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SubtitlesTableOrderingComposer
    extends Composer<_$Database, $SubtitlesTable> {
  $$SubtitlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$SubtitlesTableAnnotationComposer
    extends Composer<_$Database, $SubtitlesTable> {
  $$SubtitlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> linesRefs<T extends Object>(
      Expression<T> Function($$LinesTableAnnotationComposer a) f) {
    final $$LinesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lines,
        getReferencedColumn: (t) => t.sid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LinesTableAnnotationComposer(
              $db: $db,
              $table: $db.lines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SubtitlesTableTableManager extends RootTableManager<
    _$Database,
    $SubtitlesTable,
    Subtitle,
    $$SubtitlesTableFilterComposer,
    $$SubtitlesTableOrderingComposer,
    $$SubtitlesTableAnnotationComposer,
    $$SubtitlesTableCreateCompanionBuilder,
    $$SubtitlesTableUpdateCompanionBuilder,
    (Subtitle, $$SubtitlesTableReferences),
    Subtitle,
    PrefetchHooks Function({bool linesRefs})> {
  $$SubtitlesTableTableManager(_$Database db, $SubtitlesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubtitlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubtitlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubtitlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              SubtitlesCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) =>
              SubtitlesCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SubtitlesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({linesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (linesRefs) db.lines],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (linesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$SubtitlesTableReferences._linesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SubtitlesTableReferences(db, table, p0).linesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.sid == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SubtitlesTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $SubtitlesTable,
    Subtitle,
    $$SubtitlesTableFilterComposer,
    $$SubtitlesTableOrderingComposer,
    $$SubtitlesTableAnnotationComposer,
    $$SubtitlesTableCreateCompanionBuilder,
    $$SubtitlesTableUpdateCompanionBuilder,
    (Subtitle, $$SubtitlesTableReferences),
    Subtitle,
    PrefetchHooks Function({bool linesRefs})>;
typedef $$LinesTableCreateCompanionBuilder = LinesCompanion Function({
  Value<int> id,
  required String string,
  required String hiragana,
  required String translation,
  required int index,
  required int sid,
  Value<String?> geminiExplanation,
  required double subtitleStartTime,
  required double subtitleEndTime,
});
typedef $$LinesTableUpdateCompanionBuilder = LinesCompanion Function({
  Value<int> id,
  Value<String> string,
  Value<String> hiragana,
  Value<String> translation,
  Value<int> index,
  Value<int> sid,
  Value<String?> geminiExplanation,
  Value<double> subtitleStartTime,
  Value<double> subtitleEndTime,
});

final class $$LinesTableReferences
    extends BaseReferences<_$Database, $LinesTable, Line> {
  $$LinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SubtitlesTable _sidTable(_$Database db) => db.subtitles
      .createAlias($_aliasNameGenerator(db.lines.sid, db.subtitles.id));

  $$SubtitlesTableProcessedTableManager get sid {
    final manager = $$SubtitlesTableTableManager($_db, $_db.subtitles)
        .filter((f) => f.id($_item.sid));
    final item = $_typedResult.readTableOrNull(_sidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LineWordsTable, List<LineWord>>
      _lineWordsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.lineWords,
              aliasName: $_aliasNameGenerator(db.lines.id, db.lineWords.lid));

  $$LineWordsTableProcessedTableManager get lineWordsRefs {
    final manager = $$LineWordsTableTableManager($_db, $_db.lineWords)
        .filter((f) => f.lid.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_lineWordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LinesTableFilterComposer extends Composer<_$Database, $LinesTable> {
  $$LinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get string => $composableBuilder(
      column: $table.string, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hiragana => $composableBuilder(
      column: $table.hiragana, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get translation => $composableBuilder(
      column: $table.translation, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get index => $composableBuilder(
      column: $table.index, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get geminiExplanation => $composableBuilder(
      column: $table.geminiExplanation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get subtitleStartTime => $composableBuilder(
      column: $table.subtitleStartTime,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get subtitleEndTime => $composableBuilder(
      column: $table.subtitleEndTime,
      builder: (column) => ColumnFilters(column));

  $$SubtitlesTableFilterComposer get sid {
    final $$SubtitlesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sid,
        referencedTable: $db.subtitles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SubtitlesTableFilterComposer(
              $db: $db,
              $table: $db.subtitles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> lineWordsRefs(
      Expression<bool> Function($$LineWordsTableFilterComposer f) f) {
    final $$LineWordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lineWords,
        getReferencedColumn: (t) => t.lid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LineWordsTableFilterComposer(
              $db: $db,
              $table: $db.lineWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LinesTableOrderingComposer extends Composer<_$Database, $LinesTable> {
  $$LinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get string => $composableBuilder(
      column: $table.string, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hiragana => $composableBuilder(
      column: $table.hiragana, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get translation => $composableBuilder(
      column: $table.translation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get index => $composableBuilder(
      column: $table.index, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get geminiExplanation => $composableBuilder(
      column: $table.geminiExplanation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get subtitleStartTime => $composableBuilder(
      column: $table.subtitleStartTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get subtitleEndTime => $composableBuilder(
      column: $table.subtitleEndTime,
      builder: (column) => ColumnOrderings(column));

  $$SubtitlesTableOrderingComposer get sid {
    final $$SubtitlesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sid,
        referencedTable: $db.subtitles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SubtitlesTableOrderingComposer(
              $db: $db,
              $table: $db.subtitles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LinesTableAnnotationComposer extends Composer<_$Database, $LinesTable> {
  $$LinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get string =>
      $composableBuilder(column: $table.string, builder: (column) => column);

  GeneratedColumn<String> get hiragana =>
      $composableBuilder(column: $table.hiragana, builder: (column) => column);

  GeneratedColumn<String> get translation => $composableBuilder(
      column: $table.translation, builder: (column) => column);

  GeneratedColumn<int> get index =>
      $composableBuilder(column: $table.index, builder: (column) => column);

  GeneratedColumn<String> get geminiExplanation => $composableBuilder(
      column: $table.geminiExplanation, builder: (column) => column);

  GeneratedColumn<double> get subtitleStartTime => $composableBuilder(
      column: $table.subtitleStartTime, builder: (column) => column);

  GeneratedColumn<double> get subtitleEndTime => $composableBuilder(
      column: $table.subtitleEndTime, builder: (column) => column);

  $$SubtitlesTableAnnotationComposer get sid {
    final $$SubtitlesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sid,
        referencedTable: $db.subtitles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SubtitlesTableAnnotationComposer(
              $db: $db,
              $table: $db.subtitles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> lineWordsRefs<T extends Object>(
      Expression<T> Function($$LineWordsTableAnnotationComposer a) f) {
    final $$LineWordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lineWords,
        getReferencedColumn: (t) => t.lid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LineWordsTableAnnotationComposer(
              $db: $db,
              $table: $db.lineWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LinesTableTableManager extends RootTableManager<
    _$Database,
    $LinesTable,
    Line,
    $$LinesTableFilterComposer,
    $$LinesTableOrderingComposer,
    $$LinesTableAnnotationComposer,
    $$LinesTableCreateCompanionBuilder,
    $$LinesTableUpdateCompanionBuilder,
    (Line, $$LinesTableReferences),
    Line,
    PrefetchHooks Function({bool sid, bool lineWordsRefs})> {
  $$LinesTableTableManager(_$Database db, $LinesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> string = const Value.absent(),
            Value<String> hiragana = const Value.absent(),
            Value<String> translation = const Value.absent(),
            Value<int> index = const Value.absent(),
            Value<int> sid = const Value.absent(),
            Value<String?> geminiExplanation = const Value.absent(),
            Value<double> subtitleStartTime = const Value.absent(),
            Value<double> subtitleEndTime = const Value.absent(),
          }) =>
              LinesCompanion(
            id: id,
            string: string,
            hiragana: hiragana,
            translation: translation,
            index: index,
            sid: sid,
            geminiExplanation: geminiExplanation,
            subtitleStartTime: subtitleStartTime,
            subtitleEndTime: subtitleEndTime,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String string,
            required String hiragana,
            required String translation,
            required int index,
            required int sid,
            Value<String?> geminiExplanation = const Value.absent(),
            required double subtitleStartTime,
            required double subtitleEndTime,
          }) =>
              LinesCompanion.insert(
            id: id,
            string: string,
            hiragana: hiragana,
            translation: translation,
            index: index,
            sid: sid,
            geminiExplanation: geminiExplanation,
            subtitleStartTime: subtitleStartTime,
            subtitleEndTime: subtitleEndTime,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$LinesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({sid = false, lineWordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lineWordsRefs) db.lineWords],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (sid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sid,
                    referencedTable: $$LinesTableReferences._sidTable(db),
                    referencedColumn: $$LinesTableReferences._sidTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lineWordsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$LinesTableReferences._lineWordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LinesTableReferences(db, table, p0).lineWordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.lid == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LinesTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $LinesTable,
    Line,
    $$LinesTableFilterComposer,
    $$LinesTableOrderingComposer,
    $$LinesTableAnnotationComposer,
    $$LinesTableCreateCompanionBuilder,
    $$LinesTableUpdateCompanionBuilder,
    (Line, $$LinesTableReferences),
    Line,
    PrefetchHooks Function({bool sid, bool lineWordsRefs})>;
typedef $$WordsTableCreateCompanionBuilder = WordsCompanion Function({
  required String string,
  required String hiragana,
  required String translation,
  required String type,
  Value<int> rowid,
});
typedef $$WordsTableUpdateCompanionBuilder = WordsCompanion Function({
  Value<String> string,
  Value<String> hiragana,
  Value<String> translation,
  Value<String> type,
  Value<int> rowid,
});

final class $$WordsTableReferences
    extends BaseReferences<_$Database, $WordsTable, Word> {
  $$WordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NestedWordsTable, List<NestedWord>>
      _parentNestedWordsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.nestedWords,
          aliasName:
              $_aliasNameGenerator(db.words.string, db.nestedWords.parentWord));

  $$NestedWordsTableProcessedTableManager get parentNestedWords {
    final manager = $$NestedWordsTableTableManager($_db, $_db.nestedWords)
        .filter((f) => f.parentWord.string($_item.string));

    final cache = $_typedResult.readTableOrNull(_parentNestedWordsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$NestedWordsTable, List<NestedWord>>
      _childNestedWordsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.nestedWords,
          aliasName:
              $_aliasNameGenerator(db.words.string, db.nestedWords.childWord));

  $$NestedWordsTableProcessedTableManager get childNestedWords {
    final manager = $$NestedWordsTableTableManager($_db, $_db.nestedWords)
        .filter((f) => f.childWord.string($_item.string));

    final cache = $_typedResult.readTableOrNull(_childNestedWordsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$LineWordsTable, List<LineWord>>
      _lineWordsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.lineWords,
          aliasName: $_aliasNameGenerator(db.words.string, db.lineWords.wid));

  $$LineWordsTableProcessedTableManager get lineWordsRefs {
    final manager = $$LineWordsTableTableManager($_db, $_db.lineWords)
        .filter((f) => f.wid.string($_item.string));

    final cache = $_typedResult.readTableOrNull(_lineWordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WordKanjiTable, List<WordKanjiData>>
      _wordKanjiRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.wordKanji,
          aliasName: $_aliasNameGenerator(db.words.string, db.wordKanji.wid));

  $$WordKanjiTableProcessedTableManager get wordKanjiRefs {
    final manager = $$WordKanjiTableTableManager($_db, $_db.wordKanji)
        .filter((f) => f.wid.string($_item.string));

    final cache = $_typedResult.readTableOrNull(_wordKanjiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$GrammarRuleWordsTable, List<GrammarRuleWord>>
      _grammarRuleWordsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.grammarRuleWords,
              aliasName: $_aliasNameGenerator(
                  db.words.string, db.grammarRuleWords.wid));

  $$GrammarRuleWordsTableProcessedTableManager get grammarRuleWordsRefs {
    final manager =
        $$GrammarRuleWordsTableTableManager($_db, $_db.grammarRuleWords)
            .filter((f) => f.wid.string($_item.string));

    final cache =
        $_typedResult.readTableOrNull(_grammarRuleWordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WordGrammarModificationsTable,
      List<WordGrammarModification>> _wordGrammarModificationsRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.wordGrammarModifications,
          aliasName: $_aliasNameGenerator(
              db.words.string, db.wordGrammarModifications.wid));

  $$WordGrammarModificationsTableProcessedTableManager
      get wordGrammarModificationsRefs {
    final manager = $$WordGrammarModificationsTableTableManager(
            $_db, $_db.wordGrammarModifications)
        .filter((f) => f.wid.string($_item.string));

    final cache =
        $_typedResult.readTableOrNull(_wordGrammarModificationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WordQuizQuestionsTable, List<WordQuizQuestion>>
      _wordQuizQuestionsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.wordQuizQuestions,
              aliasName: $_aliasNameGenerator(
                  db.words.string, db.wordQuizQuestions.wid));

  $$WordQuizQuestionsTableProcessedTableManager get wordQuizQuestionsRefs {
    final manager =
        $$WordQuizQuestionsTableTableManager($_db, $_db.wordQuizQuestions)
            .filter((f) => f.wid.string($_item.string));

    final cache =
        $_typedResult.readTableOrNull(_wordQuizQuestionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FlashCardsTable, List<FlashCard>>
      _flashCardsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.flashCards,
          aliasName: $_aliasNameGenerator(db.words.string, db.flashCards.wid));

  $$FlashCardsTableProcessedTableManager get flashCardsRefs {
    final manager = $$FlashCardsTableTableManager($_db, $_db.flashCards)
        .filter((f) => f.wid.string($_item.string));

    final cache = $_typedResult.readTableOrNull(_flashCardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WordsTableFilterComposer extends Composer<_$Database, $WordsTable> {
  $$WordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get string => $composableBuilder(
      column: $table.string, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hiragana => $composableBuilder(
      column: $table.hiragana, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get translation => $composableBuilder(
      column: $table.translation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  Expression<bool> parentNestedWords(
      Expression<bool> Function($$NestedWordsTableFilterComposer f) f) {
    final $$NestedWordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.nestedWords,
        getReferencedColumn: (t) => t.parentWord,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NestedWordsTableFilterComposer(
              $db: $db,
              $table: $db.nestedWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> childNestedWords(
      Expression<bool> Function($$NestedWordsTableFilterComposer f) f) {
    final $$NestedWordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.nestedWords,
        getReferencedColumn: (t) => t.childWord,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NestedWordsTableFilterComposer(
              $db: $db,
              $table: $db.nestedWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> lineWordsRefs(
      Expression<bool> Function($$LineWordsTableFilterComposer f) f) {
    final $$LineWordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.lineWords,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LineWordsTableFilterComposer(
              $db: $db,
              $table: $db.lineWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> wordKanjiRefs(
      Expression<bool> Function($$WordKanjiTableFilterComposer f) f) {
    final $$WordKanjiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.wordKanji,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordKanjiTableFilterComposer(
              $db: $db,
              $table: $db.wordKanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> grammarRuleWordsRefs(
      Expression<bool> Function($$GrammarRuleWordsTableFilterComposer f) f) {
    final $$GrammarRuleWordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.grammarRuleWords,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRuleWordsTableFilterComposer(
              $db: $db,
              $table: $db.grammarRuleWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> wordGrammarModificationsRefs(
      Expression<bool> Function($$WordGrammarModificationsTableFilterComposer f)
          f) {
    final $$WordGrammarModificationsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.string,
            referencedTable: $db.wordGrammarModifications,
            getReferencedColumn: (t) => t.wid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WordGrammarModificationsTableFilterComposer(
                  $db: $db,
                  $table: $db.wordGrammarModifications,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> wordQuizQuestionsRefs(
      Expression<bool> Function($$WordQuizQuestionsTableFilterComposer f) f) {
    final $$WordQuizQuestionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.wordQuizQuestions,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordQuizQuestionsTableFilterComposer(
              $db: $db,
              $table: $db.wordQuizQuestions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> flashCardsRefs(
      Expression<bool> Function($$FlashCardsTableFilterComposer f) f) {
    final $$FlashCardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.flashCards,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FlashCardsTableFilterComposer(
              $db: $db,
              $table: $db.flashCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WordsTableOrderingComposer extends Composer<_$Database, $WordsTable> {
  $$WordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get string => $composableBuilder(
      column: $table.string, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hiragana => $composableBuilder(
      column: $table.hiragana, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get translation => $composableBuilder(
      column: $table.translation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));
}

class $$WordsTableAnnotationComposer extends Composer<_$Database, $WordsTable> {
  $$WordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get string =>
      $composableBuilder(column: $table.string, builder: (column) => column);

  GeneratedColumn<String> get hiragana =>
      $composableBuilder(column: $table.hiragana, builder: (column) => column);

  GeneratedColumn<String> get translation => $composableBuilder(
      column: $table.translation, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  Expression<T> parentNestedWords<T extends Object>(
      Expression<T> Function($$NestedWordsTableAnnotationComposer a) f) {
    final $$NestedWordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.nestedWords,
        getReferencedColumn: (t) => t.parentWord,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NestedWordsTableAnnotationComposer(
              $db: $db,
              $table: $db.nestedWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> childNestedWords<T extends Object>(
      Expression<T> Function($$NestedWordsTableAnnotationComposer a) f) {
    final $$NestedWordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.nestedWords,
        getReferencedColumn: (t) => t.childWord,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NestedWordsTableAnnotationComposer(
              $db: $db,
              $table: $db.nestedWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> lineWordsRefs<T extends Object>(
      Expression<T> Function($$LineWordsTableAnnotationComposer a) f) {
    final $$LineWordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.lineWords,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LineWordsTableAnnotationComposer(
              $db: $db,
              $table: $db.lineWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> wordKanjiRefs<T extends Object>(
      Expression<T> Function($$WordKanjiTableAnnotationComposer a) f) {
    final $$WordKanjiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.wordKanji,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordKanjiTableAnnotationComposer(
              $db: $db,
              $table: $db.wordKanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> grammarRuleWordsRefs<T extends Object>(
      Expression<T> Function($$GrammarRuleWordsTableAnnotationComposer a) f) {
    final $$GrammarRuleWordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.grammarRuleWords,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRuleWordsTableAnnotationComposer(
              $db: $db,
              $table: $db.grammarRuleWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> wordGrammarModificationsRefs<T extends Object>(
      Expression<T> Function(
              $$WordGrammarModificationsTableAnnotationComposer a)
          f) {
    final $$WordGrammarModificationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.string,
            referencedTable: $db.wordGrammarModifications,
            getReferencedColumn: (t) => t.wid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WordGrammarModificationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.wordGrammarModifications,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> wordQuizQuestionsRefs<T extends Object>(
      Expression<T> Function($$WordQuizQuestionsTableAnnotationComposer a) f) {
    final $$WordQuizQuestionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.string,
            referencedTable: $db.wordQuizQuestions,
            getReferencedColumn: (t) => t.wid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WordQuizQuestionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.wordQuizQuestions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> flashCardsRefs<T extends Object>(
      Expression<T> Function($$FlashCardsTableAnnotationComposer a) f) {
    final $$FlashCardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.flashCards,
        getReferencedColumn: (t) => t.wid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FlashCardsTableAnnotationComposer(
              $db: $db,
              $table: $db.flashCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WordsTableTableManager extends RootTableManager<
    _$Database,
    $WordsTable,
    Word,
    $$WordsTableFilterComposer,
    $$WordsTableOrderingComposer,
    $$WordsTableAnnotationComposer,
    $$WordsTableCreateCompanionBuilder,
    $$WordsTableUpdateCompanionBuilder,
    (Word, $$WordsTableReferences),
    Word,
    PrefetchHooks Function(
        {bool parentNestedWords,
        bool childNestedWords,
        bool lineWordsRefs,
        bool wordKanjiRefs,
        bool grammarRuleWordsRefs,
        bool wordGrammarModificationsRefs,
        bool wordQuizQuestionsRefs,
        bool flashCardsRefs})> {
  $$WordsTableTableManager(_$Database db, $WordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> string = const Value.absent(),
            Value<String> hiragana = const Value.absent(),
            Value<String> translation = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WordsCompanion(
            string: string,
            hiragana: hiragana,
            translation: translation,
            type: type,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String string,
            required String hiragana,
            required String translation,
            required String type,
            Value<int> rowid = const Value.absent(),
          }) =>
              WordsCompanion.insert(
            string: string,
            hiragana: hiragana,
            translation: translation,
            type: type,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$WordsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {parentNestedWords = false,
              childNestedWords = false,
              lineWordsRefs = false,
              wordKanjiRefs = false,
              grammarRuleWordsRefs = false,
              wordGrammarModificationsRefs = false,
              wordQuizQuestionsRefs = false,
              flashCardsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (parentNestedWords) db.nestedWords,
                if (childNestedWords) db.nestedWords,
                if (lineWordsRefs) db.lineWords,
                if (wordKanjiRefs) db.wordKanji,
                if (grammarRuleWordsRefs) db.grammarRuleWords,
                if (wordGrammarModificationsRefs) db.wordGrammarModifications,
                if (wordQuizQuestionsRefs) db.wordQuizQuestions,
                if (flashCardsRefs) db.flashCards
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (parentNestedWords)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$WordsTableReferences._parentNestedWordsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0)
                                .parentNestedWords,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.parentWord == item.string),
                        typedResults: items),
                  if (childNestedWords)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$WordsTableReferences._childNestedWordsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0)
                                .childNestedWords,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.childWord == item.string),
                        typedResults: items),
                  if (lineWordsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$WordsTableReferences._lineWordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0).lineWordsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.wid == item.string),
                        typedResults: items),
                  if (wordKanjiRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$WordsTableReferences._wordKanjiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0).wordKanjiRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.wid == item.string),
                        typedResults: items),
                  if (grammarRuleWordsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$WordsTableReferences
                            ._grammarRuleWordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0)
                                .grammarRuleWordsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.wid == item.string),
                        typedResults: items),
                  if (wordGrammarModificationsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$WordsTableReferences
                            ._wordGrammarModificationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0)
                                .wordGrammarModificationsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.wid == item.string),
                        typedResults: items),
                  if (wordQuizQuestionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$WordsTableReferences
                            ._wordQuizQuestionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0)
                                .wordQuizQuestionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.wid == item.string),
                        typedResults: items),
                  if (flashCardsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$WordsTableReferences._flashCardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WordsTableReferences(db, table, p0)
                                .flashCardsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.wid == item.string),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WordsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $WordsTable,
    Word,
    $$WordsTableFilterComposer,
    $$WordsTableOrderingComposer,
    $$WordsTableAnnotationComposer,
    $$WordsTableCreateCompanionBuilder,
    $$WordsTableUpdateCompanionBuilder,
    (Word, $$WordsTableReferences),
    Word,
    PrefetchHooks Function(
        {bool parentNestedWords,
        bool childNestedWords,
        bool lineWordsRefs,
        bool wordKanjiRefs,
        bool grammarRuleWordsRefs,
        bool wordGrammarModificationsRefs,
        bool wordQuizQuestionsRefs,
        bool flashCardsRefs})>;
typedef $$KanjiTableCreateCompanionBuilder = KanjiCompanion Function({
  required String string,
  Value<int> rowid,
});
typedef $$KanjiTableUpdateCompanionBuilder = KanjiCompanion Function({
  Value<String> string,
  Value<int> rowid,
});

final class $$KanjiTableReferences
    extends BaseReferences<_$Database, $KanjiTable, KanjiData> {
  $$KanjiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WordKanjiTable, List<WordKanjiData>>
      _wordKanjiRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.wordKanji,
          aliasName: $_aliasNameGenerator(db.kanji.string, db.wordKanji.kid));

  $$WordKanjiTableProcessedTableManager get wordKanjiRefs {
    final manager = $$WordKanjiTableTableManager($_db, $_db.wordKanji)
        .filter((f) => f.kid.string($_item.string));

    final cache = $_typedResult.readTableOrNull(_wordKanjiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$KanjiQuizQuestionsTable, List<KanjiQuizQuestion>>
      _kanjiQuizQuestionsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.kanjiQuizQuestions,
              aliasName: $_aliasNameGenerator(
                  db.kanji.string, db.kanjiQuizQuestions.kid));

  $$KanjiQuizQuestionsTableProcessedTableManager get kanjiQuizQuestionsRefs {
    final manager =
        $$KanjiQuizQuestionsTableTableManager($_db, $_db.kanjiQuizQuestions)
            .filter((f) => f.kid.string($_item.string));

    final cache =
        $_typedResult.readTableOrNull(_kanjiQuizQuestionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$KanjiTableFilterComposer extends Composer<_$Database, $KanjiTable> {
  $$KanjiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get string => $composableBuilder(
      column: $table.string, builder: (column) => ColumnFilters(column));

  Expression<bool> wordKanjiRefs(
      Expression<bool> Function($$WordKanjiTableFilterComposer f) f) {
    final $$WordKanjiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.wordKanji,
        getReferencedColumn: (t) => t.kid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordKanjiTableFilterComposer(
              $db: $db,
              $table: $db.wordKanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> kanjiQuizQuestionsRefs(
      Expression<bool> Function($$KanjiQuizQuestionsTableFilterComposer f) f) {
    final $$KanjiQuizQuestionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.kanjiQuizQuestions,
        getReferencedColumn: (t) => t.kid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiQuizQuestionsTableFilterComposer(
              $db: $db,
              $table: $db.kanjiQuizQuestions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$KanjiTableOrderingComposer extends Composer<_$Database, $KanjiTable> {
  $$KanjiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get string => $composableBuilder(
      column: $table.string, builder: (column) => ColumnOrderings(column));
}

class $$KanjiTableAnnotationComposer extends Composer<_$Database, $KanjiTable> {
  $$KanjiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get string =>
      $composableBuilder(column: $table.string, builder: (column) => column);

  Expression<T> wordKanjiRefs<T extends Object>(
      Expression<T> Function($$WordKanjiTableAnnotationComposer a) f) {
    final $$WordKanjiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.string,
        referencedTable: $db.wordKanji,
        getReferencedColumn: (t) => t.kid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordKanjiTableAnnotationComposer(
              $db: $db,
              $table: $db.wordKanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> kanjiQuizQuestionsRefs<T extends Object>(
      Expression<T> Function($$KanjiQuizQuestionsTableAnnotationComposer a) f) {
    final $$KanjiQuizQuestionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.string,
            referencedTable: $db.kanjiQuizQuestions,
            getReferencedColumn: (t) => t.kid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$KanjiQuizQuestionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.kanjiQuizQuestions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$KanjiTableTableManager extends RootTableManager<
    _$Database,
    $KanjiTable,
    KanjiData,
    $$KanjiTableFilterComposer,
    $$KanjiTableOrderingComposer,
    $$KanjiTableAnnotationComposer,
    $$KanjiTableCreateCompanionBuilder,
    $$KanjiTableUpdateCompanionBuilder,
    (KanjiData, $$KanjiTableReferences),
    KanjiData,
    PrefetchHooks Function({bool wordKanjiRefs, bool kanjiQuizQuestionsRefs})> {
  $$KanjiTableTableManager(_$Database db, $KanjiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KanjiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KanjiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KanjiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> string = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KanjiCompanion(
            string: string,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String string,
            Value<int> rowid = const Value.absent(),
          }) =>
              KanjiCompanion.insert(
            string: string,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$KanjiTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {wordKanjiRefs = false, kanjiQuizQuestionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (wordKanjiRefs) db.wordKanji,
                if (kanjiQuizQuestionsRefs) db.kanjiQuizQuestions
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (wordKanjiRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$KanjiTableReferences._wordKanjiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$KanjiTableReferences(db, table, p0).wordKanjiRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.kid == item.string),
                        typedResults: items),
                  if (kanjiQuizQuestionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$KanjiTableReferences
                            ._kanjiQuizQuestionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$KanjiTableReferences(db, table, p0)
                                .kanjiQuizQuestionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.kid == item.string),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$KanjiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $KanjiTable,
    KanjiData,
    $$KanjiTableFilterComposer,
    $$KanjiTableOrderingComposer,
    $$KanjiTableAnnotationComposer,
    $$KanjiTableCreateCompanionBuilder,
    $$KanjiTableUpdateCompanionBuilder,
    (KanjiData, $$KanjiTableReferences),
    KanjiData,
    PrefetchHooks Function({bool wordKanjiRefs, bool kanjiQuizQuestionsRefs})>;
typedef $$NestedWordsTableCreateCompanionBuilder = NestedWordsCompanion
    Function({
  required String parentWord,
  required String childWord,
  Value<int> rowid,
});
typedef $$NestedWordsTableUpdateCompanionBuilder = NestedWordsCompanion
    Function({
  Value<String> parentWord,
  Value<String> childWord,
  Value<int> rowid,
});

final class $$NestedWordsTableReferences
    extends BaseReferences<_$Database, $NestedWordsTable, NestedWord> {
  $$NestedWordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WordsTable _parentWordTable(_$Database db) => db.words.createAlias(
      $_aliasNameGenerator(db.nestedWords.parentWord, db.words.string));

  $$WordsTableProcessedTableManager get parentWord {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.parentWord));
    final item = $_typedResult.readTableOrNull(_parentWordTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WordsTable _childWordTable(_$Database db) => db.words.createAlias(
      $_aliasNameGenerator(db.nestedWords.childWord, db.words.string));

  $$WordsTableProcessedTableManager get childWord {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.childWord));
    final item = $_typedResult.readTableOrNull(_childWordTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$NestedWordsTableFilterComposer
    extends Composer<_$Database, $NestedWordsTable> {
  $$NestedWordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WordsTableFilterComposer get parentWord {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parentWord,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableFilterComposer get childWord {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.childWord,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NestedWordsTableOrderingComposer
    extends Composer<_$Database, $NestedWordsTable> {
  $$NestedWordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WordsTableOrderingComposer get parentWord {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parentWord,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableOrderingComposer get childWord {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.childWord,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NestedWordsTableAnnotationComposer
    extends Composer<_$Database, $NestedWordsTable> {
  $$NestedWordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WordsTableAnnotationComposer get parentWord {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parentWord,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableAnnotationComposer get childWord {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.childWord,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NestedWordsTableTableManager extends RootTableManager<
    _$Database,
    $NestedWordsTable,
    NestedWord,
    $$NestedWordsTableFilterComposer,
    $$NestedWordsTableOrderingComposer,
    $$NestedWordsTableAnnotationComposer,
    $$NestedWordsTableCreateCompanionBuilder,
    $$NestedWordsTableUpdateCompanionBuilder,
    (NestedWord, $$NestedWordsTableReferences),
    NestedWord,
    PrefetchHooks Function({bool parentWord, bool childWord})> {
  $$NestedWordsTableTableManager(_$Database db, $NestedWordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NestedWordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NestedWordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NestedWordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> parentWord = const Value.absent(),
            Value<String> childWord = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NestedWordsCompanion(
            parentWord: parentWord,
            childWord: childWord,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String parentWord,
            required String childWord,
            Value<int> rowid = const Value.absent(),
          }) =>
              NestedWordsCompanion.insert(
            parentWord: parentWord,
            childWord: childWord,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NestedWordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({parentWord = false, childWord = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (parentWord) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.parentWord,
                    referencedTable:
                        $$NestedWordsTableReferences._parentWordTable(db),
                    referencedColumn: $$NestedWordsTableReferences
                        ._parentWordTable(db)
                        .string,
                  ) as T;
                }
                if (childWord) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.childWord,
                    referencedTable:
                        $$NestedWordsTableReferences._childWordTable(db),
                    referencedColumn:
                        $$NestedWordsTableReferences._childWordTable(db).string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$NestedWordsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $NestedWordsTable,
    NestedWord,
    $$NestedWordsTableFilterComposer,
    $$NestedWordsTableOrderingComposer,
    $$NestedWordsTableAnnotationComposer,
    $$NestedWordsTableCreateCompanionBuilder,
    $$NestedWordsTableUpdateCompanionBuilder,
    (NestedWord, $$NestedWordsTableReferences),
    NestedWord,
    PrefetchHooks Function({bool parentWord, bool childWord})>;
typedef $$LineWordsTableCreateCompanionBuilder = LineWordsCompanion Function({
  required int lid,
  required String wid,
  Value<int> rowid,
});
typedef $$LineWordsTableUpdateCompanionBuilder = LineWordsCompanion Function({
  Value<int> lid,
  Value<String> wid,
  Value<int> rowid,
});

final class $$LineWordsTableReferences
    extends BaseReferences<_$Database, $LineWordsTable, LineWord> {
  $$LineWordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LinesTable _lidTable(_$Database db) =>
      db.lines.createAlias($_aliasNameGenerator(db.lineWords.lid, db.lines.id));

  $$LinesTableProcessedTableManager get lid {
    final manager = $$LinesTableTableManager($_db, $_db.lines)
        .filter((f) => f.id($_item.lid));
    final item = $_typedResult.readTableOrNull(_lidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WordsTable _widTable(_$Database db) => db.words
      .createAlias($_aliasNameGenerator(db.lineWords.wid, db.words.string));

  $$WordsTableProcessedTableManager get wid {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.wid));
    final item = $_typedResult.readTableOrNull(_widTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LineWordsTableFilterComposer
    extends Composer<_$Database, $LineWordsTable> {
  $$LineWordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$LinesTableFilterComposer get lid {
    final $$LinesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lid,
        referencedTable: $db.lines,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LinesTableFilterComposer(
              $db: $db,
              $table: $db.lines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableFilterComposer get wid {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LineWordsTableOrderingComposer
    extends Composer<_$Database, $LineWordsTable> {
  $$LineWordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$LinesTableOrderingComposer get lid {
    final $$LinesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lid,
        referencedTable: $db.lines,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LinesTableOrderingComposer(
              $db: $db,
              $table: $db.lines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableOrderingComposer get wid {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LineWordsTableAnnotationComposer
    extends Composer<_$Database, $LineWordsTable> {
  $$LineWordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$LinesTableAnnotationComposer get lid {
    final $$LinesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lid,
        referencedTable: $db.lines,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LinesTableAnnotationComposer(
              $db: $db,
              $table: $db.lines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableAnnotationComposer get wid {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LineWordsTableTableManager extends RootTableManager<
    _$Database,
    $LineWordsTable,
    LineWord,
    $$LineWordsTableFilterComposer,
    $$LineWordsTableOrderingComposer,
    $$LineWordsTableAnnotationComposer,
    $$LineWordsTableCreateCompanionBuilder,
    $$LineWordsTableUpdateCompanionBuilder,
    (LineWord, $$LineWordsTableReferences),
    LineWord,
    PrefetchHooks Function({bool lid, bool wid})> {
  $$LineWordsTableTableManager(_$Database db, $LineWordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LineWordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LineWordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LineWordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> lid = const Value.absent(),
            Value<String> wid = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LineWordsCompanion(
            lid: lid,
            wid: wid,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int lid,
            required String wid,
            Value<int> rowid = const Value.absent(),
          }) =>
              LineWordsCompanion.insert(
            lid: lid,
            wid: wid,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LineWordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({lid = false, wid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (lid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.lid,
                    referencedTable: $$LineWordsTableReferences._lidTable(db),
                    referencedColumn:
                        $$LineWordsTableReferences._lidTable(db).id,
                  ) as T;
                }
                if (wid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.wid,
                    referencedTable: $$LineWordsTableReferences._widTable(db),
                    referencedColumn:
                        $$LineWordsTableReferences._widTable(db).string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$LineWordsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $LineWordsTable,
    LineWord,
    $$LineWordsTableFilterComposer,
    $$LineWordsTableOrderingComposer,
    $$LineWordsTableAnnotationComposer,
    $$LineWordsTableCreateCompanionBuilder,
    $$LineWordsTableUpdateCompanionBuilder,
    (LineWord, $$LineWordsTableReferences),
    LineWord,
    PrefetchHooks Function({bool lid, bool wid})>;
typedef $$WordKanjiTableCreateCompanionBuilder = WordKanjiCompanion Function({
  required String wid,
  required String kid,
  Value<int> rowid,
});
typedef $$WordKanjiTableUpdateCompanionBuilder = WordKanjiCompanion Function({
  Value<String> wid,
  Value<String> kid,
  Value<int> rowid,
});

final class $$WordKanjiTableReferences
    extends BaseReferences<_$Database, $WordKanjiTable, WordKanjiData> {
  $$WordKanjiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WordsTable _widTable(_$Database db) => db.words
      .createAlias($_aliasNameGenerator(db.wordKanji.wid, db.words.string));

  $$WordsTableProcessedTableManager get wid {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.wid));
    final item = $_typedResult.readTableOrNull(_widTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $KanjiTable _kidTable(_$Database db) => db.kanji
      .createAlias($_aliasNameGenerator(db.wordKanji.kid, db.kanji.string));

  $$KanjiTableProcessedTableManager get kid {
    final manager = $$KanjiTableTableManager($_db, $_db.kanji)
        .filter((f) => f.string($_item.kid));
    final item = $_typedResult.readTableOrNull(_kidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$WordKanjiTableFilterComposer
    extends Composer<_$Database, $WordKanjiTable> {
  $$WordKanjiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WordsTableFilterComposer get wid {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KanjiTableFilterComposer get kid {
    final $$KanjiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.kid,
        referencedTable: $db.kanji,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiTableFilterComposer(
              $db: $db,
              $table: $db.kanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordKanjiTableOrderingComposer
    extends Composer<_$Database, $WordKanjiTable> {
  $$WordKanjiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WordsTableOrderingComposer get wid {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KanjiTableOrderingComposer get kid {
    final $$KanjiTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.kid,
        referencedTable: $db.kanji,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiTableOrderingComposer(
              $db: $db,
              $table: $db.kanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordKanjiTableAnnotationComposer
    extends Composer<_$Database, $WordKanjiTable> {
  $$WordKanjiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WordsTableAnnotationComposer get wid {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KanjiTableAnnotationComposer get kid {
    final $$KanjiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.kid,
        referencedTable: $db.kanji,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiTableAnnotationComposer(
              $db: $db,
              $table: $db.kanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordKanjiTableTableManager extends RootTableManager<
    _$Database,
    $WordKanjiTable,
    WordKanjiData,
    $$WordKanjiTableFilterComposer,
    $$WordKanjiTableOrderingComposer,
    $$WordKanjiTableAnnotationComposer,
    $$WordKanjiTableCreateCompanionBuilder,
    $$WordKanjiTableUpdateCompanionBuilder,
    (WordKanjiData, $$WordKanjiTableReferences),
    WordKanjiData,
    PrefetchHooks Function({bool wid, bool kid})> {
  $$WordKanjiTableTableManager(_$Database db, $WordKanjiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordKanjiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordKanjiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordKanjiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> wid = const Value.absent(),
            Value<String> kid = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WordKanjiCompanion(
            wid: wid,
            kid: kid,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String wid,
            required String kid,
            Value<int> rowid = const Value.absent(),
          }) =>
              WordKanjiCompanion.insert(
            wid: wid,
            kid: kid,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WordKanjiTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({wid = false, kid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (wid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.wid,
                    referencedTable: $$WordKanjiTableReferences._widTable(db),
                    referencedColumn:
                        $$WordKanjiTableReferences._widTable(db).string,
                  ) as T;
                }
                if (kid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.kid,
                    referencedTable: $$WordKanjiTableReferences._kidTable(db),
                    referencedColumn:
                        $$WordKanjiTableReferences._kidTable(db).string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$WordKanjiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $WordKanjiTable,
    WordKanjiData,
    $$WordKanjiTableFilterComposer,
    $$WordKanjiTableOrderingComposer,
    $$WordKanjiTableAnnotationComposer,
    $$WordKanjiTableCreateCompanionBuilder,
    $$WordKanjiTableUpdateCompanionBuilder,
    (WordKanjiData, $$WordKanjiTableReferences),
    WordKanjiData,
    PrefetchHooks Function({bool wid, bool kid})>;
typedef $$GrammarRulesTableCreateCompanionBuilder = GrammarRulesCompanion
    Function({
  Value<int> id,
  required String name,
  required String description,
});
typedef $$GrammarRulesTableUpdateCompanionBuilder = GrammarRulesCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<String> description,
});

final class $$GrammarRulesTableReferences
    extends BaseReferences<_$Database, $GrammarRulesTable, GrammarRule> {
  $$GrammarRulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GrammarRuleWordsTable, List<GrammarRuleWord>>
      _grammarRuleWordsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.grammarRuleWords,
              aliasName: $_aliasNameGenerator(
                  db.grammarRules.id, db.grammarRuleWords.gid));

  $$GrammarRuleWordsTableProcessedTableManager get grammarRuleWordsRefs {
    final manager =
        $$GrammarRuleWordsTableTableManager($_db, $_db.grammarRuleWords)
            .filter((f) => f.gid.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_grammarRuleWordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WordGrammarModificationsTable,
      List<WordGrammarModification>> _wordGrammarModificationsRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.wordGrammarModifications,
          aliasName: $_aliasNameGenerator(
              db.grammarRules.id, db.wordGrammarModifications.gid));

  $$WordGrammarModificationsTableProcessedTableManager
      get wordGrammarModificationsRefs {
    final manager = $$WordGrammarModificationsTableTableManager(
            $_db, $_db.wordGrammarModifications)
        .filter((f) => f.gid.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_wordGrammarModificationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$GrammarQuizQuestionsTable,
      List<GrammarQuizQuestion>> _grammarQuizQuestionsRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.grammarQuizQuestions,
          aliasName: $_aliasNameGenerator(
              db.grammarRules.id, db.grammarQuizQuestions.gid));

  $$GrammarQuizQuestionsTableProcessedTableManager
      get grammarQuizQuestionsRefs {
    final manager =
        $$GrammarQuizQuestionsTableTableManager($_db, $_db.grammarQuizQuestions)
            .filter((f) => f.gid.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_grammarQuizQuestionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$GrammarRulesTableFilterComposer
    extends Composer<_$Database, $GrammarRulesTable> {
  $$GrammarRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  Expression<bool> grammarRuleWordsRefs(
      Expression<bool> Function($$GrammarRuleWordsTableFilterComposer f) f) {
    final $$GrammarRuleWordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.grammarRuleWords,
        getReferencedColumn: (t) => t.gid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRuleWordsTableFilterComposer(
              $db: $db,
              $table: $db.grammarRuleWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> wordGrammarModificationsRefs(
      Expression<bool> Function($$WordGrammarModificationsTableFilterComposer f)
          f) {
    final $$WordGrammarModificationsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.wordGrammarModifications,
            getReferencedColumn: (t) => t.gid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WordGrammarModificationsTableFilterComposer(
                  $db: $db,
                  $table: $db.wordGrammarModifications,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> grammarQuizQuestionsRefs(
      Expression<bool> Function($$GrammarQuizQuestionsTableFilterComposer f)
          f) {
    final $$GrammarQuizQuestionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.grammarQuizQuestions,
        getReferencedColumn: (t) => t.gid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarQuizQuestionsTableFilterComposer(
              $db: $db,
              $table: $db.grammarQuizQuestions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GrammarRulesTableOrderingComposer
    extends Composer<_$Database, $GrammarRulesTable> {
  $$GrammarRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));
}

class $$GrammarRulesTableAnnotationComposer
    extends Composer<_$Database, $GrammarRulesTable> {
  $$GrammarRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  Expression<T> grammarRuleWordsRefs<T extends Object>(
      Expression<T> Function($$GrammarRuleWordsTableAnnotationComposer a) f) {
    final $$GrammarRuleWordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.grammarRuleWords,
        getReferencedColumn: (t) => t.gid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRuleWordsTableAnnotationComposer(
              $db: $db,
              $table: $db.grammarRuleWords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> wordGrammarModificationsRefs<T extends Object>(
      Expression<T> Function(
              $$WordGrammarModificationsTableAnnotationComposer a)
          f) {
    final $$WordGrammarModificationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.wordGrammarModifications,
            getReferencedColumn: (t) => t.gid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WordGrammarModificationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.wordGrammarModifications,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> grammarQuizQuestionsRefs<T extends Object>(
      Expression<T> Function($$GrammarQuizQuestionsTableAnnotationComposer a)
          f) {
    final $$GrammarQuizQuestionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.grammarQuizQuestions,
            getReferencedColumn: (t) => t.gid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GrammarQuizQuestionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.grammarQuizQuestions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$GrammarRulesTableTableManager extends RootTableManager<
    _$Database,
    $GrammarRulesTable,
    GrammarRule,
    $$GrammarRulesTableFilterComposer,
    $$GrammarRulesTableOrderingComposer,
    $$GrammarRulesTableAnnotationComposer,
    $$GrammarRulesTableCreateCompanionBuilder,
    $$GrammarRulesTableUpdateCompanionBuilder,
    (GrammarRule, $$GrammarRulesTableReferences),
    GrammarRule,
    PrefetchHooks Function(
        {bool grammarRuleWordsRefs,
        bool wordGrammarModificationsRefs,
        bool grammarQuizQuestionsRefs})> {
  $$GrammarRulesTableTableManager(_$Database db, $GrammarRulesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> description = const Value.absent(),
          }) =>
              GrammarRulesCompanion(
            id: id,
            name: name,
            description: description,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String description,
          }) =>
              GrammarRulesCompanion.insert(
            id: id,
            name: name,
            description: description,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$GrammarRulesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {grammarRuleWordsRefs = false,
              wordGrammarModificationsRefs = false,
              grammarQuizQuestionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (grammarRuleWordsRefs) db.grammarRuleWords,
                if (wordGrammarModificationsRefs) db.wordGrammarModifications,
                if (grammarQuizQuestionsRefs) db.grammarQuizQuestions
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (grammarRuleWordsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$GrammarRulesTableReferences
                            ._grammarRuleWordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GrammarRulesTableReferences(db, table, p0)
                                .grammarRuleWordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.gid == item.id),
                        typedResults: items),
                  if (wordGrammarModificationsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$GrammarRulesTableReferences
                            ._wordGrammarModificationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GrammarRulesTableReferences(db, table, p0)
                                .wordGrammarModificationsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.gid == item.id),
                        typedResults: items),
                  if (grammarQuizQuestionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$GrammarRulesTableReferences
                            ._grammarQuizQuestionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GrammarRulesTableReferences(db, table, p0)
                                .grammarQuizQuestionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.gid == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$GrammarRulesTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $GrammarRulesTable,
    GrammarRule,
    $$GrammarRulesTableFilterComposer,
    $$GrammarRulesTableOrderingComposer,
    $$GrammarRulesTableAnnotationComposer,
    $$GrammarRulesTableCreateCompanionBuilder,
    $$GrammarRulesTableUpdateCompanionBuilder,
    (GrammarRule, $$GrammarRulesTableReferences),
    GrammarRule,
    PrefetchHooks Function(
        {bool grammarRuleWordsRefs,
        bool wordGrammarModificationsRefs,
        bool grammarQuizQuestionsRefs})>;
typedef $$GrammarRuleWordsTableCreateCompanionBuilder
    = GrammarRuleWordsCompanion Function({
  required int gid,
  required String wid,
  Value<int> rowid,
});
typedef $$GrammarRuleWordsTableUpdateCompanionBuilder
    = GrammarRuleWordsCompanion Function({
  Value<int> gid,
  Value<String> wid,
  Value<int> rowid,
});

final class $$GrammarRuleWordsTableReferences extends BaseReferences<_$Database,
    $GrammarRuleWordsTable, GrammarRuleWord> {
  $$GrammarRuleWordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $GrammarRulesTable _gidTable(_$Database db) =>
      db.grammarRules.createAlias(
          $_aliasNameGenerator(db.grammarRuleWords.gid, db.grammarRules.id));

  $$GrammarRulesTableProcessedTableManager get gid {
    final manager = $$GrammarRulesTableTableManager($_db, $_db.grammarRules)
        .filter((f) => f.id($_item.gid));
    final item = $_typedResult.readTableOrNull(_gidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WordsTable _widTable(_$Database db) => db.words.createAlias(
      $_aliasNameGenerator(db.grammarRuleWords.wid, db.words.string));

  $$WordsTableProcessedTableManager get wid {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.wid));
    final item = $_typedResult.readTableOrNull(_widTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$GrammarRuleWordsTableFilterComposer
    extends Composer<_$Database, $GrammarRuleWordsTable> {
  $$GrammarRuleWordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$GrammarRulesTableFilterComposer get gid {
    final $$GrammarRulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableFilterComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableFilterComposer get wid {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarRuleWordsTableOrderingComposer
    extends Composer<_$Database, $GrammarRuleWordsTable> {
  $$GrammarRuleWordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$GrammarRulesTableOrderingComposer get gid {
    final $$GrammarRulesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableOrderingComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableOrderingComposer get wid {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarRuleWordsTableAnnotationComposer
    extends Composer<_$Database, $GrammarRuleWordsTable> {
  $$GrammarRuleWordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$GrammarRulesTableAnnotationComposer get gid {
    final $$GrammarRulesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableAnnotationComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableAnnotationComposer get wid {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarRuleWordsTableTableManager extends RootTableManager<
    _$Database,
    $GrammarRuleWordsTable,
    GrammarRuleWord,
    $$GrammarRuleWordsTableFilterComposer,
    $$GrammarRuleWordsTableOrderingComposer,
    $$GrammarRuleWordsTableAnnotationComposer,
    $$GrammarRuleWordsTableCreateCompanionBuilder,
    $$GrammarRuleWordsTableUpdateCompanionBuilder,
    (GrammarRuleWord, $$GrammarRuleWordsTableReferences),
    GrammarRuleWord,
    PrefetchHooks Function({bool gid, bool wid})> {
  $$GrammarRuleWordsTableTableManager(
      _$Database db, $GrammarRuleWordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarRuleWordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarRuleWordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarRuleWordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> gid = const Value.absent(),
            Value<String> wid = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GrammarRuleWordsCompanion(
            gid: gid,
            wid: wid,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int gid,
            required String wid,
            Value<int> rowid = const Value.absent(),
          }) =>
              GrammarRuleWordsCompanion.insert(
            gid: gid,
            wid: wid,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$GrammarRuleWordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({gid = false, wid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (gid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.gid,
                    referencedTable:
                        $$GrammarRuleWordsTableReferences._gidTable(db),
                    referencedColumn:
                        $$GrammarRuleWordsTableReferences._gidTable(db).id,
                  ) as T;
                }
                if (wid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.wid,
                    referencedTable:
                        $$GrammarRuleWordsTableReferences._widTable(db),
                    referencedColumn:
                        $$GrammarRuleWordsTableReferences._widTable(db).string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$GrammarRuleWordsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $GrammarRuleWordsTable,
    GrammarRuleWord,
    $$GrammarRuleWordsTableFilterComposer,
    $$GrammarRuleWordsTableOrderingComposer,
    $$GrammarRuleWordsTableAnnotationComposer,
    $$GrammarRuleWordsTableCreateCompanionBuilder,
    $$GrammarRuleWordsTableUpdateCompanionBuilder,
    (GrammarRuleWord, $$GrammarRuleWordsTableReferences),
    GrammarRuleWord,
    PrefetchHooks Function({bool gid, bool wid})>;
typedef $$WordGrammarModificationsTableCreateCompanionBuilder
    = WordGrammarModificationsCompanion Function({
  required int gid,
  required String wid,
  Value<int> rowid,
});
typedef $$WordGrammarModificationsTableUpdateCompanionBuilder
    = WordGrammarModificationsCompanion Function({
  Value<int> gid,
  Value<String> wid,
  Value<int> rowid,
});

final class $$WordGrammarModificationsTableReferences extends BaseReferences<
    _$Database, $WordGrammarModificationsTable, WordGrammarModification> {
  $$WordGrammarModificationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $GrammarRulesTable _gidTable(_$Database db) =>
      db.grammarRules.createAlias($_aliasNameGenerator(
          db.wordGrammarModifications.gid, db.grammarRules.id));

  $$GrammarRulesTableProcessedTableManager get gid {
    final manager = $$GrammarRulesTableTableManager($_db, $_db.grammarRules)
        .filter((f) => f.id($_item.gid));
    final item = $_typedResult.readTableOrNull(_gidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WordsTable _widTable(_$Database db) => db.words.createAlias(
      $_aliasNameGenerator(db.wordGrammarModifications.wid, db.words.string));

  $$WordsTableProcessedTableManager get wid {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.wid));
    final item = $_typedResult.readTableOrNull(_widTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$WordGrammarModificationsTableFilterComposer
    extends Composer<_$Database, $WordGrammarModificationsTable> {
  $$WordGrammarModificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$GrammarRulesTableFilterComposer get gid {
    final $$GrammarRulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableFilterComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableFilterComposer get wid {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordGrammarModificationsTableOrderingComposer
    extends Composer<_$Database, $WordGrammarModificationsTable> {
  $$WordGrammarModificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$GrammarRulesTableOrderingComposer get gid {
    final $$GrammarRulesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableOrderingComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableOrderingComposer get wid {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordGrammarModificationsTableAnnotationComposer
    extends Composer<_$Database, $WordGrammarModificationsTable> {
  $$WordGrammarModificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$GrammarRulesTableAnnotationComposer get gid {
    final $$GrammarRulesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableAnnotationComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableAnnotationComposer get wid {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordGrammarModificationsTableTableManager extends RootTableManager<
    _$Database,
    $WordGrammarModificationsTable,
    WordGrammarModification,
    $$WordGrammarModificationsTableFilterComposer,
    $$WordGrammarModificationsTableOrderingComposer,
    $$WordGrammarModificationsTableAnnotationComposer,
    $$WordGrammarModificationsTableCreateCompanionBuilder,
    $$WordGrammarModificationsTableUpdateCompanionBuilder,
    (WordGrammarModification, $$WordGrammarModificationsTableReferences),
    WordGrammarModification,
    PrefetchHooks Function({bool gid, bool wid})> {
  $$WordGrammarModificationsTableTableManager(
      _$Database db, $WordGrammarModificationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordGrammarModificationsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$WordGrammarModificationsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordGrammarModificationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> gid = const Value.absent(),
            Value<String> wid = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WordGrammarModificationsCompanion(
            gid: gid,
            wid: wid,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int gid,
            required String wid,
            Value<int> rowid = const Value.absent(),
          }) =>
              WordGrammarModificationsCompanion.insert(
            gid: gid,
            wid: wid,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WordGrammarModificationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({gid = false, wid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (gid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.gid,
                    referencedTable:
                        $$WordGrammarModificationsTableReferences._gidTable(db),
                    referencedColumn: $$WordGrammarModificationsTableReferences
                        ._gidTable(db)
                        .id,
                  ) as T;
                }
                if (wid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.wid,
                    referencedTable:
                        $$WordGrammarModificationsTableReferences._widTable(db),
                    referencedColumn: $$WordGrammarModificationsTableReferences
                        ._widTable(db)
                        .string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$WordGrammarModificationsTableProcessedTableManager
    = ProcessedTableManager<
        _$Database,
        $WordGrammarModificationsTable,
        WordGrammarModification,
        $$WordGrammarModificationsTableFilterComposer,
        $$WordGrammarModificationsTableOrderingComposer,
        $$WordGrammarModificationsTableAnnotationComposer,
        $$WordGrammarModificationsTableCreateCompanionBuilder,
        $$WordGrammarModificationsTableUpdateCompanionBuilder,
        (WordGrammarModification, $$WordGrammarModificationsTableReferences),
        WordGrammarModification,
        PrefetchHooks Function({bool gid, bool wid})>;
typedef $$QuizsTableCreateCompanionBuilder = QuizsCompanion Function({
  Value<int> id,
});
typedef $$QuizsTableUpdateCompanionBuilder = QuizsCompanion Function({
  Value<int> id,
});

final class $$QuizsTableReferences
    extends BaseReferences<_$Database, $QuizsTable, Quiz> {
  $$QuizsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WordQuizQuestionsTable, List<WordQuizQuestion>>
      _wordQuizQuestionsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.wordQuizQuestions,
              aliasName:
                  $_aliasNameGenerator(db.quizs.id, db.wordQuizQuestions.qid));

  $$WordQuizQuestionsTableProcessedTableManager get wordQuizQuestionsRefs {
    final manager =
        $$WordQuizQuestionsTableTableManager($_db, $_db.wordQuizQuestions)
            .filter((f) => f.qid.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_wordQuizQuestionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$KanjiQuizQuestionsTable, List<KanjiQuizQuestion>>
      _kanjiQuizQuestionsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.kanjiQuizQuestions,
              aliasName:
                  $_aliasNameGenerator(db.quizs.id, db.kanjiQuizQuestions.qid));

  $$KanjiQuizQuestionsTableProcessedTableManager get kanjiQuizQuestionsRefs {
    final manager =
        $$KanjiQuizQuestionsTableTableManager($_db, $_db.kanjiQuizQuestions)
            .filter((f) => f.qid.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_kanjiQuizQuestionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$GrammarQuizQuestionsTable,
      List<GrammarQuizQuestion>> _grammarQuizQuestionsRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.grammarQuizQuestions,
          aliasName:
              $_aliasNameGenerator(db.quizs.id, db.grammarQuizQuestions.qid));

  $$GrammarQuizQuestionsTableProcessedTableManager
      get grammarQuizQuestionsRefs {
    final manager =
        $$GrammarQuizQuestionsTableTableManager($_db, $_db.grammarQuizQuestions)
            .filter((f) => f.qid.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_grammarQuizQuestionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$QuizsTableFilterComposer extends Composer<_$Database, $QuizsTable> {
  $$QuizsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  Expression<bool> wordQuizQuestionsRefs(
      Expression<bool> Function($$WordQuizQuestionsTableFilterComposer f) f) {
    final $$WordQuizQuestionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.wordQuizQuestions,
        getReferencedColumn: (t) => t.qid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordQuizQuestionsTableFilterComposer(
              $db: $db,
              $table: $db.wordQuizQuestions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> kanjiQuizQuestionsRefs(
      Expression<bool> Function($$KanjiQuizQuestionsTableFilterComposer f) f) {
    final $$KanjiQuizQuestionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.kanjiQuizQuestions,
        getReferencedColumn: (t) => t.qid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiQuizQuestionsTableFilterComposer(
              $db: $db,
              $table: $db.kanjiQuizQuestions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> grammarQuizQuestionsRefs(
      Expression<bool> Function($$GrammarQuizQuestionsTableFilterComposer f)
          f) {
    final $$GrammarQuizQuestionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.grammarQuizQuestions,
        getReferencedColumn: (t) => t.qid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarQuizQuestionsTableFilterComposer(
              $db: $db,
              $table: $db.grammarQuizQuestions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$QuizsTableOrderingComposer extends Composer<_$Database, $QuizsTable> {
  $$QuizsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));
}

class $$QuizsTableAnnotationComposer extends Composer<_$Database, $QuizsTable> {
  $$QuizsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  Expression<T> wordQuizQuestionsRefs<T extends Object>(
      Expression<T> Function($$WordQuizQuestionsTableAnnotationComposer a) f) {
    final $$WordQuizQuestionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.wordQuizQuestions,
            getReferencedColumn: (t) => t.qid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WordQuizQuestionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.wordQuizQuestions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> kanjiQuizQuestionsRefs<T extends Object>(
      Expression<T> Function($$KanjiQuizQuestionsTableAnnotationComposer a) f) {
    final $$KanjiQuizQuestionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.kanjiQuizQuestions,
            getReferencedColumn: (t) => t.qid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$KanjiQuizQuestionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.kanjiQuizQuestions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> grammarQuizQuestionsRefs<T extends Object>(
      Expression<T> Function($$GrammarQuizQuestionsTableAnnotationComposer a)
          f) {
    final $$GrammarQuizQuestionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.grammarQuizQuestions,
            getReferencedColumn: (t) => t.qid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GrammarQuizQuestionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.grammarQuizQuestions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$QuizsTableTableManager extends RootTableManager<
    _$Database,
    $QuizsTable,
    Quiz,
    $$QuizsTableFilterComposer,
    $$QuizsTableOrderingComposer,
    $$QuizsTableAnnotationComposer,
    $$QuizsTableCreateCompanionBuilder,
    $$QuizsTableUpdateCompanionBuilder,
    (Quiz, $$QuizsTableReferences),
    Quiz,
    PrefetchHooks Function(
        {bool wordQuizQuestionsRefs,
        bool kanjiQuizQuestionsRefs,
        bool grammarQuizQuestionsRefs})> {
  $$QuizsTableTableManager(_$Database db, $QuizsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuizsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuizsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuizsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
          }) =>
              QuizsCompanion(
            id: id,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
          }) =>
              QuizsCompanion.insert(
            id: id,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$QuizsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {wordQuizQuestionsRefs = false,
              kanjiQuizQuestionsRefs = false,
              grammarQuizQuestionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (wordQuizQuestionsRefs) db.wordQuizQuestions,
                if (kanjiQuizQuestionsRefs) db.kanjiQuizQuestions,
                if (grammarQuizQuestionsRefs) db.grammarQuizQuestions
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (wordQuizQuestionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$QuizsTableReferences
                            ._wordQuizQuestionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$QuizsTableReferences(db, table, p0)
                                .wordQuizQuestionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.qid == item.id),
                        typedResults: items),
                  if (kanjiQuizQuestionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$QuizsTableReferences
                            ._kanjiQuizQuestionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$QuizsTableReferences(db, table, p0)
                                .kanjiQuizQuestionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.qid == item.id),
                        typedResults: items),
                  if (grammarQuizQuestionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$QuizsTableReferences
                            ._grammarQuizQuestionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$QuizsTableReferences(db, table, p0)
                                .grammarQuizQuestionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.qid == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$QuizsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $QuizsTable,
    Quiz,
    $$QuizsTableFilterComposer,
    $$QuizsTableOrderingComposer,
    $$QuizsTableAnnotationComposer,
    $$QuizsTableCreateCompanionBuilder,
    $$QuizsTableUpdateCompanionBuilder,
    (Quiz, $$QuizsTableReferences),
    Quiz,
    PrefetchHooks Function(
        {bool wordQuizQuestionsRefs,
        bool kanjiQuizQuestionsRefs,
        bool grammarQuizQuestionsRefs})>;
typedef $$WordQuizQuestionsTableCreateCompanionBuilder
    = WordQuizQuestionsCompanion Function({
  Value<int> id,
  required int qid,
  required String wid,
  required String question,
  Value<String?> selectedAnswer,
});
typedef $$WordQuizQuestionsTableUpdateCompanionBuilder
    = WordQuizQuestionsCompanion Function({
  Value<int> id,
  Value<int> qid,
  Value<String> wid,
  Value<String> question,
  Value<String?> selectedAnswer,
});

final class $$WordQuizQuestionsTableReferences extends BaseReferences<
    _$Database, $WordQuizQuestionsTable, WordQuizQuestion> {
  $$WordQuizQuestionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $QuizsTable _qidTable(_$Database db) => db.quizs
      .createAlias($_aliasNameGenerator(db.wordQuizQuestions.qid, db.quizs.id));

  $$QuizsTableProcessedTableManager get qid {
    final manager = $$QuizsTableTableManager($_db, $_db.quizs)
        .filter((f) => f.id($_item.qid));
    final item = $_typedResult.readTableOrNull(_qidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WordsTable _widTable(_$Database db) => db.words.createAlias(
      $_aliasNameGenerator(db.wordQuizQuestions.wid, db.words.string));

  $$WordsTableProcessedTableManager get wid {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.wid));
    final item = $_typedResult.readTableOrNull(_widTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$WordQuizQuestionsTableFilterComposer
    extends Composer<_$Database, $WordQuizQuestionsTable> {
  $$WordQuizQuestionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get question => $composableBuilder(
      column: $table.question, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer,
      builder: (column) => ColumnFilters(column));

  $$QuizsTableFilterComposer get qid {
    final $$QuizsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableFilterComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableFilterComposer get wid {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordQuizQuestionsTableOrderingComposer
    extends Composer<_$Database, $WordQuizQuestionsTable> {
  $$WordQuizQuestionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get question => $composableBuilder(
      column: $table.question, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer,
      builder: (column) => ColumnOrderings(column));

  $$QuizsTableOrderingComposer get qid {
    final $$QuizsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableOrderingComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableOrderingComposer get wid {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordQuizQuestionsTableAnnotationComposer
    extends Composer<_$Database, $WordQuizQuestionsTable> {
  $$WordQuizQuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get question =>
      $composableBuilder(column: $table.question, builder: (column) => column);

  GeneratedColumn<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer, builder: (column) => column);

  $$QuizsTableAnnotationComposer get qid {
    final $$QuizsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableAnnotationComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WordsTableAnnotationComposer get wid {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WordQuizQuestionsTableTableManager extends RootTableManager<
    _$Database,
    $WordQuizQuestionsTable,
    WordQuizQuestion,
    $$WordQuizQuestionsTableFilterComposer,
    $$WordQuizQuestionsTableOrderingComposer,
    $$WordQuizQuestionsTableAnnotationComposer,
    $$WordQuizQuestionsTableCreateCompanionBuilder,
    $$WordQuizQuestionsTableUpdateCompanionBuilder,
    (WordQuizQuestion, $$WordQuizQuestionsTableReferences),
    WordQuizQuestion,
    PrefetchHooks Function({bool qid, bool wid})> {
  $$WordQuizQuestionsTableTableManager(
      _$Database db, $WordQuizQuestionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordQuizQuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordQuizQuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordQuizQuestionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> qid = const Value.absent(),
            Value<String> wid = const Value.absent(),
            Value<String> question = const Value.absent(),
            Value<String?> selectedAnswer = const Value.absent(),
          }) =>
              WordQuizQuestionsCompanion(
            id: id,
            qid: qid,
            wid: wid,
            question: question,
            selectedAnswer: selectedAnswer,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int qid,
            required String wid,
            required String question,
            Value<String?> selectedAnswer = const Value.absent(),
          }) =>
              WordQuizQuestionsCompanion.insert(
            id: id,
            qid: qid,
            wid: wid,
            question: question,
            selectedAnswer: selectedAnswer,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WordQuizQuestionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({qid = false, wid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (qid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.qid,
                    referencedTable:
                        $$WordQuizQuestionsTableReferences._qidTable(db),
                    referencedColumn:
                        $$WordQuizQuestionsTableReferences._qidTable(db).id,
                  ) as T;
                }
                if (wid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.wid,
                    referencedTable:
                        $$WordQuizQuestionsTableReferences._widTable(db),
                    referencedColumn:
                        $$WordQuizQuestionsTableReferences._widTable(db).string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$WordQuizQuestionsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $WordQuizQuestionsTable,
    WordQuizQuestion,
    $$WordQuizQuestionsTableFilterComposer,
    $$WordQuizQuestionsTableOrderingComposer,
    $$WordQuizQuestionsTableAnnotationComposer,
    $$WordQuizQuestionsTableCreateCompanionBuilder,
    $$WordQuizQuestionsTableUpdateCompanionBuilder,
    (WordQuizQuestion, $$WordQuizQuestionsTableReferences),
    WordQuizQuestion,
    PrefetchHooks Function({bool qid, bool wid})>;
typedef $$KanjiQuizQuestionsTableCreateCompanionBuilder
    = KanjiQuizQuestionsCompanion Function({
  Value<int> id,
  required int qid,
  required String kid,
  required String question,
  Value<String?> selectedAnswer,
});
typedef $$KanjiQuizQuestionsTableUpdateCompanionBuilder
    = KanjiQuizQuestionsCompanion Function({
  Value<int> id,
  Value<int> qid,
  Value<String> kid,
  Value<String> question,
  Value<String?> selectedAnswer,
});

final class $$KanjiQuizQuestionsTableReferences extends BaseReferences<
    _$Database, $KanjiQuizQuestionsTable, KanjiQuizQuestion> {
  $$KanjiQuizQuestionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $QuizsTable _qidTable(_$Database db) => db.quizs.createAlias(
      $_aliasNameGenerator(db.kanjiQuizQuestions.qid, db.quizs.id));

  $$QuizsTableProcessedTableManager get qid {
    final manager = $$QuizsTableTableManager($_db, $_db.quizs)
        .filter((f) => f.id($_item.qid));
    final item = $_typedResult.readTableOrNull(_qidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $KanjiTable _kidTable(_$Database db) => db.kanji.createAlias(
      $_aliasNameGenerator(db.kanjiQuizQuestions.kid, db.kanji.string));

  $$KanjiTableProcessedTableManager get kid {
    final manager = $$KanjiTableTableManager($_db, $_db.kanji)
        .filter((f) => f.string($_item.kid));
    final item = $_typedResult.readTableOrNull(_kidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$KanjiQuizQuestionsTableFilterComposer
    extends Composer<_$Database, $KanjiQuizQuestionsTable> {
  $$KanjiQuizQuestionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get question => $composableBuilder(
      column: $table.question, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer,
      builder: (column) => ColumnFilters(column));

  $$QuizsTableFilterComposer get qid {
    final $$QuizsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableFilterComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KanjiTableFilterComposer get kid {
    final $$KanjiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.kid,
        referencedTable: $db.kanji,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiTableFilterComposer(
              $db: $db,
              $table: $db.kanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KanjiQuizQuestionsTableOrderingComposer
    extends Composer<_$Database, $KanjiQuizQuestionsTable> {
  $$KanjiQuizQuestionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get question => $composableBuilder(
      column: $table.question, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer,
      builder: (column) => ColumnOrderings(column));

  $$QuizsTableOrderingComposer get qid {
    final $$QuizsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableOrderingComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KanjiTableOrderingComposer get kid {
    final $$KanjiTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.kid,
        referencedTable: $db.kanji,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiTableOrderingComposer(
              $db: $db,
              $table: $db.kanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KanjiQuizQuestionsTableAnnotationComposer
    extends Composer<_$Database, $KanjiQuizQuestionsTable> {
  $$KanjiQuizQuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get question =>
      $composableBuilder(column: $table.question, builder: (column) => column);

  GeneratedColumn<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer, builder: (column) => column);

  $$QuizsTableAnnotationComposer get qid {
    final $$QuizsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableAnnotationComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KanjiTableAnnotationComposer get kid {
    final $$KanjiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.kid,
        referencedTable: $db.kanji,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KanjiTableAnnotationComposer(
              $db: $db,
              $table: $db.kanji,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KanjiQuizQuestionsTableTableManager extends RootTableManager<
    _$Database,
    $KanjiQuizQuestionsTable,
    KanjiQuizQuestion,
    $$KanjiQuizQuestionsTableFilterComposer,
    $$KanjiQuizQuestionsTableOrderingComposer,
    $$KanjiQuizQuestionsTableAnnotationComposer,
    $$KanjiQuizQuestionsTableCreateCompanionBuilder,
    $$KanjiQuizQuestionsTableUpdateCompanionBuilder,
    (KanjiQuizQuestion, $$KanjiQuizQuestionsTableReferences),
    KanjiQuizQuestion,
    PrefetchHooks Function({bool qid, bool kid})> {
  $$KanjiQuizQuestionsTableTableManager(
      _$Database db, $KanjiQuizQuestionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KanjiQuizQuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KanjiQuizQuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KanjiQuizQuestionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> qid = const Value.absent(),
            Value<String> kid = const Value.absent(),
            Value<String> question = const Value.absent(),
            Value<String?> selectedAnswer = const Value.absent(),
          }) =>
              KanjiQuizQuestionsCompanion(
            id: id,
            qid: qid,
            kid: kid,
            question: question,
            selectedAnswer: selectedAnswer,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int qid,
            required String kid,
            required String question,
            Value<String?> selectedAnswer = const Value.absent(),
          }) =>
              KanjiQuizQuestionsCompanion.insert(
            id: id,
            qid: qid,
            kid: kid,
            question: question,
            selectedAnswer: selectedAnswer,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$KanjiQuizQuestionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({qid = false, kid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (qid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.qid,
                    referencedTable:
                        $$KanjiQuizQuestionsTableReferences._qidTable(db),
                    referencedColumn:
                        $$KanjiQuizQuestionsTableReferences._qidTable(db).id,
                  ) as T;
                }
                if (kid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.kid,
                    referencedTable:
                        $$KanjiQuizQuestionsTableReferences._kidTable(db),
                    referencedColumn: $$KanjiQuizQuestionsTableReferences
                        ._kidTable(db)
                        .string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$KanjiQuizQuestionsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $KanjiQuizQuestionsTable,
    KanjiQuizQuestion,
    $$KanjiQuizQuestionsTableFilterComposer,
    $$KanjiQuizQuestionsTableOrderingComposer,
    $$KanjiQuizQuestionsTableAnnotationComposer,
    $$KanjiQuizQuestionsTableCreateCompanionBuilder,
    $$KanjiQuizQuestionsTableUpdateCompanionBuilder,
    (KanjiQuizQuestion, $$KanjiQuizQuestionsTableReferences),
    KanjiQuizQuestion,
    PrefetchHooks Function({bool qid, bool kid})>;
typedef $$GrammarQuizQuestionsTableCreateCompanionBuilder
    = GrammarQuizQuestionsCompanion Function({
  Value<int> id,
  required int qid,
  required int gid,
  required String question,
  Value<String?> selectedAnswer,
});
typedef $$GrammarQuizQuestionsTableUpdateCompanionBuilder
    = GrammarQuizQuestionsCompanion Function({
  Value<int> id,
  Value<int> qid,
  Value<int> gid,
  Value<String> question,
  Value<String?> selectedAnswer,
});

final class $$GrammarQuizQuestionsTableReferences extends BaseReferences<
    _$Database, $GrammarQuizQuestionsTable, GrammarQuizQuestion> {
  $$GrammarQuizQuestionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $QuizsTable _qidTable(_$Database db) => db.quizs.createAlias(
      $_aliasNameGenerator(db.grammarQuizQuestions.qid, db.quizs.id));

  $$QuizsTableProcessedTableManager get qid {
    final manager = $$QuizsTableTableManager($_db, $_db.quizs)
        .filter((f) => f.id($_item.qid));
    final item = $_typedResult.readTableOrNull(_qidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $GrammarRulesTable _gidTable(_$Database db) =>
      db.grammarRules.createAlias($_aliasNameGenerator(
          db.grammarQuizQuestions.gid, db.grammarRules.id));

  $$GrammarRulesTableProcessedTableManager get gid {
    final manager = $$GrammarRulesTableTableManager($_db, $_db.grammarRules)
        .filter((f) => f.id($_item.gid));
    final item = $_typedResult.readTableOrNull(_gidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$GrammarQuizQuestionsTableFilterComposer
    extends Composer<_$Database, $GrammarQuizQuestionsTable> {
  $$GrammarQuizQuestionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get question => $composableBuilder(
      column: $table.question, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer,
      builder: (column) => ColumnFilters(column));

  $$QuizsTableFilterComposer get qid {
    final $$QuizsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableFilterComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$GrammarRulesTableFilterComposer get gid {
    final $$GrammarRulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableFilterComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarQuizQuestionsTableOrderingComposer
    extends Composer<_$Database, $GrammarQuizQuestionsTable> {
  $$GrammarQuizQuestionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get question => $composableBuilder(
      column: $table.question, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer,
      builder: (column) => ColumnOrderings(column));

  $$QuizsTableOrderingComposer get qid {
    final $$QuizsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableOrderingComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$GrammarRulesTableOrderingComposer get gid {
    final $$GrammarRulesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableOrderingComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarQuizQuestionsTableAnnotationComposer
    extends Composer<_$Database, $GrammarQuizQuestionsTable> {
  $$GrammarQuizQuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get question =>
      $composableBuilder(column: $table.question, builder: (column) => column);

  GeneratedColumn<String> get selectedAnswer => $composableBuilder(
      column: $table.selectedAnswer, builder: (column) => column);

  $$QuizsTableAnnotationComposer get qid {
    final $$QuizsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.qid,
        referencedTable: $db.quizs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$QuizsTableAnnotationComposer(
              $db: $db,
              $table: $db.quizs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$GrammarRulesTableAnnotationComposer get gid {
    final $$GrammarRulesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.gid,
        referencedTable: $db.grammarRules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarRulesTableAnnotationComposer(
              $db: $db,
              $table: $db.grammarRules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarQuizQuestionsTableTableManager extends RootTableManager<
    _$Database,
    $GrammarQuizQuestionsTable,
    GrammarQuizQuestion,
    $$GrammarQuizQuestionsTableFilterComposer,
    $$GrammarQuizQuestionsTableOrderingComposer,
    $$GrammarQuizQuestionsTableAnnotationComposer,
    $$GrammarQuizQuestionsTableCreateCompanionBuilder,
    $$GrammarQuizQuestionsTableUpdateCompanionBuilder,
    (GrammarQuizQuestion, $$GrammarQuizQuestionsTableReferences),
    GrammarQuizQuestion,
    PrefetchHooks Function({bool qid, bool gid})> {
  $$GrammarQuizQuestionsTableTableManager(
      _$Database db, $GrammarQuizQuestionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarQuizQuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarQuizQuestionsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarQuizQuestionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> qid = const Value.absent(),
            Value<int> gid = const Value.absent(),
            Value<String> question = const Value.absent(),
            Value<String?> selectedAnswer = const Value.absent(),
          }) =>
              GrammarQuizQuestionsCompanion(
            id: id,
            qid: qid,
            gid: gid,
            question: question,
            selectedAnswer: selectedAnswer,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int qid,
            required int gid,
            required String question,
            Value<String?> selectedAnswer = const Value.absent(),
          }) =>
              GrammarQuizQuestionsCompanion.insert(
            id: id,
            qid: qid,
            gid: gid,
            question: question,
            selectedAnswer: selectedAnswer,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$GrammarQuizQuestionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({qid = false, gid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (qid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.qid,
                    referencedTable:
                        $$GrammarQuizQuestionsTableReferences._qidTable(db),
                    referencedColumn:
                        $$GrammarQuizQuestionsTableReferences._qidTable(db).id,
                  ) as T;
                }
                if (gid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.gid,
                    referencedTable:
                        $$GrammarQuizQuestionsTableReferences._gidTable(db),
                    referencedColumn:
                        $$GrammarQuizQuestionsTableReferences._gidTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$GrammarQuizQuestionsTableProcessedTableManager
    = ProcessedTableManager<
        _$Database,
        $GrammarQuizQuestionsTable,
        GrammarQuizQuestion,
        $$GrammarQuizQuestionsTableFilterComposer,
        $$GrammarQuizQuestionsTableOrderingComposer,
        $$GrammarQuizQuestionsTableAnnotationComposer,
        $$GrammarQuizQuestionsTableCreateCompanionBuilder,
        $$GrammarQuizQuestionsTableUpdateCompanionBuilder,
        (GrammarQuizQuestion, $$GrammarQuizQuestionsTableReferences),
        GrammarQuizQuestion,
        PrefetchHooks Function({bool qid, bool gid})>;
typedef $$FlashCardsTableCreateCompanionBuilder = FlashCardsCompanion Function({
  Value<int> id,
  required String wid,
  required int state,
  required double interval,
  required double ef,
  Value<DateTime?> dueDate,
});
typedef $$FlashCardsTableUpdateCompanionBuilder = FlashCardsCompanion Function({
  Value<int> id,
  Value<String> wid,
  Value<int> state,
  Value<double> interval,
  Value<double> ef,
  Value<DateTime?> dueDate,
});

final class $$FlashCardsTableReferences
    extends BaseReferences<_$Database, $FlashCardsTable, FlashCard> {
  $$FlashCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WordsTable _widTable(_$Database db) => db.words
      .createAlias($_aliasNameGenerator(db.flashCards.wid, db.words.string));

  $$WordsTableProcessedTableManager get wid {
    final manager = $$WordsTableTableManager($_db, $_db.words)
        .filter((f) => f.string($_item.wid));
    final item = $_typedResult.readTableOrNull(_widTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FlashCardsTableFilterComposer
    extends Composer<_$Database, $FlashCardsTable> {
  $$FlashCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get interval => $composableBuilder(
      column: $table.interval, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ef => $composableBuilder(
      column: $table.ef, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  $$WordsTableFilterComposer get wid {
    final $$WordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableFilterComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FlashCardsTableOrderingComposer
    extends Composer<_$Database, $FlashCardsTable> {
  $$FlashCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get interval => $composableBuilder(
      column: $table.interval, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ef => $composableBuilder(
      column: $table.ef, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  $$WordsTableOrderingComposer get wid {
    final $$WordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableOrderingComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FlashCardsTableAnnotationComposer
    extends Composer<_$Database, $FlashCardsTable> {
  $$FlashCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<double> get interval =>
      $composableBuilder(column: $table.interval, builder: (column) => column);

  GeneratedColumn<double> get ef =>
      $composableBuilder(column: $table.ef, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  $$WordsTableAnnotationComposer get wid {
    final $$WordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.wid,
        referencedTable: $db.words,
        getReferencedColumn: (t) => t.string,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WordsTableAnnotationComposer(
              $db: $db,
              $table: $db.words,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FlashCardsTableTableManager extends RootTableManager<
    _$Database,
    $FlashCardsTable,
    FlashCard,
    $$FlashCardsTableFilterComposer,
    $$FlashCardsTableOrderingComposer,
    $$FlashCardsTableAnnotationComposer,
    $$FlashCardsTableCreateCompanionBuilder,
    $$FlashCardsTableUpdateCompanionBuilder,
    (FlashCard, $$FlashCardsTableReferences),
    FlashCard,
    PrefetchHooks Function({bool wid})> {
  $$FlashCardsTableTableManager(_$Database db, $FlashCardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlashCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlashCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlashCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> wid = const Value.absent(),
            Value<int> state = const Value.absent(),
            Value<double> interval = const Value.absent(),
            Value<double> ef = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
          }) =>
              FlashCardsCompanion(
            id: id,
            wid: wid,
            state: state,
            interval: interval,
            ef: ef,
            dueDate: dueDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String wid,
            required int state,
            required double interval,
            required double ef,
            Value<DateTime?> dueDate = const Value.absent(),
          }) =>
              FlashCardsCompanion.insert(
            id: id,
            wid: wid,
            state: state,
            interval: interval,
            ef: ef,
            dueDate: dueDate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FlashCardsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({wid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (wid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.wid,
                    referencedTable: $$FlashCardsTableReferences._widTable(db),
                    referencedColumn:
                        $$FlashCardsTableReferences._widTable(db).string,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FlashCardsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $FlashCardsTable,
    FlashCard,
    $$FlashCardsTableFilterComposer,
    $$FlashCardsTableOrderingComposer,
    $$FlashCardsTableAnnotationComposer,
    $$FlashCardsTableCreateCompanionBuilder,
    $$FlashCardsTableUpdateCompanionBuilder,
    (FlashCard, $$FlashCardsTableReferences),
    FlashCard,
    PrefetchHooks Function({bool wid})>;
typedef $$FlashCardDayLogsTableCreateCompanionBuilder
    = FlashCardDayLogsCompanion Function({
  required DateTime day,
  required bool completed,
  Value<int> rowid,
});
typedef $$FlashCardDayLogsTableUpdateCompanionBuilder
    = FlashCardDayLogsCompanion Function({
  Value<DateTime> day,
  Value<bool> completed,
  Value<int> rowid,
});

class $$FlashCardDayLogsTableFilterComposer
    extends Composer<_$Database, $FlashCardDayLogsTable> {
  $$FlashCardDayLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnFilters(column));
}

class $$FlashCardDayLogsTableOrderingComposer
    extends Composer<_$Database, $FlashCardDayLogsTable> {
  $$FlashCardDayLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnOrderings(column));
}

class $$FlashCardDayLogsTableAnnotationComposer
    extends Composer<_$Database, $FlashCardDayLogsTable> {
  $$FlashCardDayLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$FlashCardDayLogsTableTableManager extends RootTableManager<
    _$Database,
    $FlashCardDayLogsTable,
    FlashCardDayLog,
    $$FlashCardDayLogsTableFilterComposer,
    $$FlashCardDayLogsTableOrderingComposer,
    $$FlashCardDayLogsTableAnnotationComposer,
    $$FlashCardDayLogsTableCreateCompanionBuilder,
    $$FlashCardDayLogsTableUpdateCompanionBuilder,
    (
      FlashCardDayLog,
      BaseReferences<_$Database, $FlashCardDayLogsTable, FlashCardDayLog>
    ),
    FlashCardDayLog,
    PrefetchHooks Function()> {
  $$FlashCardDayLogsTableTableManager(
      _$Database db, $FlashCardDayLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlashCardDayLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlashCardDayLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlashCardDayLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<DateTime> day = const Value.absent(),
            Value<bool> completed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FlashCardDayLogsCompanion(
            day: day,
            completed: completed,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required DateTime day,
            required bool completed,
            Value<int> rowid = const Value.absent(),
          }) =>
              FlashCardDayLogsCompanion.insert(
            day: day,
            completed: completed,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FlashCardDayLogsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $FlashCardDayLogsTable,
    FlashCardDayLog,
    $$FlashCardDayLogsTableFilterComposer,
    $$FlashCardDayLogsTableOrderingComposer,
    $$FlashCardDayLogsTableAnnotationComposer,
    $$FlashCardDayLogsTableCreateCompanionBuilder,
    $$FlashCardDayLogsTableUpdateCompanionBuilder,
    (
      FlashCardDayLog,
      BaseReferences<_$Database, $FlashCardDayLogsTable, FlashCardDayLog>
    ),
    FlashCardDayLog,
    PrefetchHooks Function()>;

class $DatabaseManager {
  final _$Database _db;
  $DatabaseManager(this._db);
  $$SubtitlesTableTableManager get subtitles =>
      $$SubtitlesTableTableManager(_db, _db.subtitles);
  $$LinesTableTableManager get lines =>
      $$LinesTableTableManager(_db, _db.lines);
  $$WordsTableTableManager get words =>
      $$WordsTableTableManager(_db, _db.words);
  $$KanjiTableTableManager get kanji =>
      $$KanjiTableTableManager(_db, _db.kanji);
  $$NestedWordsTableTableManager get nestedWords =>
      $$NestedWordsTableTableManager(_db, _db.nestedWords);
  $$LineWordsTableTableManager get lineWords =>
      $$LineWordsTableTableManager(_db, _db.lineWords);
  $$WordKanjiTableTableManager get wordKanji =>
      $$WordKanjiTableTableManager(_db, _db.wordKanji);
  $$GrammarRulesTableTableManager get grammarRules =>
      $$GrammarRulesTableTableManager(_db, _db.grammarRules);
  $$GrammarRuleWordsTableTableManager get grammarRuleWords =>
      $$GrammarRuleWordsTableTableManager(_db, _db.grammarRuleWords);
  $$WordGrammarModificationsTableTableManager get wordGrammarModifications =>
      $$WordGrammarModificationsTableTableManager(
          _db, _db.wordGrammarModifications);
  $$QuizsTableTableManager get quizs =>
      $$QuizsTableTableManager(_db, _db.quizs);
  $$WordQuizQuestionsTableTableManager get wordQuizQuestions =>
      $$WordQuizQuestionsTableTableManager(_db, _db.wordQuizQuestions);
  $$KanjiQuizQuestionsTableTableManager get kanjiQuizQuestions =>
      $$KanjiQuizQuestionsTableTableManager(_db, _db.kanjiQuizQuestions);
  $$GrammarQuizQuestionsTableTableManager get grammarQuizQuestions =>
      $$GrammarQuizQuestionsTableTableManager(_db, _db.grammarQuizQuestions);
  $$FlashCardsTableTableManager get flashCards =>
      $$FlashCardsTableTableManager(_db, _db.flashCards);
  $$FlashCardDayLogsTableTableManager get flashCardDayLogs =>
      $$FlashCardDayLogsTableTableManager(_db, _db.flashCardDayLogs);
}
