// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UniversitiesTable extends Universities
    with TableInfo<$UniversitiesTable, University> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UniversitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _websiteMeta = const VerificationMeta(
    'website',
  );
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
    'website',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _admissionGuideIdMeta = const VerificationMeta(
    'admissionGuideId',
  );
  @override
  late final GeneratedColumn<String> admissionGuideId = GeneratedColumn<String>(
    'admission_guide_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    website,
    address,
    description,
    admissionGuideId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'universities';
  @override
  VerificationContext validateIntegrity(
    Insertable<University> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('website')) {
      context.handle(
        _websiteMeta,
        website.isAcceptableOrUnknown(data['website']!, _websiteMeta),
      );
    } else if (isInserting) {
      context.missing(_websiteMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('admission_guide_id')) {
      context.handle(
        _admissionGuideIdMeta,
        admissionGuideId.isAcceptableOrUnknown(
          data['admission_guide_id']!,
          _admissionGuideIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  University map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return University(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      website: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      admissionGuideId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}admission_guide_id'],
      ),
    );
  }

  @override
  $UniversitiesTable createAlias(String alias) {
    return $UniversitiesTable(attachedDatabase, alias);
  }
}

class University extends DataClass implements Insertable<University> {
  final String id;
  final String name;
  final String website;
  final String address;
  final String description;
  final String? admissionGuideId;
  const University({
    required this.id,
    required this.name,
    required this.website,
    required this.address,
    required this.description,
    this.admissionGuideId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['website'] = Variable<String>(website);
    map['address'] = Variable<String>(address);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || admissionGuideId != null) {
      map['admission_guide_id'] = Variable<String>(admissionGuideId);
    }
    return map;
  }

  UniversitiesCompanion toCompanion(bool nullToAbsent) {
    return UniversitiesCompanion(
      id: Value(id),
      name: Value(name),
      website: Value(website),
      address: Value(address),
      description: Value(description),
      admissionGuideId: admissionGuideId == null && nullToAbsent
          ? const Value.absent()
          : Value(admissionGuideId),
    );
  }

  factory University.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return University(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      website: serializer.fromJson<String>(json['website']),
      address: serializer.fromJson<String>(json['address']),
      description: serializer.fromJson<String>(json['description']),
      admissionGuideId: serializer.fromJson<String?>(json['admissionGuideId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'website': serializer.toJson<String>(website),
      'address': serializer.toJson<String>(address),
      'description': serializer.toJson<String>(description),
      'admissionGuideId': serializer.toJson<String?>(admissionGuideId),
    };
  }

  University copyWith({
    String? id,
    String? name,
    String? website,
    String? address,
    String? description,
    Value<String?> admissionGuideId = const Value.absent(),
  }) => University(
    id: id ?? this.id,
    name: name ?? this.name,
    website: website ?? this.website,
    address: address ?? this.address,
    description: description ?? this.description,
    admissionGuideId: admissionGuideId.present
        ? admissionGuideId.value
        : this.admissionGuideId,
  );
  University copyWithCompanion(UniversitiesCompanion data) {
    return University(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      website: data.website.present ? data.website.value : this.website,
      address: data.address.present ? data.address.value : this.address,
      description: data.description.present
          ? data.description.value
          : this.description,
      admissionGuideId: data.admissionGuideId.present
          ? data.admissionGuideId.value
          : this.admissionGuideId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('University(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('website: $website, ')
          ..write('address: $address, ')
          ..write('description: $description, ')
          ..write('admissionGuideId: $admissionGuideId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, website, address, description, admissionGuideId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is University &&
          other.id == this.id &&
          other.name == this.name &&
          other.website == this.website &&
          other.address == this.address &&
          other.description == this.description &&
          other.admissionGuideId == this.admissionGuideId);
}

class UniversitiesCompanion extends UpdateCompanion<University> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> website;
  final Value<String> address;
  final Value<String> description;
  final Value<String?> admissionGuideId;
  final Value<int> rowid;
  const UniversitiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.website = const Value.absent(),
    this.address = const Value.absent(),
    this.description = const Value.absent(),
    this.admissionGuideId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UniversitiesCompanion.insert({
    required String id,
    required String name,
    required String website,
    required String address,
    required String description,
    this.admissionGuideId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       website = Value(website),
       address = Value(address),
       description = Value(description);
  static Insertable<University> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? website,
    Expression<String>? address,
    Expression<String>? description,
    Expression<String>? admissionGuideId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (website != null) 'website': website,
      if (address != null) 'address': address,
      if (description != null) 'description': description,
      if (admissionGuideId != null) 'admission_guide_id': admissionGuideId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UniversitiesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? website,
    Value<String>? address,
    Value<String>? description,
    Value<String?>? admissionGuideId,
    Value<int>? rowid,
  }) {
    return UniversitiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      website: website ?? this.website,
      address: address ?? this.address,
      description: description ?? this.description,
      admissionGuideId: admissionGuideId ?? this.admissionGuideId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (admissionGuideId.present) {
      map['admission_guide_id'] = Variable<String>(admissionGuideId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UniversitiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('website: $website, ')
          ..write('address: $address, ')
          ..write('description: $description, ')
          ..write('admissionGuideId: $admissionGuideId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FacultiesTable extends Faculties
    with TableInfo<$FacultiesTable, Faculty> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FacultiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _universityIdMeta = const VerificationMeta(
    'universityId',
  );
  @override
  late final GeneratedColumn<String> universityId = GeneratedColumn<String>(
    'university_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES universities (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, universityId, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'faculties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Faculty> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('university_id')) {
      context.handle(
        _universityIdMeta,
        universityId.isAcceptableOrUnknown(
          data['university_id']!,
          _universityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_universityIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Faculty map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Faculty(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      universityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}university_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $FacultiesTable createAlias(String alias) {
    return $FacultiesTable(attachedDatabase, alias);
  }
}

class Faculty extends DataClass implements Insertable<Faculty> {
  final String id;
  final String universityId;
  final String name;
  const Faculty({
    required this.id,
    required this.universityId,
    required this.name,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['university_id'] = Variable<String>(universityId);
    map['name'] = Variable<String>(name);
    return map;
  }

  FacultiesCompanion toCompanion(bool nullToAbsent) {
    return FacultiesCompanion(
      id: Value(id),
      universityId: Value(universityId),
      name: Value(name),
    );
  }

  factory Faculty.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Faculty(
      id: serializer.fromJson<String>(json['id']),
      universityId: serializer.fromJson<String>(json['universityId']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'universityId': serializer.toJson<String>(universityId),
      'name': serializer.toJson<String>(name),
    };
  }

  Faculty copyWith({String? id, String? universityId, String? name}) => Faculty(
    id: id ?? this.id,
    universityId: universityId ?? this.universityId,
    name: name ?? this.name,
  );
  Faculty copyWithCompanion(FacultiesCompanion data) {
    return Faculty(
      id: data.id.present ? data.id.value : this.id,
      universityId: data.universityId.present
          ? data.universityId.value
          : this.universityId,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Faculty(')
          ..write('id: $id, ')
          ..write('universityId: $universityId, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, universityId, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Faculty &&
          other.id == this.id &&
          other.universityId == this.universityId &&
          other.name == this.name);
}

class FacultiesCompanion extends UpdateCompanion<Faculty> {
  final Value<String> id;
  final Value<String> universityId;
  final Value<String> name;
  final Value<int> rowid;
  const FacultiesCompanion({
    this.id = const Value.absent(),
    this.universityId = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FacultiesCompanion.insert({
    required String id,
    required String universityId,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       universityId = Value(universityId),
       name = Value(name);
  static Insertable<Faculty> custom({
    Expression<String>? id,
    Expression<String>? universityId,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (universityId != null) 'university_id': universityId,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FacultiesCompanion copyWith({
    Value<String>? id,
    Value<String>? universityId,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return FacultiesCompanion(
      id: id ?? this.id,
      universityId: universityId ?? this.universityId,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (universityId.present) {
      map['university_id'] = Variable<String>(universityId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FacultiesCompanion(')
          ..write('id: $id, ')
          ..write('universityId: $universityId, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgramsTable extends Programs with TableInfo<$ProgramsTable, Program> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _universityIdMeta = const VerificationMeta(
    'universityId',
  );
  @override
  late final GeneratedColumn<String> universityId = GeneratedColumn<String>(
    'university_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES universities (id)',
    ),
  );
  static const VerificationMeta _facultyIdMeta = const VerificationMeta(
    'facultyId',
  );
  @override
  late final GeneratedColumn<String> facultyId = GeneratedColumn<String>(
    'faculty_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES faculties (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _websiteMeta = const VerificationMeta(
    'website',
  );
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
    'website',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<String> duration = GeneratedColumn<String>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tuitionMeta = const VerificationMeta(
    'tuition',
  );
  @override
  late final GeneratedColumn<String> tuition = GeneratedColumn<String>(
    'tuition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  admissionRequirements = GeneratedColumn<String>(
    'admission_requirements',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ProgramsTable.$converteradmissionRequirements);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  admissionSteps = GeneratedColumn<String>(
    'admission_steps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ProgramsTable.$converteradmissionSteps);
  static const VerificationMeta _applicationLinkMeta = const VerificationMeta(
    'applicationLink',
  );
  @override
  late final GeneratedColumn<String> applicationLink = GeneratedColumn<String>(
    'application_link',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> positives =
      GeneratedColumn<String>(
        'positives',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ProgramsTable.$converterpositives);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> negatives =
      GeneratedColumn<String>(
        'negatives',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ProgramsTable.$converternegatives);
  static const VerificationMeta _riasecMeta = const VerificationMeta('riasec');
  @override
  late final GeneratedColumn<String> riasec = GeneratedColumn<String>(
    'riasec',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    universityId,
    facultyId,
    name,
    website,
    description,
    language,
    duration,
    form,
    tuition,
    admissionRequirements,
    admissionSteps,
    applicationLink,
    positives,
    negatives,
    riasec,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Program> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('university_id')) {
      context.handle(
        _universityIdMeta,
        universityId.isAcceptableOrUnknown(
          data['university_id']!,
          _universityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_universityIdMeta);
    }
    if (data.containsKey('faculty_id')) {
      context.handle(
        _facultyIdMeta,
        facultyId.isAcceptableOrUnknown(data['faculty_id']!, _facultyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facultyIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('website')) {
      context.handle(
        _websiteMeta,
        website.isAcceptableOrUnknown(data['website']!, _websiteMeta),
      );
    } else if (isInserting) {
      context.missing(_websiteMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('tuition')) {
      context.handle(
        _tuitionMeta,
        tuition.isAcceptableOrUnknown(data['tuition']!, _tuitionMeta),
      );
    }
    if (data.containsKey('application_link')) {
      context.handle(
        _applicationLinkMeta,
        applicationLink.isAcceptableOrUnknown(
          data['application_link']!,
          _applicationLinkMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationLinkMeta);
    }
    if (data.containsKey('riasec')) {
      context.handle(
        _riasecMeta,
        riasec.isAcceptableOrUnknown(data['riasec']!, _riasecMeta),
      );
    } else if (isInserting) {
      context.missing(_riasecMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Program map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Program(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      universityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}university_id'],
      )!,
      facultyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}faculty_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      website: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}duration'],
      )!,
      form: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      tuition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tuition'],
      ),
      admissionRequirements: $ProgramsTable.$converteradmissionRequirements
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}admission_requirements'],
            )!,
          ),
      admissionSteps: $ProgramsTable.$converteradmissionSteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}admission_steps'],
        )!,
      ),
      applicationLink: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}application_link'],
      )!,
      positives: $ProgramsTable.$converterpositives.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}positives'],
        )!,
      ),
      negatives: $ProgramsTable.$converternegatives.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}negatives'],
        )!,
      ),
      riasec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}riasec'],
      )!,
    );
  }

  @override
  $ProgramsTable createAlias(String alias) {
    return $ProgramsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converteradmissionRequirements =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converteradmissionSteps =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converterpositives =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converternegatives =
      const StringListConverter();
}

class Program extends DataClass implements Insertable<Program> {
  final String id;
  final String universityId;
  final String facultyId;
  final String name;
  final String website;
  final String description;
  final String language;
  final String duration;
  final String form;
  final String? tuition;
  final List<String> admissionRequirements;
  final List<String> admissionSteps;
  final String applicationLink;
  final List<String> positives;
  final List<String> negatives;
  final String riasec;
  const Program({
    required this.id,
    required this.universityId,
    required this.facultyId,
    required this.name,
    required this.website,
    required this.description,
    required this.language,
    required this.duration,
    required this.form,
    this.tuition,
    required this.admissionRequirements,
    required this.admissionSteps,
    required this.applicationLink,
    required this.positives,
    required this.negatives,
    required this.riasec,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['university_id'] = Variable<String>(universityId);
    map['faculty_id'] = Variable<String>(facultyId);
    map['name'] = Variable<String>(name);
    map['website'] = Variable<String>(website);
    map['description'] = Variable<String>(description);
    map['language'] = Variable<String>(language);
    map['duration'] = Variable<String>(duration);
    map['form'] = Variable<String>(form);
    if (!nullToAbsent || tuition != null) {
      map['tuition'] = Variable<String>(tuition);
    }
    {
      map['admission_requirements'] = Variable<String>(
        $ProgramsTable.$converteradmissionRequirements.toSql(
          admissionRequirements,
        ),
      );
    }
    {
      map['admission_steps'] = Variable<String>(
        $ProgramsTable.$converteradmissionSteps.toSql(admissionSteps),
      );
    }
    map['application_link'] = Variable<String>(applicationLink);
    {
      map['positives'] = Variable<String>(
        $ProgramsTable.$converterpositives.toSql(positives),
      );
    }
    {
      map['negatives'] = Variable<String>(
        $ProgramsTable.$converternegatives.toSql(negatives),
      );
    }
    map['riasec'] = Variable<String>(riasec);
    return map;
  }

  ProgramsCompanion toCompanion(bool nullToAbsent) {
    return ProgramsCompanion(
      id: Value(id),
      universityId: Value(universityId),
      facultyId: Value(facultyId),
      name: Value(name),
      website: Value(website),
      description: Value(description),
      language: Value(language),
      duration: Value(duration),
      form: Value(form),
      tuition: tuition == null && nullToAbsent
          ? const Value.absent()
          : Value(tuition),
      admissionRequirements: Value(admissionRequirements),
      admissionSteps: Value(admissionSteps),
      applicationLink: Value(applicationLink),
      positives: Value(positives),
      negatives: Value(negatives),
      riasec: Value(riasec),
    );
  }

  factory Program.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Program(
      id: serializer.fromJson<String>(json['id']),
      universityId: serializer.fromJson<String>(json['universityId']),
      facultyId: serializer.fromJson<String>(json['facultyId']),
      name: serializer.fromJson<String>(json['name']),
      website: serializer.fromJson<String>(json['website']),
      description: serializer.fromJson<String>(json['description']),
      language: serializer.fromJson<String>(json['language']),
      duration: serializer.fromJson<String>(json['duration']),
      form: serializer.fromJson<String>(json['form']),
      tuition: serializer.fromJson<String?>(json['tuition']),
      admissionRequirements: serializer.fromJson<List<String>>(
        json['admissionRequirements'],
      ),
      admissionSteps: serializer.fromJson<List<String>>(json['admissionSteps']),
      applicationLink: serializer.fromJson<String>(json['applicationLink']),
      positives: serializer.fromJson<List<String>>(json['positives']),
      negatives: serializer.fromJson<List<String>>(json['negatives']),
      riasec: serializer.fromJson<String>(json['riasec']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'universityId': serializer.toJson<String>(universityId),
      'facultyId': serializer.toJson<String>(facultyId),
      'name': serializer.toJson<String>(name),
      'website': serializer.toJson<String>(website),
      'description': serializer.toJson<String>(description),
      'language': serializer.toJson<String>(language),
      'duration': serializer.toJson<String>(duration),
      'form': serializer.toJson<String>(form),
      'tuition': serializer.toJson<String?>(tuition),
      'admissionRequirements': serializer.toJson<List<String>>(
        admissionRequirements,
      ),
      'admissionSteps': serializer.toJson<List<String>>(admissionSteps),
      'applicationLink': serializer.toJson<String>(applicationLink),
      'positives': serializer.toJson<List<String>>(positives),
      'negatives': serializer.toJson<List<String>>(negatives),
      'riasec': serializer.toJson<String>(riasec),
    };
  }

  Program copyWith({
    String? id,
    String? universityId,
    String? facultyId,
    String? name,
    String? website,
    String? description,
    String? language,
    String? duration,
    String? form,
    Value<String?> tuition = const Value.absent(),
    List<String>? admissionRequirements,
    List<String>? admissionSteps,
    String? applicationLink,
    List<String>? positives,
    List<String>? negatives,
    String? riasec,
  }) => Program(
    id: id ?? this.id,
    universityId: universityId ?? this.universityId,
    facultyId: facultyId ?? this.facultyId,
    name: name ?? this.name,
    website: website ?? this.website,
    description: description ?? this.description,
    language: language ?? this.language,
    duration: duration ?? this.duration,
    form: form ?? this.form,
    tuition: tuition.present ? tuition.value : this.tuition,
    admissionRequirements: admissionRequirements ?? this.admissionRequirements,
    admissionSteps: admissionSteps ?? this.admissionSteps,
    applicationLink: applicationLink ?? this.applicationLink,
    positives: positives ?? this.positives,
    negatives: negatives ?? this.negatives,
    riasec: riasec ?? this.riasec,
  );
  Program copyWithCompanion(ProgramsCompanion data) {
    return Program(
      id: data.id.present ? data.id.value : this.id,
      universityId: data.universityId.present
          ? data.universityId.value
          : this.universityId,
      facultyId: data.facultyId.present ? data.facultyId.value : this.facultyId,
      name: data.name.present ? data.name.value : this.name,
      website: data.website.present ? data.website.value : this.website,
      description: data.description.present
          ? data.description.value
          : this.description,
      language: data.language.present ? data.language.value : this.language,
      duration: data.duration.present ? data.duration.value : this.duration,
      form: data.form.present ? data.form.value : this.form,
      tuition: data.tuition.present ? data.tuition.value : this.tuition,
      admissionRequirements: data.admissionRequirements.present
          ? data.admissionRequirements.value
          : this.admissionRequirements,
      admissionSteps: data.admissionSteps.present
          ? data.admissionSteps.value
          : this.admissionSteps,
      applicationLink: data.applicationLink.present
          ? data.applicationLink.value
          : this.applicationLink,
      positives: data.positives.present ? data.positives.value : this.positives,
      negatives: data.negatives.present ? data.negatives.value : this.negatives,
      riasec: data.riasec.present ? data.riasec.value : this.riasec,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Program(')
          ..write('id: $id, ')
          ..write('universityId: $universityId, ')
          ..write('facultyId: $facultyId, ')
          ..write('name: $name, ')
          ..write('website: $website, ')
          ..write('description: $description, ')
          ..write('language: $language, ')
          ..write('duration: $duration, ')
          ..write('form: $form, ')
          ..write('tuition: $tuition, ')
          ..write('admissionRequirements: $admissionRequirements, ')
          ..write('admissionSteps: $admissionSteps, ')
          ..write('applicationLink: $applicationLink, ')
          ..write('positives: $positives, ')
          ..write('negatives: $negatives, ')
          ..write('riasec: $riasec')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    universityId,
    facultyId,
    name,
    website,
    description,
    language,
    duration,
    form,
    tuition,
    admissionRequirements,
    admissionSteps,
    applicationLink,
    positives,
    negatives,
    riasec,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Program &&
          other.id == this.id &&
          other.universityId == this.universityId &&
          other.facultyId == this.facultyId &&
          other.name == this.name &&
          other.website == this.website &&
          other.description == this.description &&
          other.language == this.language &&
          other.duration == this.duration &&
          other.form == this.form &&
          other.tuition == this.tuition &&
          other.admissionRequirements == this.admissionRequirements &&
          other.admissionSteps == this.admissionSteps &&
          other.applicationLink == this.applicationLink &&
          other.positives == this.positives &&
          other.negatives == this.negatives &&
          other.riasec == this.riasec);
}

class ProgramsCompanion extends UpdateCompanion<Program> {
  final Value<String> id;
  final Value<String> universityId;
  final Value<String> facultyId;
  final Value<String> name;
  final Value<String> website;
  final Value<String> description;
  final Value<String> language;
  final Value<String> duration;
  final Value<String> form;
  final Value<String?> tuition;
  final Value<List<String>> admissionRequirements;
  final Value<List<String>> admissionSteps;
  final Value<String> applicationLink;
  final Value<List<String>> positives;
  final Value<List<String>> negatives;
  final Value<String> riasec;
  final Value<int> rowid;
  const ProgramsCompanion({
    this.id = const Value.absent(),
    this.universityId = const Value.absent(),
    this.facultyId = const Value.absent(),
    this.name = const Value.absent(),
    this.website = const Value.absent(),
    this.description = const Value.absent(),
    this.language = const Value.absent(),
    this.duration = const Value.absent(),
    this.form = const Value.absent(),
    this.tuition = const Value.absent(),
    this.admissionRequirements = const Value.absent(),
    this.admissionSteps = const Value.absent(),
    this.applicationLink = const Value.absent(),
    this.positives = const Value.absent(),
    this.negatives = const Value.absent(),
    this.riasec = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgramsCompanion.insert({
    required String id,
    required String universityId,
    required String facultyId,
    required String name,
    required String website,
    required String description,
    required String language,
    required String duration,
    required String form,
    this.tuition = const Value.absent(),
    required List<String> admissionRequirements,
    required List<String> admissionSteps,
    required String applicationLink,
    required List<String> positives,
    required List<String> negatives,
    required String riasec,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       universityId = Value(universityId),
       facultyId = Value(facultyId),
       name = Value(name),
       website = Value(website),
       description = Value(description),
       language = Value(language),
       duration = Value(duration),
       form = Value(form),
       admissionRequirements = Value(admissionRequirements),
       admissionSteps = Value(admissionSteps),
       applicationLink = Value(applicationLink),
       positives = Value(positives),
       negatives = Value(negatives),
       riasec = Value(riasec);
  static Insertable<Program> custom({
    Expression<String>? id,
    Expression<String>? universityId,
    Expression<String>? facultyId,
    Expression<String>? name,
    Expression<String>? website,
    Expression<String>? description,
    Expression<String>? language,
    Expression<String>? duration,
    Expression<String>? form,
    Expression<String>? tuition,
    Expression<String>? admissionRequirements,
    Expression<String>? admissionSteps,
    Expression<String>? applicationLink,
    Expression<String>? positives,
    Expression<String>? negatives,
    Expression<String>? riasec,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (universityId != null) 'university_id': universityId,
      if (facultyId != null) 'faculty_id': facultyId,
      if (name != null) 'name': name,
      if (website != null) 'website': website,
      if (description != null) 'description': description,
      if (language != null) 'language': language,
      if (duration != null) 'duration': duration,
      if (form != null) 'form': form,
      if (tuition != null) 'tuition': tuition,
      if (admissionRequirements != null)
        'admission_requirements': admissionRequirements,
      if (admissionSteps != null) 'admission_steps': admissionSteps,
      if (applicationLink != null) 'application_link': applicationLink,
      if (positives != null) 'positives': positives,
      if (negatives != null) 'negatives': negatives,
      if (riasec != null) 'riasec': riasec,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgramsCompanion copyWith({
    Value<String>? id,
    Value<String>? universityId,
    Value<String>? facultyId,
    Value<String>? name,
    Value<String>? website,
    Value<String>? description,
    Value<String>? language,
    Value<String>? duration,
    Value<String>? form,
    Value<String?>? tuition,
    Value<List<String>>? admissionRequirements,
    Value<List<String>>? admissionSteps,
    Value<String>? applicationLink,
    Value<List<String>>? positives,
    Value<List<String>>? negatives,
    Value<String>? riasec,
    Value<int>? rowid,
  }) {
    return ProgramsCompanion(
      id: id ?? this.id,
      universityId: universityId ?? this.universityId,
      facultyId: facultyId ?? this.facultyId,
      name: name ?? this.name,
      website: website ?? this.website,
      description: description ?? this.description,
      language: language ?? this.language,
      duration: duration ?? this.duration,
      form: form ?? this.form,
      tuition: tuition ?? this.tuition,
      admissionRequirements:
          admissionRequirements ?? this.admissionRequirements,
      admissionSteps: admissionSteps ?? this.admissionSteps,
      applicationLink: applicationLink ?? this.applicationLink,
      positives: positives ?? this.positives,
      negatives: negatives ?? this.negatives,
      riasec: riasec ?? this.riasec,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (universityId.present) {
      map['university_id'] = Variable<String>(universityId.value);
    }
    if (facultyId.present) {
      map['faculty_id'] = Variable<String>(facultyId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (duration.present) {
      map['duration'] = Variable<String>(duration.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (tuition.present) {
      map['tuition'] = Variable<String>(tuition.value);
    }
    if (admissionRequirements.present) {
      map['admission_requirements'] = Variable<String>(
        $ProgramsTable.$converteradmissionRequirements.toSql(
          admissionRequirements.value,
        ),
      );
    }
    if (admissionSteps.present) {
      map['admission_steps'] = Variable<String>(
        $ProgramsTable.$converteradmissionSteps.toSql(admissionSteps.value),
      );
    }
    if (applicationLink.present) {
      map['application_link'] = Variable<String>(applicationLink.value);
    }
    if (positives.present) {
      map['positives'] = Variable<String>(
        $ProgramsTable.$converterpositives.toSql(positives.value),
      );
    }
    if (negatives.present) {
      map['negatives'] = Variable<String>(
        $ProgramsTable.$converternegatives.toSql(negatives.value),
      );
    }
    if (riasec.present) {
      map['riasec'] = Variable<String>(riasec.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramsCompanion(')
          ..write('id: $id, ')
          ..write('universityId: $universityId, ')
          ..write('facultyId: $facultyId, ')
          ..write('name: $name, ')
          ..write('website: $website, ')
          ..write('description: $description, ')
          ..write('language: $language, ')
          ..write('duration: $duration, ')
          ..write('form: $form, ')
          ..write('tuition: $tuition, ')
          ..write('admissionRequirements: $admissionRequirements, ')
          ..write('admissionSteps: $admissionSteps, ')
          ..write('applicationLink: $applicationLink, ')
          ..write('positives: $positives, ')
          ..write('negatives: $negatives, ')
          ..write('riasec: $riasec, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuestionsTableTable extends QuestionsTable
    with TableInfo<$QuestionsTableTable, QuestionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dimensionMeta = const VerificationMeta(
    'dimension',
  );
  @override
  late final GeneratedColumn<String> dimension = GeneratedColumn<String>(
    'dimension',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _optionsMeta = const VerificationMeta(
    'options',
  );
  @override
  late final GeneratedColumn<String> options = GeneratedColumn<String>(
    'options',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    body,
    type,
    dimension,
    weight,
    options,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'questions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuestionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('dimension')) {
      context.handle(
        _dimensionMeta,
        dimension.isAcceptableOrUnknown(data['dimension']!, _dimensionMeta),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    if (data.containsKey('options')) {
      context.handle(
        _optionsMeta,
        options.isAcceptableOrUnknown(data['options']!, _optionsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      dimension: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dimension'],
      ),
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
      options: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options'],
      ),
    );
  }

  @override
  $QuestionsTableTable createAlias(String alias) {
    return $QuestionsTableTable(attachedDatabase, alias);
  }
}

class QuestionsTableData extends DataClass
    implements Insertable<QuestionsTableData> {
  final String id;
  final String body;
  final String type;
  final String? dimension;
  final double weight;
  final String? options;
  const QuestionsTableData({
    required this.id,
    required this.body,
    required this.type,
    this.dimension,
    required this.weight,
    this.options,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['body'] = Variable<String>(body);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || dimension != null) {
      map['dimension'] = Variable<String>(dimension);
    }
    map['weight'] = Variable<double>(weight);
    if (!nullToAbsent || options != null) {
      map['options'] = Variable<String>(options);
    }
    return map;
  }

  QuestionsTableCompanion toCompanion(bool nullToAbsent) {
    return QuestionsTableCompanion(
      id: Value(id),
      body: Value(body),
      type: Value(type),
      dimension: dimension == null && nullToAbsent
          ? const Value.absent()
          : Value(dimension),
      weight: Value(weight),
      options: options == null && nullToAbsent
          ? const Value.absent()
          : Value(options),
    );
  }

  factory QuestionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuestionsTableData(
      id: serializer.fromJson<String>(json['id']),
      body: serializer.fromJson<String>(json['body']),
      type: serializer.fromJson<String>(json['type']),
      dimension: serializer.fromJson<String?>(json['dimension']),
      weight: serializer.fromJson<double>(json['weight']),
      options: serializer.fromJson<String?>(json['options']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'body': serializer.toJson<String>(body),
      'type': serializer.toJson<String>(type),
      'dimension': serializer.toJson<String?>(dimension),
      'weight': serializer.toJson<double>(weight),
      'options': serializer.toJson<String?>(options),
    };
  }

  QuestionsTableData copyWith({
    String? id,
    String? body,
    String? type,
    Value<String?> dimension = const Value.absent(),
    double? weight,
    Value<String?> options = const Value.absent(),
  }) => QuestionsTableData(
    id: id ?? this.id,
    body: body ?? this.body,
    type: type ?? this.type,
    dimension: dimension.present ? dimension.value : this.dimension,
    weight: weight ?? this.weight,
    options: options.present ? options.value : this.options,
  );
  QuestionsTableData copyWithCompanion(QuestionsTableCompanion data) {
    return QuestionsTableData(
      id: data.id.present ? data.id.value : this.id,
      body: data.body.present ? data.body.value : this.body,
      type: data.type.present ? data.type.value : this.type,
      dimension: data.dimension.present ? data.dimension.value : this.dimension,
      weight: data.weight.present ? data.weight.value : this.weight,
      options: data.options.present ? data.options.value : this.options,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuestionsTableData(')
          ..write('id: $id, ')
          ..write('body: $body, ')
          ..write('type: $type, ')
          ..write('dimension: $dimension, ')
          ..write('weight: $weight, ')
          ..write('options: $options')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, body, type, dimension, weight, options);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuestionsTableData &&
          other.id == this.id &&
          other.body == this.body &&
          other.type == this.type &&
          other.dimension == this.dimension &&
          other.weight == this.weight &&
          other.options == this.options);
}

class QuestionsTableCompanion extends UpdateCompanion<QuestionsTableData> {
  final Value<String> id;
  final Value<String> body;
  final Value<String> type;
  final Value<String?> dimension;
  final Value<double> weight;
  final Value<String?> options;
  final Value<int> rowid;
  const QuestionsTableCompanion({
    this.id = const Value.absent(),
    this.body = const Value.absent(),
    this.type = const Value.absent(),
    this.dimension = const Value.absent(),
    this.weight = const Value.absent(),
    this.options = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuestionsTableCompanion.insert({
    required String id,
    required String body,
    required String type,
    this.dimension = const Value.absent(),
    this.weight = const Value.absent(),
    this.options = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       body = Value(body),
       type = Value(type);
  static Insertable<QuestionsTableData> custom({
    Expression<String>? id,
    Expression<String>? body,
    Expression<String>? type,
    Expression<String>? dimension,
    Expression<double>? weight,
    Expression<String>? options,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (body != null) 'body': body,
      if (type != null) 'type': type,
      if (dimension != null) 'dimension': dimension,
      if (weight != null) 'weight': weight,
      if (options != null) 'options': options,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuestionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? body,
    Value<String>? type,
    Value<String?>? dimension,
    Value<double>? weight,
    Value<String?>? options,
    Value<int>? rowid,
  }) {
    return QuestionsTableCompanion(
      id: id ?? this.id,
      body: body ?? this.body,
      type: type ?? this.type,
      dimension: dimension ?? this.dimension,
      weight: weight ?? this.weight,
      options: options ?? this.options,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (dimension.present) {
      map['dimension'] = Variable<String>(dimension.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (options.present) {
      map['options'] = Variable<String>(options.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionsTableCompanion(')
          ..write('id: $id, ')
          ..write('body: $body, ')
          ..write('type: $type, ')
          ..write('dimension: $dimension, ')
          ..write('weight: $weight, ')
          ..write('options: $options, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TestResultsTableTable extends TestResultsTable
    with TableInfo<$TestResultsTableTable, TestResultsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TestResultsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoresJsonMeta = const VerificationMeta(
    'scoresJson',
  );
  @override
  late final GeneratedColumn<String> scoresJson = GeneratedColumn<String>(
    'scores_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, scoresJson, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'test_results_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TestResultsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('scores_json')) {
      context.handle(
        _scoresJsonMeta,
        scoresJson.isAcceptableOrUnknown(data['scores_json']!, _scoresJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_scoresJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TestResultsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TestResultsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      scoresJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scores_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TestResultsTableTable createAlias(String alias) {
    return $TestResultsTableTable(attachedDatabase, alias);
  }
}

class TestResultsTableData extends DataClass
    implements Insertable<TestResultsTableData> {
  final String id;
  final String code;
  final String scoresJson;
  final DateTime createdAt;
  const TestResultsTableData({
    required this.id,
    required this.code,
    required this.scoresJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['scores_json'] = Variable<String>(scoresJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TestResultsTableCompanion toCompanion(bool nullToAbsent) {
    return TestResultsTableCompanion(
      id: Value(id),
      code: Value(code),
      scoresJson: Value(scoresJson),
      createdAt: Value(createdAt),
    );
  }

  factory TestResultsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TestResultsTableData(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      scoresJson: serializer.fromJson<String>(json['scoresJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'scoresJson': serializer.toJson<String>(scoresJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TestResultsTableData copyWith({
    String? id,
    String? code,
    String? scoresJson,
    DateTime? createdAt,
  }) => TestResultsTableData(
    id: id ?? this.id,
    code: code ?? this.code,
    scoresJson: scoresJson ?? this.scoresJson,
    createdAt: createdAt ?? this.createdAt,
  );
  TestResultsTableData copyWithCompanion(TestResultsTableCompanion data) {
    return TestResultsTableData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      scoresJson: data.scoresJson.present
          ? data.scoresJson.value
          : this.scoresJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TestResultsTableData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('scoresJson: $scoresJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, scoresJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TestResultsTableData &&
          other.id == this.id &&
          other.code == this.code &&
          other.scoresJson == this.scoresJson &&
          other.createdAt == this.createdAt);
}

class TestResultsTableCompanion extends UpdateCompanion<TestResultsTableData> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> scoresJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TestResultsTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.scoresJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TestResultsTableCompanion.insert({
    required String id,
    required String code,
    required String scoresJson,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       scoresJson = Value(scoresJson),
       createdAt = Value(createdAt);
  static Insertable<TestResultsTableData> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? scoresJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (scoresJson != null) 'scores_json': scoresJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TestResultsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? scoresJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return TestResultsTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      scoresJson: scoresJson ?? this.scoresJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (scoresJson.present) {
      map['scores_json'] = Variable<String>(scoresJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TestResultsTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('scoresJson: $scoresJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserAnswersTableTable extends UserAnswersTable
    with TableInfo<$UserAnswersTableTable, UserAnswersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserAnswersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _resultIdMeta = const VerificationMeta(
    'resultId',
  );
  @override
  late final GeneratedColumn<String> resultId = GeneratedColumn<String>(
    'result_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES test_results_table (id)',
    ),
  );
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _selectedOptionMeta = const VerificationMeta(
    'selectedOption',
  );
  @override
  late final GeneratedColumn<String> selectedOption = GeneratedColumn<String>(
    'selected_option',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resultId,
    questionId,
    value,
    selectedOption,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_answers_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserAnswersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('result_id')) {
      context.handle(
        _resultIdMeta,
        resultId.isAcceptableOrUnknown(data['result_id']!, _resultIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resultIdMeta);
    }
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('selected_option')) {
      context.handle(
        _selectedOptionMeta,
        selectedOption.isAcceptableOrUnknown(
          data['selected_option']!,
          _selectedOptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {resultId, questionId},
  ];
  @override
  UserAnswersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserAnswersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      resultId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_id'],
      )!,
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      selectedOption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selected_option'],
      ),
    );
  }

  @override
  $UserAnswersTableTable createAlias(String alias) {
    return $UserAnswersTableTable(attachedDatabase, alias);
  }
}

class UserAnswersTableData extends DataClass
    implements Insertable<UserAnswersTableData> {
  final int id;
  final String resultId;
  final String questionId;
  final double value;
  final String? selectedOption;
  const UserAnswersTableData({
    required this.id,
    required this.resultId,
    required this.questionId,
    required this.value,
    this.selectedOption,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['result_id'] = Variable<String>(resultId);
    map['question_id'] = Variable<String>(questionId);
    map['value'] = Variable<double>(value);
    if (!nullToAbsent || selectedOption != null) {
      map['selected_option'] = Variable<String>(selectedOption);
    }
    return map;
  }

  UserAnswersTableCompanion toCompanion(bool nullToAbsent) {
    return UserAnswersTableCompanion(
      id: Value(id),
      resultId: Value(resultId),
      questionId: Value(questionId),
      value: Value(value),
      selectedOption: selectedOption == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedOption),
    );
  }

  factory UserAnswersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserAnswersTableData(
      id: serializer.fromJson<int>(json['id']),
      resultId: serializer.fromJson<String>(json['resultId']),
      questionId: serializer.fromJson<String>(json['questionId']),
      value: serializer.fromJson<double>(json['value']),
      selectedOption: serializer.fromJson<String?>(json['selectedOption']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'resultId': serializer.toJson<String>(resultId),
      'questionId': serializer.toJson<String>(questionId),
      'value': serializer.toJson<double>(value),
      'selectedOption': serializer.toJson<String?>(selectedOption),
    };
  }

  UserAnswersTableData copyWith({
    int? id,
    String? resultId,
    String? questionId,
    double? value,
    Value<String?> selectedOption = const Value.absent(),
  }) => UserAnswersTableData(
    id: id ?? this.id,
    resultId: resultId ?? this.resultId,
    questionId: questionId ?? this.questionId,
    value: value ?? this.value,
    selectedOption: selectedOption.present
        ? selectedOption.value
        : this.selectedOption,
  );
  UserAnswersTableData copyWithCompanion(UserAnswersTableCompanion data) {
    return UserAnswersTableData(
      id: data.id.present ? data.id.value : this.id,
      resultId: data.resultId.present ? data.resultId.value : this.resultId,
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      value: data.value.present ? data.value.value : this.value,
      selectedOption: data.selectedOption.present
          ? data.selectedOption.value
          : this.selectedOption,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserAnswersTableData(')
          ..write('id: $id, ')
          ..write('resultId: $resultId, ')
          ..write('questionId: $questionId, ')
          ..write('value: $value, ')
          ..write('selectedOption: $selectedOption')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, resultId, questionId, value, selectedOption);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserAnswersTableData &&
          other.id == this.id &&
          other.resultId == this.resultId &&
          other.questionId == this.questionId &&
          other.value == this.value &&
          other.selectedOption == this.selectedOption);
}

class UserAnswersTableCompanion extends UpdateCompanion<UserAnswersTableData> {
  final Value<int> id;
  final Value<String> resultId;
  final Value<String> questionId;
  final Value<double> value;
  final Value<String?> selectedOption;
  const UserAnswersTableCompanion({
    this.id = const Value.absent(),
    this.resultId = const Value.absent(),
    this.questionId = const Value.absent(),
    this.value = const Value.absent(),
    this.selectedOption = const Value.absent(),
  });
  UserAnswersTableCompanion.insert({
    this.id = const Value.absent(),
    required String resultId,
    required String questionId,
    this.value = const Value.absent(),
    this.selectedOption = const Value.absent(),
  }) : resultId = Value(resultId),
       questionId = Value(questionId);
  static Insertable<UserAnswersTableData> custom({
    Expression<int>? id,
    Expression<String>? resultId,
    Expression<String>? questionId,
    Expression<double>? value,
    Expression<String>? selectedOption,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resultId != null) 'result_id': resultId,
      if (questionId != null) 'question_id': questionId,
      if (value != null) 'value': value,
      if (selectedOption != null) 'selected_option': selectedOption,
    });
  }

  UserAnswersTableCompanion copyWith({
    Value<int>? id,
    Value<String>? resultId,
    Value<String>? questionId,
    Value<double>? value,
    Value<String?>? selectedOption,
  }) {
    return UserAnswersTableCompanion(
      id: id ?? this.id,
      resultId: resultId ?? this.resultId,
      questionId: questionId ?? this.questionId,
      value: value ?? this.value,
      selectedOption: selectedOption ?? this.selectedOption,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (resultId.present) {
      map['result_id'] = Variable<String>(resultId.value);
    }
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (selectedOption.present) {
      map['selected_option'] = Variable<String>(selectedOption.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserAnswersTableCompanion(')
          ..write('id: $id, ')
          ..write('resultId: $resultId, ')
          ..write('questionId: $questionId, ')
          ..write('value: $value, ')
          ..write('selectedOption: $selectedOption')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTableTable extends FavoritesTable
    with TableInfo<$FavoritesTableTable, FavoritesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<String> programId = GeneratedColumn<String>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, programId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoritesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoritesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoritesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoritesTableTable createAlias(String alias) {
    return $FavoritesTableTable(attachedDatabase, alias);
  }
}

class FavoritesTableData extends DataClass
    implements Insertable<FavoritesTableData> {
  final int id;
  final String programId;
  final DateTime createdAt;
  const FavoritesTableData({
    required this.id,
    required this.programId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<String>(programId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoritesTableCompanion toCompanion(bool nullToAbsent) {
    return FavoritesTableCompanion(
      id: Value(id),
      programId: Value(programId),
      createdAt: Value(createdAt),
    );
  }

  factory FavoritesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoritesTableData(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<String>(json['programId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<String>(programId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FavoritesTableData copyWith({
    int? id,
    String? programId,
    DateTime? createdAt,
  }) => FavoritesTableData(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    createdAt: createdAt ?? this.createdAt,
  );
  FavoritesTableData copyWithCompanion(FavoritesTableCompanion data) {
    return FavoritesTableData(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesTableData(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, programId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoritesTableData &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.createdAt == this.createdAt);
}

class FavoritesTableCompanion extends UpdateCompanion<FavoritesTableData> {
  final Value<int> id;
  final Value<String> programId;
  final Value<DateTime> createdAt;
  const FavoritesTableCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FavoritesTableCompanion.insert({
    this.id = const Value.absent(),
    required String programId,
    this.createdAt = const Value.absent(),
  }) : programId = Value(programId);
  static Insertable<FavoritesTableData> custom({
    Expression<int>? id,
    Expression<String>? programId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FavoritesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? programId,
    Value<DateTime>? createdAt,
  }) {
    return FavoritesTableCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<String>(programId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesTableCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DraftResponsesTable extends DraftResponses
    with TableInfo<$DraftResponsesTable, DraftResponse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftResponsesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueTypeMeta = const VerificationMeta(
    'valueType',
  );
  @override
  late final GeneratedColumn<String> valueType = GeneratedColumn<String>(
    'value_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [questionId, value, valueType];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'draft_responses';
  @override
  VerificationContext validateIntegrity(
    Insertable<DraftResponse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('value_type')) {
      context.handle(
        _valueTypeMeta,
        valueType.isAcceptableOrUnknown(data['value_type']!, _valueTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_valueTypeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {questionId};
  @override
  DraftResponse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DraftResponse(
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      valueType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_type'],
      )!,
    );
  }

  @override
  $DraftResponsesTable createAlias(String alias) {
    return $DraftResponsesTable(attachedDatabase, alias);
  }
}

class DraftResponse extends DataClass implements Insertable<DraftResponse> {
  final String questionId;
  final String value;
  final String valueType;
  const DraftResponse({
    required this.questionId,
    required this.value,
    required this.valueType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['question_id'] = Variable<String>(questionId);
    map['value'] = Variable<String>(value);
    map['value_type'] = Variable<String>(valueType);
    return map;
  }

  DraftResponsesCompanion toCompanion(bool nullToAbsent) {
    return DraftResponsesCompanion(
      questionId: Value(questionId),
      value: Value(value),
      valueType: Value(valueType),
    );
  }

  factory DraftResponse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DraftResponse(
      questionId: serializer.fromJson<String>(json['questionId']),
      value: serializer.fromJson<String>(json['value']),
      valueType: serializer.fromJson<String>(json['valueType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'questionId': serializer.toJson<String>(questionId),
      'value': serializer.toJson<String>(value),
      'valueType': serializer.toJson<String>(valueType),
    };
  }

  DraftResponse copyWith({
    String? questionId,
    String? value,
    String? valueType,
  }) => DraftResponse(
    questionId: questionId ?? this.questionId,
    value: value ?? this.value,
    valueType: valueType ?? this.valueType,
  );
  DraftResponse copyWithCompanion(DraftResponsesCompanion data) {
    return DraftResponse(
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      value: data.value.present ? data.value.value : this.value,
      valueType: data.valueType.present ? data.valueType.value : this.valueType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DraftResponse(')
          ..write('questionId: $questionId, ')
          ..write('value: $value, ')
          ..write('valueType: $valueType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(questionId, value, valueType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DraftResponse &&
          other.questionId == this.questionId &&
          other.value == this.value &&
          other.valueType == this.valueType);
}

class DraftResponsesCompanion extends UpdateCompanion<DraftResponse> {
  final Value<String> questionId;
  final Value<String> value;
  final Value<String> valueType;
  final Value<int> rowid;
  const DraftResponsesCompanion({
    this.questionId = const Value.absent(),
    this.value = const Value.absent(),
    this.valueType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DraftResponsesCompanion.insert({
    required String questionId,
    required String value,
    required String valueType,
    this.rowid = const Value.absent(),
  }) : questionId = Value(questionId),
       value = Value(value),
       valueType = Value(valueType);
  static Insertable<DraftResponse> custom({
    Expression<String>? questionId,
    Expression<String>? value,
    Expression<String>? valueType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (questionId != null) 'question_id': questionId,
      if (value != null) 'value': value,
      if (valueType != null) 'value_type': valueType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DraftResponsesCompanion copyWith({
    Value<String>? questionId,
    Value<String>? value,
    Value<String>? valueType,
    Value<int>? rowid,
  }) {
    return DraftResponsesCompanion(
      questionId: questionId ?? this.questionId,
      value: value ?? this.value,
      valueType: valueType ?? this.valueType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (valueType.present) {
      map['value_type'] = Variable<String>(valueType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DraftResponsesCompanion(')
          ..write('questionId: $questionId, ')
          ..write('value: $value, ')
          ..write('valueType: $valueType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KeyValuesTable extends KeyValues
    with TableInfo<$KeyValuesTable, KeyValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KeyValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'key_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeyValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KeyValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeyValue(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $KeyValuesTable createAlias(String alias) {
    return $KeyValuesTable(attachedDatabase, alias);
  }
}

class KeyValue extends DataClass implements Insertable<KeyValue> {
  final String key;
  final String value;
  const KeyValue({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KeyValuesCompanion toCompanion(bool nullToAbsent) {
    return KeyValuesCompanion(key: Value(key), value: Value(value));
  }

  factory KeyValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeyValue(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  KeyValue copyWith({String? key, String? value}) =>
      KeyValue(key: key ?? this.key, value: value ?? this.value);
  KeyValue copyWithCompanion(KeyValuesCompanion data) {
    return KeyValue(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeyValue(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyValue && other.key == this.key && other.value == this.value);
}

class KeyValuesCompanion extends UpdateCompanion<KeyValue> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KeyValuesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KeyValuesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<KeyValue> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KeyValuesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return KeyValuesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeyValuesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UniversitiesTable universities = $UniversitiesTable(this);
  late final $FacultiesTable faculties = $FacultiesTable(this);
  late final $ProgramsTable programs = $ProgramsTable(this);
  late final $QuestionsTableTable questionsTable = $QuestionsTableTable(this);
  late final $TestResultsTableTable testResultsTable = $TestResultsTableTable(
    this,
  );
  late final $UserAnswersTableTable userAnswersTable = $UserAnswersTableTable(
    this,
  );
  late final $FavoritesTableTable favoritesTable = $FavoritesTableTable(this);
  late final $DraftResponsesTable draftResponses = $DraftResponsesTable(this);
  late final $KeyValuesTable keyValues = $KeyValuesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    universities,
    faculties,
    programs,
    questionsTable,
    testResultsTable,
    userAnswersTable,
    favoritesTable,
    draftResponses,
    keyValues,
  ];
}

typedef $$UniversitiesTableCreateCompanionBuilder =
    UniversitiesCompanion Function({
      required String id,
      required String name,
      required String website,
      required String address,
      required String description,
      Value<String?> admissionGuideId,
      Value<int> rowid,
    });
typedef $$UniversitiesTableUpdateCompanionBuilder =
    UniversitiesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> website,
      Value<String> address,
      Value<String> description,
      Value<String?> admissionGuideId,
      Value<int> rowid,
    });

final class $$UniversitiesTableReferences
    extends BaseReferences<_$AppDatabase, $UniversitiesTable, University> {
  $$UniversitiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FacultiesTable, List<Faculty>>
  _facultiesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.faculties,
    aliasName: $_aliasNameGenerator(
      db.universities.id,
      db.faculties.universityId,
    ),
  );

  $$FacultiesTableProcessedTableManager get facultiesRefs {
    final manager = $$FacultiesTableTableManager(
      $_db,
      $_db.faculties,
    ).filter((f) => f.universityId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_facultiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProgramsTable, List<Program>> _programsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.programs,
    aliasName: $_aliasNameGenerator(
      db.universities.id,
      db.programs.universityId,
    ),
  );

  $$ProgramsTableProcessedTableManager get programsRefs {
    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.universityId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_programsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UniversitiesTableFilterComposer
    extends Composer<_$AppDatabase, $UniversitiesTable> {
  $$UniversitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get admissionGuideId => $composableBuilder(
    column: $table.admissionGuideId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> facultiesRefs(
    Expression<bool> Function($$FacultiesTableFilterComposer f) f,
  ) {
    final $$FacultiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.faculties,
      getReferencedColumn: (t) => t.universityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FacultiesTableFilterComposer(
            $db: $db,
            $table: $db.faculties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> programsRefs(
    Expression<bool> Function($$ProgramsTableFilterComposer f) f,
  ) {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.universityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UniversitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $UniversitiesTable> {
  $$UniversitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get admissionGuideId => $composableBuilder(
    column: $table.admissionGuideId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UniversitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UniversitiesTable> {
  $$UniversitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get admissionGuideId => $composableBuilder(
    column: $table.admissionGuideId,
    builder: (column) => column,
  );

  Expression<T> facultiesRefs<T extends Object>(
    Expression<T> Function($$FacultiesTableAnnotationComposer a) f,
  ) {
    final $$FacultiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.faculties,
      getReferencedColumn: (t) => t.universityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FacultiesTableAnnotationComposer(
            $db: $db,
            $table: $db.faculties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> programsRefs<T extends Object>(
    Expression<T> Function($$ProgramsTableAnnotationComposer a) f,
  ) {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.universityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UniversitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UniversitiesTable,
          University,
          $$UniversitiesTableFilterComposer,
          $$UniversitiesTableOrderingComposer,
          $$UniversitiesTableAnnotationComposer,
          $$UniversitiesTableCreateCompanionBuilder,
          $$UniversitiesTableUpdateCompanionBuilder,
          (University, $$UniversitiesTableReferences),
          University,
          PrefetchHooks Function({bool facultiesRefs, bool programsRefs})
        > {
  $$UniversitiesTableTableManager(_$AppDatabase db, $UniversitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UniversitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UniversitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UniversitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> website = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> admissionGuideId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UniversitiesCompanion(
                id: id,
                name: name,
                website: website,
                address: address,
                description: description,
                admissionGuideId: admissionGuideId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String website,
                required String address,
                required String description,
                Value<String?> admissionGuideId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UniversitiesCompanion.insert(
                id: id,
                name: name,
                website: website,
                address: address,
                description: description,
                admissionGuideId: admissionGuideId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$UniversitiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({facultiesRefs = false, programsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (facultiesRefs) db.faculties,
                    if (programsRefs) db.programs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (facultiesRefs)
                        await $_getPrefetchedData<
                          University,
                          $UniversitiesTable,
                          Faculty
                        >(
                          currentTable: table,
                          referencedTable: $$UniversitiesTableReferences
                              ._facultiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UniversitiesTableReferences(
                                db,
                                table,
                                p0,
                              ).facultiesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.universityId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (programsRefs)
                        await $_getPrefetchedData<
                          University,
                          $UniversitiesTable,
                          Program
                        >(
                          currentTable: table,
                          referencedTable: $$UniversitiesTableReferences
                              ._programsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UniversitiesTableReferences(
                                db,
                                table,
                                p0,
                              ).programsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.universityId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UniversitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UniversitiesTable,
      University,
      $$UniversitiesTableFilterComposer,
      $$UniversitiesTableOrderingComposer,
      $$UniversitiesTableAnnotationComposer,
      $$UniversitiesTableCreateCompanionBuilder,
      $$UniversitiesTableUpdateCompanionBuilder,
      (University, $$UniversitiesTableReferences),
      University,
      PrefetchHooks Function({bool facultiesRefs, bool programsRefs})
    >;
typedef $$FacultiesTableCreateCompanionBuilder =
    FacultiesCompanion Function({
      required String id,
      required String universityId,
      required String name,
      Value<int> rowid,
    });
typedef $$FacultiesTableUpdateCompanionBuilder =
    FacultiesCompanion Function({
      Value<String> id,
      Value<String> universityId,
      Value<String> name,
      Value<int> rowid,
    });

final class $$FacultiesTableReferences
    extends BaseReferences<_$AppDatabase, $FacultiesTable, Faculty> {
  $$FacultiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UniversitiesTable _universityIdTable(_$AppDatabase db) =>
      db.universities.createAlias(
        $_aliasNameGenerator(db.faculties.universityId, db.universities.id),
      );

  $$UniversitiesTableProcessedTableManager get universityId {
    final $_column = $_itemColumn<String>('university_id')!;

    final manager = $$UniversitiesTableTableManager(
      $_db,
      $_db.universities,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_universityIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProgramsTable, List<Program>> _programsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.programs,
    aliasName: $_aliasNameGenerator(db.faculties.id, db.programs.facultyId),
  );

  $$ProgramsTableProcessedTableManager get programsRefs {
    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.facultyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_programsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FacultiesTableFilterComposer
    extends Composer<_$AppDatabase, $FacultiesTable> {
  $$FacultiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  $$UniversitiesTableFilterComposer get universityId {
    final $$UniversitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universityId,
      referencedTable: $db.universities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversitiesTableFilterComposer(
            $db: $db,
            $table: $db.universities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> programsRefs(
    Expression<bool> Function($$ProgramsTableFilterComposer f) f,
  ) {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.facultyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FacultiesTableOrderingComposer
    extends Composer<_$AppDatabase, $FacultiesTable> {
  $$FacultiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  $$UniversitiesTableOrderingComposer get universityId {
    final $$UniversitiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universityId,
      referencedTable: $db.universities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversitiesTableOrderingComposer(
            $db: $db,
            $table: $db.universities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FacultiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FacultiesTable> {
  $$FacultiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  $$UniversitiesTableAnnotationComposer get universityId {
    final $$UniversitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universityId,
      referencedTable: $db.universities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.universities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> programsRefs<T extends Object>(
    Expression<T> Function($$ProgramsTableAnnotationComposer a) f,
  ) {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.facultyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FacultiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FacultiesTable,
          Faculty,
          $$FacultiesTableFilterComposer,
          $$FacultiesTableOrderingComposer,
          $$FacultiesTableAnnotationComposer,
          $$FacultiesTableCreateCompanionBuilder,
          $$FacultiesTableUpdateCompanionBuilder,
          (Faculty, $$FacultiesTableReferences),
          Faculty,
          PrefetchHooks Function({bool universityId, bool programsRefs})
        > {
  $$FacultiesTableTableManager(_$AppDatabase db, $FacultiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FacultiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FacultiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FacultiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> universityId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FacultiesCompanion(
                id: id,
                universityId: universityId,
                name: name,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String universityId,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => FacultiesCompanion.insert(
                id: id,
                universityId: universityId,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FacultiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({universityId = false, programsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (programsRefs) db.programs],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (universityId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.universityId,
                                    referencedTable: $$FacultiesTableReferences
                                        ._universityIdTable(db),
                                    referencedColumn: $$FacultiesTableReferences
                                        ._universityIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (programsRefs)
                        await $_getPrefetchedData<
                          Faculty,
                          $FacultiesTable,
                          Program
                        >(
                          currentTable: table,
                          referencedTable: $$FacultiesTableReferences
                              ._programsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FacultiesTableReferences(
                                db,
                                table,
                                p0,
                              ).programsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.facultyId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FacultiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FacultiesTable,
      Faculty,
      $$FacultiesTableFilterComposer,
      $$FacultiesTableOrderingComposer,
      $$FacultiesTableAnnotationComposer,
      $$FacultiesTableCreateCompanionBuilder,
      $$FacultiesTableUpdateCompanionBuilder,
      (Faculty, $$FacultiesTableReferences),
      Faculty,
      PrefetchHooks Function({bool universityId, bool programsRefs})
    >;
typedef $$ProgramsTableCreateCompanionBuilder =
    ProgramsCompanion Function({
      required String id,
      required String universityId,
      required String facultyId,
      required String name,
      required String website,
      required String description,
      required String language,
      required String duration,
      required String form,
      Value<String?> tuition,
      required List<String> admissionRequirements,
      required List<String> admissionSteps,
      required String applicationLink,
      required List<String> positives,
      required List<String> negatives,
      required String riasec,
      Value<int> rowid,
    });
typedef $$ProgramsTableUpdateCompanionBuilder =
    ProgramsCompanion Function({
      Value<String> id,
      Value<String> universityId,
      Value<String> facultyId,
      Value<String> name,
      Value<String> website,
      Value<String> description,
      Value<String> language,
      Value<String> duration,
      Value<String> form,
      Value<String?> tuition,
      Value<List<String>> admissionRequirements,
      Value<List<String>> admissionSteps,
      Value<String> applicationLink,
      Value<List<String>> positives,
      Value<List<String>> negatives,
      Value<String> riasec,
      Value<int> rowid,
    });

final class $$ProgramsTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramsTable, Program> {
  $$ProgramsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UniversitiesTable _universityIdTable(_$AppDatabase db) =>
      db.universities.createAlias(
        $_aliasNameGenerator(db.programs.universityId, db.universities.id),
      );

  $$UniversitiesTableProcessedTableManager get universityId {
    final $_column = $_itemColumn<String>('university_id')!;

    final manager = $$UniversitiesTableTableManager(
      $_db,
      $_db.universities,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_universityIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FacultiesTable _facultyIdTable(_$AppDatabase db) =>
      db.faculties.createAlias(
        $_aliasNameGenerator(db.programs.facultyId, db.faculties.id),
      );

  $$FacultiesTableProcessedTableManager get facultyId {
    final $_column = $_itemColumn<String>('faculty_id')!;

    final manager = $$FacultiesTableTableManager(
      $_db,
      $_db.faculties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_facultyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FavoritesTableTable, List<FavoritesTableData>>
  _favoritesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.favoritesTable,
    aliasName: $_aliasNameGenerator(
      db.programs.id,
      db.favoritesTable.programId,
    ),
  );

  $$FavoritesTableTableProcessedTableManager get favoritesTableRefs {
    final manager = $$FavoritesTableTableTableManager(
      $_db,
      $_db.favoritesTable,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_favoritesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tuition => $composableBuilder(
    column: $table.tuition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get admissionRequirements => $composableBuilder(
    column: $table.admissionRequirements,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get admissionSteps => $composableBuilder(
    column: $table.admissionSteps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get applicationLink => $composableBuilder(
    column: $table.applicationLink,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get positives => $composableBuilder(
    column: $table.positives,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get negatives => $composableBuilder(
    column: $table.negatives,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get riasec => $composableBuilder(
    column: $table.riasec,
    builder: (column) => ColumnFilters(column),
  );

  $$UniversitiesTableFilterComposer get universityId {
    final $$UniversitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universityId,
      referencedTable: $db.universities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversitiesTableFilterComposer(
            $db: $db,
            $table: $db.universities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FacultiesTableFilterComposer get facultyId {
    final $$FacultiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.facultyId,
      referencedTable: $db.faculties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FacultiesTableFilterComposer(
            $db: $db,
            $table: $db.faculties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> favoritesTableRefs(
    Expression<bool> Function($$FavoritesTableTableFilterComposer f) f,
  ) {
    final $$FavoritesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favoritesTable,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableTableFilterComposer(
            $db: $db,
            $table: $db.favoritesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tuition => $composableBuilder(
    column: $table.tuition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get admissionRequirements => $composableBuilder(
    column: $table.admissionRequirements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get admissionSteps => $composableBuilder(
    column: $table.admissionSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicationLink => $composableBuilder(
    column: $table.applicationLink,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get positives => $composableBuilder(
    column: $table.positives,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get negatives => $composableBuilder(
    column: $table.negatives,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riasec => $composableBuilder(
    column: $table.riasec,
    builder: (column) => ColumnOrderings(column),
  );

  $$UniversitiesTableOrderingComposer get universityId {
    final $$UniversitiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universityId,
      referencedTable: $db.universities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversitiesTableOrderingComposer(
            $db: $db,
            $table: $db.universities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FacultiesTableOrderingComposer get facultyId {
    final $$FacultiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.facultyId,
      referencedTable: $db.faculties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FacultiesTableOrderingComposer(
            $db: $db,
            $table: $db.faculties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  GeneratedColumn<String> get tuition =>
      $composableBuilder(column: $table.tuition, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String>
  get admissionRequirements => $composableBuilder(
    column: $table.admissionRequirements,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get admissionSteps =>
      $composableBuilder(
        column: $table.admissionSteps,
        builder: (column) => column,
      );

  GeneratedColumn<String> get applicationLink => $composableBuilder(
    column: $table.applicationLink,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get positives =>
      $composableBuilder(column: $table.positives, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get negatives =>
      $composableBuilder(column: $table.negatives, builder: (column) => column);

  GeneratedColumn<String> get riasec =>
      $composableBuilder(column: $table.riasec, builder: (column) => column);

  $$UniversitiesTableAnnotationComposer get universityId {
    final $$UniversitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universityId,
      referencedTable: $db.universities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.universities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FacultiesTableAnnotationComposer get facultyId {
    final $$FacultiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.facultyId,
      referencedTable: $db.faculties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FacultiesTableAnnotationComposer(
            $db: $db,
            $table: $db.faculties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> favoritesTableRefs<T extends Object>(
    Expression<T> Function($$FavoritesTableTableAnnotationComposer a) f,
  ) {
    final $$FavoritesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favoritesTable,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.favoritesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramsTable,
          Program,
          $$ProgramsTableFilterComposer,
          $$ProgramsTableOrderingComposer,
          $$ProgramsTableAnnotationComposer,
          $$ProgramsTableCreateCompanionBuilder,
          $$ProgramsTableUpdateCompanionBuilder,
          (Program, $$ProgramsTableReferences),
          Program,
          PrefetchHooks Function({
            bool universityId,
            bool facultyId,
            bool favoritesTableRefs,
          })
        > {
  $$ProgramsTableTableManager(_$AppDatabase db, $ProgramsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> universityId = const Value.absent(),
                Value<String> facultyId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> website = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> duration = const Value.absent(),
                Value<String> form = const Value.absent(),
                Value<String?> tuition = const Value.absent(),
                Value<List<String>> admissionRequirements =
                    const Value.absent(),
                Value<List<String>> admissionSteps = const Value.absent(),
                Value<String> applicationLink = const Value.absent(),
                Value<List<String>> positives = const Value.absent(),
                Value<List<String>> negatives = const Value.absent(),
                Value<String> riasec = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgramsCompanion(
                id: id,
                universityId: universityId,
                facultyId: facultyId,
                name: name,
                website: website,
                description: description,
                language: language,
                duration: duration,
                form: form,
                tuition: tuition,
                admissionRequirements: admissionRequirements,
                admissionSteps: admissionSteps,
                applicationLink: applicationLink,
                positives: positives,
                negatives: negatives,
                riasec: riasec,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String universityId,
                required String facultyId,
                required String name,
                required String website,
                required String description,
                required String language,
                required String duration,
                required String form,
                Value<String?> tuition = const Value.absent(),
                required List<String> admissionRequirements,
                required List<String> admissionSteps,
                required String applicationLink,
                required List<String> positives,
                required List<String> negatives,
                required String riasec,
                Value<int> rowid = const Value.absent(),
              }) => ProgramsCompanion.insert(
                id: id,
                universityId: universityId,
                facultyId: facultyId,
                name: name,
                website: website,
                description: description,
                language: language,
                duration: duration,
                form: form,
                tuition: tuition,
                admissionRequirements: admissionRequirements,
                admissionSteps: admissionSteps,
                applicationLink: applicationLink,
                positives: positives,
                negatives: negatives,
                riasec: riasec,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                universityId = false,
                facultyId = false,
                favoritesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (favoritesTableRefs) db.favoritesTable,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (universityId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.universityId,
                                    referencedTable: $$ProgramsTableReferences
                                        ._universityIdTable(db),
                                    referencedColumn: $$ProgramsTableReferences
                                        ._universityIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (facultyId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.facultyId,
                                    referencedTable: $$ProgramsTableReferences
                                        ._facultyIdTable(db),
                                    referencedColumn: $$ProgramsTableReferences
                                        ._facultyIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (favoritesTableRefs)
                        await $_getPrefetchedData<
                          Program,
                          $ProgramsTable,
                          FavoritesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramsTableReferences
                              ._favoritesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramsTableReferences(
                                db,
                                table,
                                p0,
                              ).favoritesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.programId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramsTable,
      Program,
      $$ProgramsTableFilterComposer,
      $$ProgramsTableOrderingComposer,
      $$ProgramsTableAnnotationComposer,
      $$ProgramsTableCreateCompanionBuilder,
      $$ProgramsTableUpdateCompanionBuilder,
      (Program, $$ProgramsTableReferences),
      Program,
      PrefetchHooks Function({
        bool universityId,
        bool facultyId,
        bool favoritesTableRefs,
      })
    >;
typedef $$QuestionsTableTableCreateCompanionBuilder =
    QuestionsTableCompanion Function({
      required String id,
      required String body,
      required String type,
      Value<String?> dimension,
      Value<double> weight,
      Value<String?> options,
      Value<int> rowid,
    });
typedef $$QuestionsTableTableUpdateCompanionBuilder =
    QuestionsTableCompanion Function({
      Value<String> id,
      Value<String> body,
      Value<String> type,
      Value<String?> dimension,
      Value<double> weight,
      Value<String?> options,
      Value<int> rowid,
    });

class $$QuestionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $QuestionsTableTable> {
  $$QuestionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dimension => $composableBuilder(
    column: $table.dimension,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get options => $composableBuilder(
    column: $table.options,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuestionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $QuestionsTableTable> {
  $$QuestionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dimension => $composableBuilder(
    column: $table.dimension,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get options => $composableBuilder(
    column: $table.options,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuestionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuestionsTableTable> {
  $$QuestionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get dimension =>
      $composableBuilder(column: $table.dimension, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<String> get options =>
      $composableBuilder(column: $table.options, builder: (column) => column);
}

class $$QuestionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuestionsTableTable,
          QuestionsTableData,
          $$QuestionsTableTableFilterComposer,
          $$QuestionsTableTableOrderingComposer,
          $$QuestionsTableTableAnnotationComposer,
          $$QuestionsTableTableCreateCompanionBuilder,
          $$QuestionsTableTableUpdateCompanionBuilder,
          (
            QuestionsTableData,
            BaseReferences<
              _$AppDatabase,
              $QuestionsTableTable,
              QuestionsTableData
            >,
          ),
          QuestionsTableData,
          PrefetchHooks Function()
        > {
  $$QuestionsTableTableTableManager(
    _$AppDatabase db,
    $QuestionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuestionsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> dimension = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<String?> options = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuestionsTableCompanion(
                id: id,
                body: body,
                type: type,
                dimension: dimension,
                weight: weight,
                options: options,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String body,
                required String type,
                Value<String?> dimension = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<String?> options = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuestionsTableCompanion.insert(
                id: id,
                body: body,
                type: type,
                dimension: dimension,
                weight: weight,
                options: options,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuestionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuestionsTableTable,
      QuestionsTableData,
      $$QuestionsTableTableFilterComposer,
      $$QuestionsTableTableOrderingComposer,
      $$QuestionsTableTableAnnotationComposer,
      $$QuestionsTableTableCreateCompanionBuilder,
      $$QuestionsTableTableUpdateCompanionBuilder,
      (
        QuestionsTableData,
        BaseReferences<_$AppDatabase, $QuestionsTableTable, QuestionsTableData>,
      ),
      QuestionsTableData,
      PrefetchHooks Function()
    >;
typedef $$TestResultsTableTableCreateCompanionBuilder =
    TestResultsTableCompanion Function({
      required String id,
      required String code,
      required String scoresJson,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$TestResultsTableTableUpdateCompanionBuilder =
    TestResultsTableCompanion Function({
      Value<String> id,
      Value<String> code,
      Value<String> scoresJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$TestResultsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TestResultsTableTable,
          TestResultsTableData
        > {
  $$TestResultsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$UserAnswersTableTable, List<UserAnswersTableData>>
  _userAnswersTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userAnswersTable,
    aliasName: $_aliasNameGenerator(
      db.testResultsTable.id,
      db.userAnswersTable.resultId,
    ),
  );

  $$UserAnswersTableTableProcessedTableManager get userAnswersTableRefs {
    final manager = $$UserAnswersTableTableTableManager(
      $_db,
      $_db.userAnswersTable,
    ).filter((f) => f.resultId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userAnswersTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TestResultsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TestResultsTableTable> {
  $$TestResultsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scoresJson => $composableBuilder(
    column: $table.scoresJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> userAnswersTableRefs(
    Expression<bool> Function($$UserAnswersTableTableFilterComposer f) f,
  ) {
    final $$UserAnswersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userAnswersTable,
      getReferencedColumn: (t) => t.resultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserAnswersTableTableFilterComposer(
            $db: $db,
            $table: $db.userAnswersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TestResultsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TestResultsTableTable> {
  $$TestResultsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scoresJson => $composableBuilder(
    column: $table.scoresJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TestResultsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TestResultsTableTable> {
  $$TestResultsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get scoresJson => $composableBuilder(
    column: $table.scoresJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> userAnswersTableRefs<T extends Object>(
    Expression<T> Function($$UserAnswersTableTableAnnotationComposer a) f,
  ) {
    final $$UserAnswersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userAnswersTable,
      getReferencedColumn: (t) => t.resultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserAnswersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.userAnswersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TestResultsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TestResultsTableTable,
          TestResultsTableData,
          $$TestResultsTableTableFilterComposer,
          $$TestResultsTableTableOrderingComposer,
          $$TestResultsTableTableAnnotationComposer,
          $$TestResultsTableTableCreateCompanionBuilder,
          $$TestResultsTableTableUpdateCompanionBuilder,
          (TestResultsTableData, $$TestResultsTableTableReferences),
          TestResultsTableData,
          PrefetchHooks Function({bool userAnswersTableRefs})
        > {
  $$TestResultsTableTableTableManager(
    _$AppDatabase db,
    $TestResultsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TestResultsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TestResultsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TestResultsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> scoresJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TestResultsTableCompanion(
                id: id,
                code: code,
                scoresJson: scoresJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String scoresJson,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => TestResultsTableCompanion.insert(
                id: id,
                code: code,
                scoresJson: scoresJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TestResultsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userAnswersTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (userAnswersTableRefs) db.userAnswersTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userAnswersTableRefs)
                    await $_getPrefetchedData<
                      TestResultsTableData,
                      $TestResultsTableTable,
                      UserAnswersTableData
                    >(
                      currentTable: table,
                      referencedTable: $$TestResultsTableTableReferences
                          ._userAnswersTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TestResultsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).userAnswersTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.resultId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TestResultsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TestResultsTableTable,
      TestResultsTableData,
      $$TestResultsTableTableFilterComposer,
      $$TestResultsTableTableOrderingComposer,
      $$TestResultsTableTableAnnotationComposer,
      $$TestResultsTableTableCreateCompanionBuilder,
      $$TestResultsTableTableUpdateCompanionBuilder,
      (TestResultsTableData, $$TestResultsTableTableReferences),
      TestResultsTableData,
      PrefetchHooks Function({bool userAnswersTableRefs})
    >;
typedef $$UserAnswersTableTableCreateCompanionBuilder =
    UserAnswersTableCompanion Function({
      Value<int> id,
      required String resultId,
      required String questionId,
      Value<double> value,
      Value<String?> selectedOption,
    });
typedef $$UserAnswersTableTableUpdateCompanionBuilder =
    UserAnswersTableCompanion Function({
      Value<int> id,
      Value<String> resultId,
      Value<String> questionId,
      Value<double> value,
      Value<String?> selectedOption,
    });

final class $$UserAnswersTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $UserAnswersTableTable,
          UserAnswersTableData
        > {
  $$UserAnswersTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TestResultsTableTable _resultIdTable(_$AppDatabase db) =>
      db.testResultsTable.createAlias(
        $_aliasNameGenerator(
          db.userAnswersTable.resultId,
          db.testResultsTable.id,
        ),
      );

  $$TestResultsTableTableProcessedTableManager get resultId {
    final $_column = $_itemColumn<String>('result_id')!;

    final manager = $$TestResultsTableTableTableManager(
      $_db,
      $_db.testResultsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserAnswersTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserAnswersTableTable> {
  $$UserAnswersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectedOption => $composableBuilder(
    column: $table.selectedOption,
    builder: (column) => ColumnFilters(column),
  );

  $$TestResultsTableTableFilterComposer get resultId {
    final $$TestResultsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resultId,
      referencedTable: $db.testResultsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestResultsTableTableFilterComposer(
            $db: $db,
            $table: $db.testResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserAnswersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserAnswersTableTable> {
  $$UserAnswersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectedOption => $composableBuilder(
    column: $table.selectedOption,
    builder: (column) => ColumnOrderings(column),
  );

  $$TestResultsTableTableOrderingComposer get resultId {
    final $$TestResultsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resultId,
      referencedTable: $db.testResultsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestResultsTableTableOrderingComposer(
            $db: $db,
            $table: $db.testResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserAnswersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserAnswersTableTable> {
  $$UserAnswersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get selectedOption => $composableBuilder(
    column: $table.selectedOption,
    builder: (column) => column,
  );

  $$TestResultsTableTableAnnotationComposer get resultId {
    final $$TestResultsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resultId,
      referencedTable: $db.testResultsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestResultsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.testResultsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserAnswersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserAnswersTableTable,
          UserAnswersTableData,
          $$UserAnswersTableTableFilterComposer,
          $$UserAnswersTableTableOrderingComposer,
          $$UserAnswersTableTableAnnotationComposer,
          $$UserAnswersTableTableCreateCompanionBuilder,
          $$UserAnswersTableTableUpdateCompanionBuilder,
          (UserAnswersTableData, $$UserAnswersTableTableReferences),
          UserAnswersTableData,
          PrefetchHooks Function({bool resultId})
        > {
  $$UserAnswersTableTableTableManager(
    _$AppDatabase db,
    $UserAnswersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserAnswersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserAnswersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserAnswersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> resultId = const Value.absent(),
                Value<String> questionId = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<String?> selectedOption = const Value.absent(),
              }) => UserAnswersTableCompanion(
                id: id,
                resultId: resultId,
                questionId: questionId,
                value: value,
                selectedOption: selectedOption,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String resultId,
                required String questionId,
                Value<double> value = const Value.absent(),
                Value<String?> selectedOption = const Value.absent(),
              }) => UserAnswersTableCompanion.insert(
                id: id,
                resultId: resultId,
                questionId: questionId,
                value: value,
                selectedOption: selectedOption,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$UserAnswersTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resultId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (resultId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resultId,
                                referencedTable:
                                    $$UserAnswersTableTableReferences
                                        ._resultIdTable(db),
                                referencedColumn:
                                    $$UserAnswersTableTableReferences
                                        ._resultIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$UserAnswersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserAnswersTableTable,
      UserAnswersTableData,
      $$UserAnswersTableTableFilterComposer,
      $$UserAnswersTableTableOrderingComposer,
      $$UserAnswersTableTableAnnotationComposer,
      $$UserAnswersTableTableCreateCompanionBuilder,
      $$UserAnswersTableTableUpdateCompanionBuilder,
      (UserAnswersTableData, $$UserAnswersTableTableReferences),
      UserAnswersTableData,
      PrefetchHooks Function({bool resultId})
    >;
typedef $$FavoritesTableTableCreateCompanionBuilder =
    FavoritesTableCompanion Function({
      Value<int> id,
      required String programId,
      Value<DateTime> createdAt,
    });
typedef $$FavoritesTableTableUpdateCompanionBuilder =
    FavoritesTableCompanion Function({
      Value<int> id,
      Value<String> programId,
      Value<DateTime> createdAt,
    });

final class $$FavoritesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FavoritesTableTable,
          FavoritesTableData
        > {
  $$FavoritesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias(
        $_aliasNameGenerator(db.favoritesTable.programId, db.programs.id),
      );

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<String>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FavoritesTableTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTableTable> {
  $$FavoritesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTableTable> {
  $$FavoritesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTableTable> {
  $$FavoritesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTableTable,
          FavoritesTableData,
          $$FavoritesTableTableFilterComposer,
          $$FavoritesTableTableOrderingComposer,
          $$FavoritesTableTableAnnotationComposer,
          $$FavoritesTableTableCreateCompanionBuilder,
          $$FavoritesTableTableUpdateCompanionBuilder,
          (FavoritesTableData, $$FavoritesTableTableReferences),
          FavoritesTableData,
          PrefetchHooks Function({bool programId})
        > {
  $$FavoritesTableTableTableManager(
    _$AppDatabase db,
    $FavoritesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> programId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FavoritesTableCompanion(
                id: id,
                programId: programId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String programId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => FavoritesTableCompanion.insert(
                id: id,
                programId: programId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FavoritesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (programId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.programId,
                                referencedTable: $$FavoritesTableTableReferences
                                    ._programIdTable(db),
                                referencedColumn:
                                    $$FavoritesTableTableReferences
                                        ._programIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FavoritesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTableTable,
      FavoritesTableData,
      $$FavoritesTableTableFilterComposer,
      $$FavoritesTableTableOrderingComposer,
      $$FavoritesTableTableAnnotationComposer,
      $$FavoritesTableTableCreateCompanionBuilder,
      $$FavoritesTableTableUpdateCompanionBuilder,
      (FavoritesTableData, $$FavoritesTableTableReferences),
      FavoritesTableData,
      PrefetchHooks Function({bool programId})
    >;
typedef $$DraftResponsesTableCreateCompanionBuilder =
    DraftResponsesCompanion Function({
      required String questionId,
      required String value,
      required String valueType,
      Value<int> rowid,
    });
typedef $$DraftResponsesTableUpdateCompanionBuilder =
    DraftResponsesCompanion Function({
      Value<String> questionId,
      Value<String> value,
      Value<String> valueType,
      Value<int> rowid,
    });

class $$DraftResponsesTableFilterComposer
    extends Composer<_$AppDatabase, $DraftResponsesTable> {
  $$DraftResponsesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueType => $composableBuilder(
    column: $table.valueType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DraftResponsesTableOrderingComposer
    extends Composer<_$AppDatabase, $DraftResponsesTable> {
  $$DraftResponsesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueType => $composableBuilder(
    column: $table.valueType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DraftResponsesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DraftResponsesTable> {
  $$DraftResponsesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get valueType =>
      $composableBuilder(column: $table.valueType, builder: (column) => column);
}

class $$DraftResponsesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DraftResponsesTable,
          DraftResponse,
          $$DraftResponsesTableFilterComposer,
          $$DraftResponsesTableOrderingComposer,
          $$DraftResponsesTableAnnotationComposer,
          $$DraftResponsesTableCreateCompanionBuilder,
          $$DraftResponsesTableUpdateCompanionBuilder,
          (
            DraftResponse,
            BaseReferences<_$AppDatabase, $DraftResponsesTable, DraftResponse>,
          ),
          DraftResponse,
          PrefetchHooks Function()
        > {
  $$DraftResponsesTableTableManager(
    _$AppDatabase db,
    $DraftResponsesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DraftResponsesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DraftResponsesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DraftResponsesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> questionId = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> valueType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftResponsesCompanion(
                questionId: questionId,
                value: value,
                valueType: valueType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String questionId,
                required String value,
                required String valueType,
                Value<int> rowid = const Value.absent(),
              }) => DraftResponsesCompanion.insert(
                questionId: questionId,
                value: value,
                valueType: valueType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DraftResponsesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DraftResponsesTable,
      DraftResponse,
      $$DraftResponsesTableFilterComposer,
      $$DraftResponsesTableOrderingComposer,
      $$DraftResponsesTableAnnotationComposer,
      $$DraftResponsesTableCreateCompanionBuilder,
      $$DraftResponsesTableUpdateCompanionBuilder,
      (
        DraftResponse,
        BaseReferences<_$AppDatabase, $DraftResponsesTable, DraftResponse>,
      ),
      DraftResponse,
      PrefetchHooks Function()
    >;
typedef $$KeyValuesTableCreateCompanionBuilder =
    KeyValuesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$KeyValuesTableUpdateCompanionBuilder =
    KeyValuesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$KeyValuesTableFilterComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KeyValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KeyValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KeyValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KeyValuesTable,
          KeyValue,
          $$KeyValuesTableFilterComposer,
          $$KeyValuesTableOrderingComposer,
          $$KeyValuesTableAnnotationComposer,
          $$KeyValuesTableCreateCompanionBuilder,
          $$KeyValuesTableUpdateCompanionBuilder,
          (KeyValue, BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>),
          KeyValue,
          PrefetchHooks Function()
        > {
  $$KeyValuesTableTableManager(_$AppDatabase db, $KeyValuesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KeyValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KeyValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KeyValuesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KeyValuesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => KeyValuesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KeyValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KeyValuesTable,
      KeyValue,
      $$KeyValuesTableFilterComposer,
      $$KeyValuesTableOrderingComposer,
      $$KeyValuesTableAnnotationComposer,
      $$KeyValuesTableCreateCompanionBuilder,
      $$KeyValuesTableUpdateCompanionBuilder,
      (KeyValue, BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>),
      KeyValue,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UniversitiesTableTableManager get universities =>
      $$UniversitiesTableTableManager(_db, _db.universities);
  $$FacultiesTableTableManager get faculties =>
      $$FacultiesTableTableManager(_db, _db.faculties);
  $$ProgramsTableTableManager get programs =>
      $$ProgramsTableTableManager(_db, _db.programs);
  $$QuestionsTableTableTableManager get questionsTable =>
      $$QuestionsTableTableTableManager(_db, _db.questionsTable);
  $$TestResultsTableTableTableManager get testResultsTable =>
      $$TestResultsTableTableTableManager(_db, _db.testResultsTable);
  $$UserAnswersTableTableTableManager get userAnswersTable =>
      $$UserAnswersTableTableTableManager(_db, _db.userAnswersTable);
  $$FavoritesTableTableTableManager get favoritesTable =>
      $$FavoritesTableTableTableManager(_db, _db.favoritesTable);
  $$DraftResponsesTableTableManager get draftResponses =>
      $$DraftResponsesTableTableManager(_db, _db.draftResponses);
  $$KeyValuesTableTableManager get keyValues =>
      $$KeyValuesTableTableManager(_db, _db.keyValues);
}
