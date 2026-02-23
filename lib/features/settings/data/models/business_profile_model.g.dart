// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_profile_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetBusinessProfileModelCollection on Isar {
  IsarCollection<BusinessProfileModel> get businessProfileModels =>
      this.collection();
}

const BusinessProfileModelSchema = CollectionSchema(
  name: r'BusinessProfileModel',
  id: 5258442860494852993,
  properties: {
    r'defaultHourlyRate': PropertySchema(
      id: 0,
      name: r'defaultHourlyRate',
      type: IsarType.double,
    ),
    r'flatRatePercentage': PropertySchema(
      id: 1,
      name: r'flatRatePercentage',
      type: IsarType.double,
    ),
    r'isVatRegistered': PropertySchema(
      id: 2,
      name: r'isVatRegistered',
      type: IsarType.bool,
    ),
    r'name': PropertySchema(
      id: 3,
      name: r'name',
      type: IsarType.string,
    ),
    r'taxYearStart': PropertySchema(
      id: 4,
      name: r'taxYearStart',
      type: IsarType.dateTime,
    ),
    r'type': PropertySchema(
      id: 5,
      name: r'type',
      type: IsarType.string,
    ),
    r'vatNumber': PropertySchema(
      id: 6,
      name: r'vatNumber',
      type: IsarType.string,
    ),
    r'vatScheme': PropertySchema(
      id: 7,
      name: r'vatScheme',
      type: IsarType.string,
    )
  },
  estimateSize: _businessProfileModelEstimateSize,
  serialize: _businessProfileModelSerialize,
  deserialize: _businessProfileModelDeserialize,
  deserializeProp: _businessProfileModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _businessProfileModelGetId,
  getLinks: _businessProfileModelGetLinks,
  attach: _businessProfileModelAttach,
  version: '3.1.0+1',
);

int _businessProfileModelEstimateSize(
  BusinessProfileModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.type.length * 3;
  {
    final value = object.vatNumber;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.vatScheme;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _businessProfileModelSerialize(
  BusinessProfileModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.defaultHourlyRate);
  writer.writeDouble(offsets[1], object.flatRatePercentage);
  writer.writeBool(offsets[2], object.isVatRegistered);
  writer.writeString(offsets[3], object.name);
  writer.writeDateTime(offsets[4], object.taxYearStart);
  writer.writeString(offsets[5], object.type);
  writer.writeString(offsets[6], object.vatNumber);
  writer.writeString(offsets[7], object.vatScheme);
}

BusinessProfileModel _businessProfileModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BusinessProfileModel();
  object.defaultHourlyRate = reader.readDoubleOrNull(offsets[0]);
  object.flatRatePercentage = reader.readDoubleOrNull(offsets[1]);
  object.id = id;
  object.isVatRegistered = reader.readBool(offsets[2]);
  object.name = reader.readString(offsets[3]);
  object.taxYearStart = reader.readDateTime(offsets[4]);
  object.type = reader.readString(offsets[5]);
  object.vatNumber = reader.readStringOrNull(offsets[6]);
  object.vatScheme = reader.readStringOrNull(offsets[7]);
  return object;
}

P _businessProfileModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDoubleOrNull(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _businessProfileModelGetId(BusinessProfileModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _businessProfileModelGetLinks(
    BusinessProfileModel object) {
  return [];
}

void _businessProfileModelAttach(
    IsarCollection<dynamic> col, Id id, BusinessProfileModel object) {
  object.id = id;
}

extension BusinessProfileModelQueryWhereSort
    on QueryBuilder<BusinessProfileModel, BusinessProfileModel, QWhere> {
  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension BusinessProfileModelQueryWhere
    on QueryBuilder<BusinessProfileModel, BusinessProfileModel, QWhereClause> {
  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension BusinessProfileModelQueryFilter on QueryBuilder<BusinessProfileModel,
    BusinessProfileModel, QFilterCondition> {
  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> defaultHourlyRateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'defaultHourlyRate',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> defaultHourlyRateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'defaultHourlyRate',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> defaultHourlyRateEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultHourlyRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> defaultHourlyRateGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultHourlyRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> defaultHourlyRateLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultHourlyRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> defaultHourlyRateBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultHourlyRate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> flatRatePercentageIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'flatRatePercentage',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> flatRatePercentageIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'flatRatePercentage',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> flatRatePercentageEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'flatRatePercentage',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> flatRatePercentageGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'flatRatePercentage',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> flatRatePercentageLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'flatRatePercentage',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> flatRatePercentageBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'flatRatePercentage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> isVatRegisteredEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isVatRegistered',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> taxYearStartEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'taxYearStart',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> taxYearStartGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'taxYearStart',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> taxYearStartLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'taxYearStart',
        value: value,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> taxYearStartBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'taxYearStart',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      typeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      typeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'type',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vatNumber',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vatNumber',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vatNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vatNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vatNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vatNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'vatNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'vatNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      vatNumberContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'vatNumber',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      vatNumberMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'vatNumber',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vatNumber',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatNumberIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'vatNumber',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vatScheme',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vatScheme',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vatScheme',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vatScheme',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vatScheme',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vatScheme',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'vatScheme',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'vatScheme',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      vatSchemeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'vatScheme',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
          QAfterFilterCondition>
      vatSchemeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'vatScheme',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vatScheme',
        value: '',
      ));
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel,
      QAfterFilterCondition> vatSchemeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'vatScheme',
        value: '',
      ));
    });
  }
}

extension BusinessProfileModelQueryObject on QueryBuilder<BusinessProfileModel,
    BusinessProfileModel, QFilterCondition> {}

extension BusinessProfileModelQueryLinks on QueryBuilder<BusinessProfileModel,
    BusinessProfileModel, QFilterCondition> {}

extension BusinessProfileModelQuerySortBy
    on QueryBuilder<BusinessProfileModel, BusinessProfileModel, QSortBy> {
  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByDefaultHourlyRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHourlyRate', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByDefaultHourlyRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHourlyRate', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByFlatRatePercentage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'flatRatePercentage', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByFlatRatePercentageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'flatRatePercentage', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByIsVatRegistered() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVatRegistered', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByIsVatRegisteredDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVatRegistered', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByTaxYearStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYearStart', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByTaxYearStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYearStart', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByVatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatNumber', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByVatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatNumber', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByVatScheme() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatScheme', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      sortByVatSchemeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatScheme', Sort.desc);
    });
  }
}

extension BusinessProfileModelQuerySortThenBy
    on QueryBuilder<BusinessProfileModel, BusinessProfileModel, QSortThenBy> {
  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByDefaultHourlyRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHourlyRate', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByDefaultHourlyRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHourlyRate', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByFlatRatePercentage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'flatRatePercentage', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByFlatRatePercentageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'flatRatePercentage', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByIsVatRegistered() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVatRegistered', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByIsVatRegisteredDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVatRegistered', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByTaxYearStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYearStart', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByTaxYearStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYearStart', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByVatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatNumber', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByVatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatNumber', Sort.desc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByVatScheme() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatScheme', Sort.asc);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QAfterSortBy>
      thenByVatSchemeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vatScheme', Sort.desc);
    });
  }
}

extension BusinessProfileModelQueryWhereDistinct
    on QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct> {
  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByDefaultHourlyRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultHourlyRate');
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByFlatRatePercentage() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'flatRatePercentage');
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByIsVatRegistered() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isVatRegistered');
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByTaxYearStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'taxYearStart');
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByVatNumber({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vatNumber', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BusinessProfileModel, BusinessProfileModel, QDistinct>
      distinctByVatScheme({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vatScheme', caseSensitive: caseSensitive);
    });
  }
}

extension BusinessProfileModelQueryProperty on QueryBuilder<
    BusinessProfileModel, BusinessProfileModel, QQueryProperty> {
  QueryBuilder<BusinessProfileModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<BusinessProfileModel, double?, QQueryOperations>
      defaultHourlyRateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultHourlyRate');
    });
  }

  QueryBuilder<BusinessProfileModel, double?, QQueryOperations>
      flatRatePercentageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'flatRatePercentage');
    });
  }

  QueryBuilder<BusinessProfileModel, bool, QQueryOperations>
      isVatRegisteredProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isVatRegistered');
    });
  }

  QueryBuilder<BusinessProfileModel, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<BusinessProfileModel, DateTime, QQueryOperations>
      taxYearStartProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taxYearStart');
    });
  }

  QueryBuilder<BusinessProfileModel, String, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<BusinessProfileModel, String?, QQueryOperations>
      vatNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vatNumber');
    });
  }

  QueryBuilder<BusinessProfileModel, String?, QQueryOperations>
      vatSchemeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vatScheme');
    });
  }
}
