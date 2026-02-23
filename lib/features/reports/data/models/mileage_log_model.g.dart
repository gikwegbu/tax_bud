// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mileage_log_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetMileageLogModelCollection on Isar {
  IsarCollection<MileageLogModel> get mileageLogModels => this.collection();
}

const MileageLogModelSchema = CollectionSchema(
  name: r'MileageLogModel',
  id: 1912224928079988091,
  properties: {
    r'calculatedAmount': PropertySchema(
      id: 0,
      name: r'calculatedAmount',
      type: IsarType.double,
    ),
    r'date': PropertySchema(
      id: 1,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'fromLocation': PropertySchema(
      id: 2,
      name: r'fromLocation',
      type: IsarType.string,
    ),
    r'miles': PropertySchema(
      id: 3,
      name: r'miles',
      type: IsarType.double,
    ),
    r'purpose': PropertySchema(
      id: 4,
      name: r'purpose',
      type: IsarType.string,
    ),
    r'rateApplied': PropertySchema(
      id: 5,
      name: r'rateApplied',
      type: IsarType.double,
    ),
    r'toLocation': PropertySchema(
      id: 6,
      name: r'toLocation',
      type: IsarType.string,
    )
  },
  estimateSize: _mileageLogModelEstimateSize,
  serialize: _mileageLogModelSerialize,
  deserialize: _mileageLogModelDeserialize,
  deserializeProp: _mileageLogModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _mileageLogModelGetId,
  getLinks: _mileageLogModelGetLinks,
  attach: _mileageLogModelAttach,
  version: '3.1.0+1',
);

int _mileageLogModelEstimateSize(
  MileageLogModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.fromLocation.length * 3;
  bytesCount += 3 + object.purpose.length * 3;
  bytesCount += 3 + object.toLocation.length * 3;
  return bytesCount;
}

void _mileageLogModelSerialize(
  MileageLogModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.calculatedAmount);
  writer.writeDateTime(offsets[1], object.date);
  writer.writeString(offsets[2], object.fromLocation);
  writer.writeDouble(offsets[3], object.miles);
  writer.writeString(offsets[4], object.purpose);
  writer.writeDouble(offsets[5], object.rateApplied);
  writer.writeString(offsets[6], object.toLocation);
}

MileageLogModel _mileageLogModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MileageLogModel();
  object.calculatedAmount = reader.readDouble(offsets[0]);
  object.date = reader.readDateTime(offsets[1]);
  object.fromLocation = reader.readString(offsets[2]);
  object.id = id;
  object.miles = reader.readDouble(offsets[3]);
  object.purpose = reader.readString(offsets[4]);
  object.rateApplied = reader.readDouble(offsets[5]);
  object.toLocation = reader.readString(offsets[6]);
  return object;
}

P _mileageLogModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _mileageLogModelGetId(MileageLogModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _mileageLogModelGetLinks(MileageLogModel object) {
  return [];
}

void _mileageLogModelAttach(
    IsarCollection<dynamic> col, Id id, MileageLogModel object) {
  object.id = id;
}

extension MileageLogModelQueryWhereSort
    on QueryBuilder<MileageLogModel, MileageLogModel, QWhere> {
  QueryBuilder<MileageLogModel, MileageLogModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension MileageLogModelQueryWhere
    on QueryBuilder<MileageLogModel, MileageLogModel, QWhereClause> {
  QueryBuilder<MileageLogModel, MileageLogModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterWhereClause>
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

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterWhereClause> idBetween(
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

extension MileageLogModelQueryFilter
    on QueryBuilder<MileageLogModel, MileageLogModel, QFilterCondition> {
  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      calculatedAmountEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'calculatedAmount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      calculatedAmountGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'calculatedAmount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      calculatedAmountLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'calculatedAmount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      calculatedAmountBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'calculatedAmount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      dateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fromLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fromLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fromLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fromLocation',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fromLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fromLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fromLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fromLocation',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fromLocation',
        value: '',
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      fromLocationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fromLocation',
        value: '',
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      idGreaterThan(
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

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      idLessThan(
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

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      idBetween(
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

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      milesEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'miles',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      milesGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'miles',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      milesLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'miles',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      milesBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'miles',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'purpose',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'purpose',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purpose',
        value: '',
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      purposeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'purpose',
        value: '',
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      rateAppliedEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rateApplied',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      rateAppliedGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rateApplied',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      rateAppliedLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rateApplied',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      rateAppliedBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rateApplied',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'toLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'toLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'toLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'toLocation',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'toLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'toLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'toLocation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'toLocation',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'toLocation',
        value: '',
      ));
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterFilterCondition>
      toLocationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'toLocation',
        value: '',
      ));
    });
  }
}

extension MileageLogModelQueryObject
    on QueryBuilder<MileageLogModel, MileageLogModel, QFilterCondition> {}

extension MileageLogModelQueryLinks
    on QueryBuilder<MileageLogModel, MileageLogModel, QFilterCondition> {}

extension MileageLogModelQuerySortBy
    on QueryBuilder<MileageLogModel, MileageLogModel, QSortBy> {
  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByCalculatedAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedAmount', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByCalculatedAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedAmount', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByFromLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fromLocation', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByFromLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fromLocation', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> sortByMiles() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'miles', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByMilesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'miles', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> sortByPurpose() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByPurposeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByRateApplied() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateApplied', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByRateAppliedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateApplied', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByToLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'toLocation', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      sortByToLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'toLocation', Sort.desc);
    });
  }
}

extension MileageLogModelQuerySortThenBy
    on QueryBuilder<MileageLogModel, MileageLogModel, QSortThenBy> {
  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByCalculatedAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedAmount', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByCalculatedAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculatedAmount', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByFromLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fromLocation', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByFromLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fromLocation', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> thenByMiles() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'miles', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByMilesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'miles', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy> thenByPurpose() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByPurposeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'purpose', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByRateApplied() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateApplied', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByRateAppliedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateApplied', Sort.desc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByToLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'toLocation', Sort.asc);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QAfterSortBy>
      thenByToLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'toLocation', Sort.desc);
    });
  }
}

extension MileageLogModelQueryWhereDistinct
    on QueryBuilder<MileageLogModel, MileageLogModel, QDistinct> {
  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct>
      distinctByCalculatedAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'calculatedAmount');
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct> distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct>
      distinctByFromLocation({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fromLocation', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct> distinctByMiles() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'miles');
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct> distinctByPurpose(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'purpose', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct>
      distinctByRateApplied() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rateApplied');
    });
  }

  QueryBuilder<MileageLogModel, MileageLogModel, QDistinct>
      distinctByToLocation({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'toLocation', caseSensitive: caseSensitive);
    });
  }
}

extension MileageLogModelQueryProperty
    on QueryBuilder<MileageLogModel, MileageLogModel, QQueryProperty> {
  QueryBuilder<MileageLogModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<MileageLogModel, double, QQueryOperations>
      calculatedAmountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'calculatedAmount');
    });
  }

  QueryBuilder<MileageLogModel, DateTime, QQueryOperations> dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<MileageLogModel, String, QQueryOperations>
      fromLocationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fromLocation');
    });
  }

  QueryBuilder<MileageLogModel, double, QQueryOperations> milesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'miles');
    });
  }

  QueryBuilder<MileageLogModel, String, QQueryOperations> purposeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'purpose');
    });
  }

  QueryBuilder<MileageLogModel, double, QQueryOperations>
      rateAppliedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rateApplied');
    });
  }

  QueryBuilder<MileageLogModel, String, QQueryOperations> toLocationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'toLocation');
    });
  }
}
