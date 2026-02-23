// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vat_return_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetVATReturnModelCollection on Isar {
  IsarCollection<VATReturnModel> get vATReturnModels => this.collection();
}

const VATReturnModelSchema = CollectionSchema(
  name: r'VATReturnModel',
  id: -7232226948948846917,
  properties: {
    r'box1': PropertySchema(
      id: 0,
      name: r'box1',
      type: IsarType.double,
    ),
    r'box2': PropertySchema(
      id: 1,
      name: r'box2',
      type: IsarType.double,
    ),
    r'box3': PropertySchema(
      id: 2,
      name: r'box3',
      type: IsarType.double,
    ),
    r'box4': PropertySchema(
      id: 3,
      name: r'box4',
      type: IsarType.double,
    ),
    r'box5': PropertySchema(
      id: 4,
      name: r'box5',
      type: IsarType.double,
    ),
    r'box6': PropertySchema(
      id: 5,
      name: r'box6',
      type: IsarType.double,
    ),
    r'box7': PropertySchema(
      id: 6,
      name: r'box7',
      type: IsarType.double,
    ),
    r'box8': PropertySchema(
      id: 7,
      name: r'box8',
      type: IsarType.double,
    ),
    r'box9': PropertySchema(
      id: 8,
      name: r'box9',
      type: IsarType.double,
    ),
    r'pdfPath': PropertySchema(
      id: 9,
      name: r'pdfPath',
      type: IsarType.string,
    ),
    r'period': PropertySchema(
      id: 10,
      name: r'period',
      type: IsarType.long,
    ),
    r'status': PropertySchema(
      id: 11,
      name: r'status',
      type: IsarType.string,
    ),
    r'submittedAt': PropertySchema(
      id: 12,
      name: r'submittedAt',
      type: IsarType.dateTime,
    ),
    r'taxYear': PropertySchema(
      id: 13,
      name: r'taxYear',
      type: IsarType.string,
    )
  },
  estimateSize: _vATReturnModelEstimateSize,
  serialize: _vATReturnModelSerialize,
  deserialize: _vATReturnModelDeserialize,
  deserializeProp: _vATReturnModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _vATReturnModelGetId,
  getLinks: _vATReturnModelGetLinks,
  attach: _vATReturnModelAttach,
  version: '3.1.0+1',
);

int _vATReturnModelEstimateSize(
  VATReturnModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.pdfPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.taxYear.length * 3;
  return bytesCount;
}

void _vATReturnModelSerialize(
  VATReturnModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.box1);
  writer.writeDouble(offsets[1], object.box2);
  writer.writeDouble(offsets[2], object.box3);
  writer.writeDouble(offsets[3], object.box4);
  writer.writeDouble(offsets[4], object.box5);
  writer.writeDouble(offsets[5], object.box6);
  writer.writeDouble(offsets[6], object.box7);
  writer.writeDouble(offsets[7], object.box8);
  writer.writeDouble(offsets[8], object.box9);
  writer.writeString(offsets[9], object.pdfPath);
  writer.writeLong(offsets[10], object.period);
  writer.writeString(offsets[11], object.status);
  writer.writeDateTime(offsets[12], object.submittedAt);
  writer.writeString(offsets[13], object.taxYear);
}

VATReturnModel _vATReturnModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = VATReturnModel();
  object.box1 = reader.readDouble(offsets[0]);
  object.box2 = reader.readDouble(offsets[1]);
  object.box3 = reader.readDouble(offsets[2]);
  object.box4 = reader.readDouble(offsets[3]);
  object.box5 = reader.readDouble(offsets[4]);
  object.box6 = reader.readDouble(offsets[5]);
  object.box7 = reader.readDouble(offsets[6]);
  object.box8 = reader.readDouble(offsets[7]);
  object.box9 = reader.readDouble(offsets[8]);
  object.id = id;
  object.pdfPath = reader.readStringOrNull(offsets[9]);
  object.period = reader.readLong(offsets[10]);
  object.status = reader.readString(offsets[11]);
  object.submittedAt = reader.readDateTimeOrNull(offsets[12]);
  object.taxYear = reader.readString(offsets[13]);
  return object;
}

P _vATReturnModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _vATReturnModelGetId(VATReturnModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _vATReturnModelGetLinks(VATReturnModel object) {
  return [];
}

void _vATReturnModelAttach(
    IsarCollection<dynamic> col, Id id, VATReturnModel object) {
  object.id = id;
}

extension VATReturnModelQueryWhereSort
    on QueryBuilder<VATReturnModel, VATReturnModel, QWhere> {
  QueryBuilder<VATReturnModel, VATReturnModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension VATReturnModelQueryWhere
    on QueryBuilder<VATReturnModel, VATReturnModel, QWhereClause> {
  QueryBuilder<VATReturnModel, VATReturnModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterWhereClause> idBetween(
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

extension VATReturnModelQueryFilter
    on QueryBuilder<VATReturnModel, VATReturnModel, QFilterCondition> {
  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box1EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box1',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box1GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box1',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box1LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box1',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box1Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box1',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box2EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box2',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box2GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box2',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box2LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box2',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box2Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box2',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box3EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box3',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box3GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box3',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box3LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box3',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box3Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box3',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box4EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box4',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box4GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box4',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box4LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box4',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box4Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box4',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box5EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box5',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box5GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box5',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box5LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box5',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box5Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box5',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box6EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box6',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box6GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box6',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box6LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box6',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box6Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box6',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box7EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box7',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box7GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box7',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box7LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box7',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box7Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box7',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box8EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box8',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box8GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box8',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box8LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box8',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box8Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box8',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box9EqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'box9',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box9GreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'box9',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box9LessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'box9',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      box9Between(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'box9',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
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

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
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

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition> idBetween(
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

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'pdfPath',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'pdfPath',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pdfPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pdfPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pdfPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pdfPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pdfPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pdfPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pdfPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pdfPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pdfPath',
        value: '',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      pdfPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pdfPath',
        value: '',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      periodEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'period',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      periodGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'period',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      periodLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'period',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      periodBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'period',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      submittedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'submittedAt',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      submittedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'submittedAt',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      submittedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'submittedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      submittedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'submittedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      submittedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'submittedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      submittedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'submittedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'taxYear',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'taxYear',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'taxYear',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'taxYear',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'taxYear',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'taxYear',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'taxYear',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'taxYear',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'taxYear',
        value: '',
      ));
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterFilterCondition>
      taxYearIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'taxYear',
        value: '',
      ));
    });
  }
}

extension VATReturnModelQueryObject
    on QueryBuilder<VATReturnModel, VATReturnModel, QFilterCondition> {}

extension VATReturnModelQueryLinks
    on QueryBuilder<VATReturnModel, VATReturnModel, QFilterCondition> {}

extension VATReturnModelQuerySortBy
    on QueryBuilder<VATReturnModel, VATReturnModel, QSortBy> {
  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox1() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box1', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox1Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box1', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox2() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box2', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox2Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box2', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox3() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box3', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox3Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box3', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox4() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box4', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox4Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box4', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox5() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box5', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox5Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box5', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox6() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box6', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox6Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box6', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox7() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box7', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox7Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box7', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox8() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box8', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox8Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box8', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox9() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box9', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByBox9Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box9', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByPdfPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pdfPath', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      sortByPdfPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pdfPath', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'period', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      sortByPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'period', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      sortBySubmittedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'submittedAt', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      sortBySubmittedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'submittedAt', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> sortByTaxYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYear', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      sortByTaxYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYear', Sort.desc);
    });
  }
}

extension VATReturnModelQuerySortThenBy
    on QueryBuilder<VATReturnModel, VATReturnModel, QSortThenBy> {
  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox1() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box1', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox1Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box1', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox2() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box2', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox2Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box2', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox3() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box3', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox3Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box3', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox4() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box4', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox4Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box4', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox5() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box5', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox5Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box5', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox6() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box6', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox6Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box6', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox7() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box7', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox7Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box7', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox8() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box8', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox8Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box8', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox9() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box9', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByBox9Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'box9', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByPdfPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pdfPath', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      thenByPdfPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pdfPath', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'period', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      thenByPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'period', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      thenBySubmittedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'submittedAt', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      thenBySubmittedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'submittedAt', Sort.desc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy> thenByTaxYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYear', Sort.asc);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QAfterSortBy>
      thenByTaxYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxYear', Sort.desc);
    });
  }
}

extension VATReturnModelQueryWhereDistinct
    on QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> {
  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox1() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box1');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox2() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box2');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox3() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box3');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox4() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box4');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox5() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box5');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox6() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box6');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox7() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box7');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox8() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box8');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByBox9() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'box9');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByPdfPath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pdfPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'period');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct>
      distinctBySubmittedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'submittedAt');
    });
  }

  QueryBuilder<VATReturnModel, VATReturnModel, QDistinct> distinctByTaxYear(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'taxYear', caseSensitive: caseSensitive);
    });
  }
}

extension VATReturnModelQueryProperty
    on QueryBuilder<VATReturnModel, VATReturnModel, QQueryProperty> {
  QueryBuilder<VATReturnModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box1Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box1');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box2Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box2');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box3Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box3');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box4Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box4');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box5Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box5');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box6Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box6');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box7Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box7');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box8Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box8');
    });
  }

  QueryBuilder<VATReturnModel, double, QQueryOperations> box9Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'box9');
    });
  }

  QueryBuilder<VATReturnModel, String?, QQueryOperations> pdfPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pdfPath');
    });
  }

  QueryBuilder<VATReturnModel, int, QQueryOperations> periodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'period');
    });
  }

  QueryBuilder<VATReturnModel, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<VATReturnModel, DateTime?, QQueryOperations>
      submittedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'submittedAt');
    });
  }

  QueryBuilder<VATReturnModel, String, QQueryOperations> taxYearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taxYear');
    });
  }
}
