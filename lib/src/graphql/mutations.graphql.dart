import '../../schema.graphql.dart';
import 'package:gql/ast.dart';

class Variables$Mutation$JoinGame {
  factory Variables$Mutation$JoinGame({
    required String name,
    required String roomID,
  }) =>
      Variables$Mutation$JoinGame._({
        r'name': name,
        r'roomID': roomID,
      });

  Variables$Mutation$JoinGame._(this._$data);

  factory Variables$Mutation$JoinGame.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$roomID = data['roomID'];
    result$data['roomID'] = (l$roomID as String);
    return Variables$Mutation$JoinGame._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  String get roomID => (_$data['roomID'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    final l$roomID = roomID;
    result$data['roomID'] = l$roomID;
    return result$data;
  }

  CopyWith$Variables$Mutation$JoinGame<Variables$Mutation$JoinGame>
      get copyWith => CopyWith$Variables$Mutation$JoinGame(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$JoinGame) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$roomID = roomID;
    final lOther$roomID = other.roomID;
    if (l$roomID != lOther$roomID) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$roomID = roomID;
    return Object.hashAll([
      l$name,
      l$roomID,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$JoinGame<TRes> {
  factory CopyWith$Variables$Mutation$JoinGame(
    Variables$Mutation$JoinGame instance,
    TRes Function(Variables$Mutation$JoinGame) then,
  ) = _CopyWithImpl$Variables$Mutation$JoinGame;

  factory CopyWith$Variables$Mutation$JoinGame.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$JoinGame;

  TRes call({
    String? name,
    String? roomID,
  });
}

class _CopyWithImpl$Variables$Mutation$JoinGame<TRes>
    implements CopyWith$Variables$Mutation$JoinGame<TRes> {
  _CopyWithImpl$Variables$Mutation$JoinGame(
    this._instance,
    this._then,
  );

  final Variables$Mutation$JoinGame _instance;

  final TRes Function(Variables$Mutation$JoinGame) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? roomID = _undefined,
  }) =>
      _then(Variables$Mutation$JoinGame._({
        ..._instance._$data,
        if (name != _undefined && name != null) 'name': (name as String),
        if (roomID != _undefined && roomID != null)
          'roomID': (roomID as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$JoinGame<TRes>
    implements CopyWith$Variables$Mutation$JoinGame<TRes> {
  _CopyWithStubImpl$Variables$Mutation$JoinGame(this._res);

  TRes _res;

  call({
    String? name,
    String? roomID,
  }) =>
      _res;
}

class Mutation$JoinGame {
  Mutation$JoinGame({
    required this.join,
    this.$__typename = 'Mutation',
  });

  factory Mutation$JoinGame.fromJson(Map<String, dynamic> json) {
    final l$join = json['join'];
    final l$$__typename = json['__typename'];
    return Mutation$JoinGame(
      join: (l$join as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String join;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$join = join;
    _resultData['join'] = l$join;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$join = join;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$join,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$JoinGame) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$join = join;
    final lOther$join = other.join;
    if (l$join != lOther$join) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$JoinGame on Mutation$JoinGame {
  CopyWith$Mutation$JoinGame<Mutation$JoinGame> get copyWith =>
      CopyWith$Mutation$JoinGame(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$JoinGame<TRes> {
  factory CopyWith$Mutation$JoinGame(
    Mutation$JoinGame instance,
    TRes Function(Mutation$JoinGame) then,
  ) = _CopyWithImpl$Mutation$JoinGame;

  factory CopyWith$Mutation$JoinGame.stub(TRes res) =
      _CopyWithStubImpl$Mutation$JoinGame;

  TRes call({
    String? join,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$JoinGame<TRes>
    implements CopyWith$Mutation$JoinGame<TRes> {
  _CopyWithImpl$Mutation$JoinGame(
    this._instance,
    this._then,
  );

  final Mutation$JoinGame _instance;

  final TRes Function(Mutation$JoinGame) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? join = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$JoinGame(
        join: join == _undefined || join == null
            ? _instance.join
            : (join as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$JoinGame<TRes>
    implements CopyWith$Mutation$JoinGame<TRes> {
  _CopyWithStubImpl$Mutation$JoinGame(this._res);

  TRes _res;

  call({
    String? join,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationJoinGame = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'JoinGame'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'name')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'roomID')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'join'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'name'),
            value: VariableNode(name: NameNode(value: 'name')),
          ),
          ArgumentNode(
            name: NameNode(value: 'roomID'),
            value: VariableNode(name: NameNode(value: 'roomID')),
          ),
        ],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Mutation$StartGame {
  Mutation$StartGame({
    required this.startGame,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StartGame.fromJson(Map<String, dynamic> json) {
    final l$startGame = json['startGame'];
    final l$$__typename = json['__typename'];
    return Mutation$StartGame(
      startGame: (l$startGame as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool startGame;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$startGame = startGame;
    _resultData['startGame'] = l$startGame;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$startGame = startGame;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$startGame,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$StartGame) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$startGame = startGame;
    final lOther$startGame = other.startGame;
    if (l$startGame != lOther$startGame) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$StartGame on Mutation$StartGame {
  CopyWith$Mutation$StartGame<Mutation$StartGame> get copyWith =>
      CopyWith$Mutation$StartGame(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$StartGame<TRes> {
  factory CopyWith$Mutation$StartGame(
    Mutation$StartGame instance,
    TRes Function(Mutation$StartGame) then,
  ) = _CopyWithImpl$Mutation$StartGame;

  factory CopyWith$Mutation$StartGame.stub(TRes res) =
      _CopyWithStubImpl$Mutation$StartGame;

  TRes call({
    bool? startGame,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$StartGame<TRes>
    implements CopyWith$Mutation$StartGame<TRes> {
  _CopyWithImpl$Mutation$StartGame(
    this._instance,
    this._then,
  );

  final Mutation$StartGame _instance;

  final TRes Function(Mutation$StartGame) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? startGame = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$StartGame(
        startGame: startGame == _undefined || startGame == null
            ? _instance.startGame
            : (startGame as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$StartGame<TRes>
    implements CopyWith$Mutation$StartGame<TRes> {
  _CopyWithStubImpl$Mutation$StartGame(this._res);

  TRes _res;

  call({
    bool? startGame,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationStartGame = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'StartGame'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'startGame'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Variables$Mutation$Move {
  factory Variables$Mutation$Move({
    required String cardId,
    required Enum$Color cardColor,
  }) =>
      Variables$Mutation$Move._({
        r'cardId': cardId,
        r'cardColor': cardColor,
      });

  Variables$Mutation$Move._(this._$data);

  factory Variables$Mutation$Move.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$cardId = data['cardId'];
    result$data['cardId'] = (l$cardId as String);
    final l$cardColor = data['cardColor'];
    result$data['cardColor'] = fromJson$Enum$Color((l$cardColor as String));
    return Variables$Mutation$Move._(result$data);
  }

  Map<String, dynamic> _$data;

  String get cardId => (_$data['cardId'] as String);

  Enum$Color get cardColor => (_$data['cardColor'] as Enum$Color);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$cardId = cardId;
    result$data['cardId'] = l$cardId;
    final l$cardColor = cardColor;
    result$data['cardColor'] = toJson$Enum$Color(l$cardColor);
    return result$data;
  }

  CopyWith$Variables$Mutation$Move<Variables$Mutation$Move> get copyWith =>
      CopyWith$Variables$Mutation$Move(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$Move) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cardId = cardId;
    final lOther$cardId = other.cardId;
    if (l$cardId != lOther$cardId) {
      return false;
    }
    final l$cardColor = cardColor;
    final lOther$cardColor = other.cardColor;
    if (l$cardColor != lOther$cardColor) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$cardId = cardId;
    final l$cardColor = cardColor;
    return Object.hashAll([
      l$cardId,
      l$cardColor,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$Move<TRes> {
  factory CopyWith$Variables$Mutation$Move(
    Variables$Mutation$Move instance,
    TRes Function(Variables$Mutation$Move) then,
  ) = _CopyWithImpl$Variables$Mutation$Move;

  factory CopyWith$Variables$Mutation$Move.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$Move;

  TRes call({
    String? cardId,
    Enum$Color? cardColor,
  });
}

class _CopyWithImpl$Variables$Mutation$Move<TRes>
    implements CopyWith$Variables$Mutation$Move<TRes> {
  _CopyWithImpl$Variables$Mutation$Move(
    this._instance,
    this._then,
  );

  final Variables$Mutation$Move _instance;

  final TRes Function(Variables$Mutation$Move) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cardId = _undefined,
    Object? cardColor = _undefined,
  }) =>
      _then(Variables$Mutation$Move._({
        ..._instance._$data,
        if (cardId != _undefined && cardId != null)
          'cardId': (cardId as String),
        if (cardColor != _undefined && cardColor != null)
          'cardColor': (cardColor as Enum$Color),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$Move<TRes>
    implements CopyWith$Variables$Mutation$Move<TRes> {
  _CopyWithStubImpl$Variables$Mutation$Move(this._res);

  TRes _res;

  call({
    String? cardId,
    Enum$Color? cardColor,
  }) =>
      _res;
}

class Mutation$Move {
  Mutation$Move({
    required this.move,
    this.$__typename = 'Mutation',
  });

  factory Mutation$Move.fromJson(Map<String, dynamic> json) {
    final l$move = json['move'];
    final l$$__typename = json['__typename'];
    return Mutation$Move(
      move: (l$move as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool move;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$move = move;
    _resultData['move'] = l$move;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$move = move;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$move,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$Move) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$move = move;
    final lOther$move = other.move;
    if (l$move != lOther$move) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$Move on Mutation$Move {
  CopyWith$Mutation$Move<Mutation$Move> get copyWith => CopyWith$Mutation$Move(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$Move<TRes> {
  factory CopyWith$Mutation$Move(
    Mutation$Move instance,
    TRes Function(Mutation$Move) then,
  ) = _CopyWithImpl$Mutation$Move;

  factory CopyWith$Mutation$Move.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Move;

  TRes call({
    bool? move,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$Move<TRes>
    implements CopyWith$Mutation$Move<TRes> {
  _CopyWithImpl$Mutation$Move(
    this._instance,
    this._then,
  );

  final Mutation$Move _instance;

  final TRes Function(Mutation$Move) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? move = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$Move(
        move: move == _undefined || move == null
            ? _instance.move
            : (move as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$Move<TRes>
    implements CopyWith$Mutation$Move<TRes> {
  _CopyWithStubImpl$Mutation$Move(this._res);

  TRes _res;

  call({
    bool? move,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationMove = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'Move'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'cardId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'cardColor')),
        type: NamedTypeNode(
          name: NameNode(value: 'Color'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'move'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'cardId'),
            value: VariableNode(name: NameNode(value: 'cardId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'cardColor'),
            value: VariableNode(name: NameNode(value: 'cardColor')),
          ),
        ],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Mutation$PickCard {
  Mutation$PickCard({
    required this.pickCard,
    this.$__typename = 'Mutation',
  });

  factory Mutation$PickCard.fromJson(Map<String, dynamic> json) {
    final l$pickCard = json['pickCard'];
    final l$$__typename = json['__typename'];
    return Mutation$PickCard(
      pickCard: (l$pickCard as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool pickCard;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pickCard = pickCard;
    _resultData['pickCard'] = l$pickCard;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pickCard = pickCard;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pickCard,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$PickCard) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pickCard = pickCard;
    final lOther$pickCard = other.pickCard;
    if (l$pickCard != lOther$pickCard) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$PickCard on Mutation$PickCard {
  CopyWith$Mutation$PickCard<Mutation$PickCard> get copyWith =>
      CopyWith$Mutation$PickCard(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$PickCard<TRes> {
  factory CopyWith$Mutation$PickCard(
    Mutation$PickCard instance,
    TRes Function(Mutation$PickCard) then,
  ) = _CopyWithImpl$Mutation$PickCard;

  factory CopyWith$Mutation$PickCard.stub(TRes res) =
      _CopyWithStubImpl$Mutation$PickCard;

  TRes call({
    bool? pickCard,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$PickCard<TRes>
    implements CopyWith$Mutation$PickCard<TRes> {
  _CopyWithImpl$Mutation$PickCard(
    this._instance,
    this._then,
  );

  final Mutation$PickCard _instance;

  final TRes Function(Mutation$PickCard) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pickCard = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$PickCard(
        pickCard: pickCard == _undefined || pickCard == null
            ? _instance.pickCard
            : (pickCard as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$PickCard<TRes>
    implements CopyWith$Mutation$PickCard<TRes> {
  _CopyWithStubImpl$Mutation$PickCard(this._res);

  TRes _res;

  call({
    bool? pickCard,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationPickCard = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'PickCard'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'pickCard'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Mutation$KeepCard {
  Mutation$KeepCard({
    required this.keepCard,
    this.$__typename = 'Mutation',
  });

  factory Mutation$KeepCard.fromJson(Map<String, dynamic> json) {
    final l$keepCard = json['keepCard'];
    final l$$__typename = json['__typename'];
    return Mutation$KeepCard(
      keepCard: (l$keepCard as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool keepCard;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$keepCard = keepCard;
    _resultData['keepCard'] = l$keepCard;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$keepCard = keepCard;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$keepCard,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$KeepCard) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$keepCard = keepCard;
    final lOther$keepCard = other.keepCard;
    if (l$keepCard != lOther$keepCard) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$KeepCard on Mutation$KeepCard {
  CopyWith$Mutation$KeepCard<Mutation$KeepCard> get copyWith =>
      CopyWith$Mutation$KeepCard(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$KeepCard<TRes> {
  factory CopyWith$Mutation$KeepCard(
    Mutation$KeepCard instance,
    TRes Function(Mutation$KeepCard) then,
  ) = _CopyWithImpl$Mutation$KeepCard;

  factory CopyWith$Mutation$KeepCard.stub(TRes res) =
      _CopyWithStubImpl$Mutation$KeepCard;

  TRes call({
    bool? keepCard,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$KeepCard<TRes>
    implements CopyWith$Mutation$KeepCard<TRes> {
  _CopyWithImpl$Mutation$KeepCard(
    this._instance,
    this._then,
  );

  final Mutation$KeepCard _instance;

  final TRes Function(Mutation$KeepCard) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? keepCard = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$KeepCard(
        keepCard: keepCard == _undefined || keepCard == null
            ? _instance.keepCard
            : (keepCard as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$KeepCard<TRes>
    implements CopyWith$Mutation$KeepCard<TRes> {
  _CopyWithStubImpl$Mutation$KeepCard(this._res);

  TRes _res;

  call({
    bool? keepCard,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationKeepCard = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'KeepCard'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'keepCard'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Mutation$RestartGame {
  Mutation$RestartGame({
    required this.restart,
    this.$__typename = 'Mutation',
  });

  factory Mutation$RestartGame.fromJson(Map<String, dynamic> json) {
    final l$restart = json['restart'];
    final l$$__typename = json['__typename'];
    return Mutation$RestartGame(
      restart: (l$restart as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool restart;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$restart = restart;
    _resultData['restart'] = l$restart;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$restart = restart;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$restart,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$RestartGame) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$restart = restart;
    final lOther$restart = other.restart;
    if (l$restart != lOther$restart) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$RestartGame on Mutation$RestartGame {
  CopyWith$Mutation$RestartGame<Mutation$RestartGame> get copyWith =>
      CopyWith$Mutation$RestartGame(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$RestartGame<TRes> {
  factory CopyWith$Mutation$RestartGame(
    Mutation$RestartGame instance,
    TRes Function(Mutation$RestartGame) then,
  ) = _CopyWithImpl$Mutation$RestartGame;

  factory CopyWith$Mutation$RestartGame.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RestartGame;

  TRes call({
    bool? restart,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RestartGame<TRes>
    implements CopyWith$Mutation$RestartGame<TRes> {
  _CopyWithImpl$Mutation$RestartGame(
    this._instance,
    this._then,
  );

  final Mutation$RestartGame _instance;

  final TRes Function(Mutation$RestartGame) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? restart = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$RestartGame(
        restart: restart == _undefined || restart == null
            ? _instance.restart
            : (restart as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$RestartGame<TRes>
    implements CopyWith$Mutation$RestartGame<TRes> {
  _CopyWithStubImpl$Mutation$RestartGame(this._res);

  TRes _res;

  call({
    bool? restart,
    String? $__typename,
  }) =>
      _res;
}

const documentNodeMutationRestartGame = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'RestartGame'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'restart'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Mutation$CreateRoom {
  Mutation$CreateRoom({
    required this.createRoom,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreateRoom.fromJson(Map<String, dynamic> json) {
    final l$createRoom = json['createRoom'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateRoom(
      createRoom: Mutation$CreateRoom$createRoom.fromJson(
          (l$createRoom as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CreateRoom$createRoom createRoom;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createRoom = createRoom;
    _resultData['createRoom'] = l$createRoom.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createRoom = createRoom;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createRoom,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$CreateRoom) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createRoom = createRoom;
    final lOther$createRoom = other.createRoom;
    if (l$createRoom != lOther$createRoom) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$CreateRoom on Mutation$CreateRoom {
  CopyWith$Mutation$CreateRoom<Mutation$CreateRoom> get copyWith =>
      CopyWith$Mutation$CreateRoom(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CreateRoom<TRes> {
  factory CopyWith$Mutation$CreateRoom(
    Mutation$CreateRoom instance,
    TRes Function(Mutation$CreateRoom) then,
  ) = _CopyWithImpl$Mutation$CreateRoom;

  factory CopyWith$Mutation$CreateRoom.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateRoom;

  TRes call({
    Mutation$CreateRoom$createRoom? createRoom,
    String? $__typename,
  });
  CopyWith$Mutation$CreateRoom$createRoom<TRes> get createRoom;
}

class _CopyWithImpl$Mutation$CreateRoom<TRes>
    implements CopyWith$Mutation$CreateRoom<TRes> {
  _CopyWithImpl$Mutation$CreateRoom(
    this._instance,
    this._then,
  );

  final Mutation$CreateRoom _instance;

  final TRes Function(Mutation$CreateRoom) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createRoom = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CreateRoom(
        createRoom: createRoom == _undefined || createRoom == null
            ? _instance.createRoom
            : (createRoom as Mutation$CreateRoom$createRoom),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$CreateRoom$createRoom<TRes> get createRoom {
    final local$createRoom = _instance.createRoom;
    return CopyWith$Mutation$CreateRoom$createRoom(
        local$createRoom, (e) => call(createRoom: e));
  }
}

class _CopyWithStubImpl$Mutation$CreateRoom<TRes>
    implements CopyWith$Mutation$CreateRoom<TRes> {
  _CopyWithStubImpl$Mutation$CreateRoom(this._res);

  TRes _res;

  call({
    Mutation$CreateRoom$createRoom? createRoom,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$CreateRoom$createRoom<TRes> get createRoom =>
      CopyWith$Mutation$CreateRoom$createRoom.stub(_res);
}

const documentNodeMutationCreateRoom = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'CreateRoom'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'createRoom'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'id'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ]),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);

class Mutation$CreateRoom$createRoom {
  Mutation$CreateRoom$createRoom({
    required this.id,
    this.$__typename = 'Room',
  });

  factory Mutation$CreateRoom$createRoom.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateRoom$createRoom(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$CreateRoom$createRoom) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$CreateRoom$createRoom
    on Mutation$CreateRoom$createRoom {
  CopyWith$Mutation$CreateRoom$createRoom<Mutation$CreateRoom$createRoom>
      get copyWith => CopyWith$Mutation$CreateRoom$createRoom(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$CreateRoom$createRoom<TRes> {
  factory CopyWith$Mutation$CreateRoom$createRoom(
    Mutation$CreateRoom$createRoom instance,
    TRes Function(Mutation$CreateRoom$createRoom) then,
  ) = _CopyWithImpl$Mutation$CreateRoom$createRoom;

  factory CopyWith$Mutation$CreateRoom$createRoom.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateRoom$createRoom;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateRoom$createRoom<TRes>
    implements CopyWith$Mutation$CreateRoom$createRoom<TRes> {
  _CopyWithImpl$Mutation$CreateRoom$createRoom(
    this._instance,
    this._then,
  );

  final Mutation$CreateRoom$createRoom _instance;

  final TRes Function(Mutation$CreateRoom$createRoom) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CreateRoom$createRoom(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$CreateRoom$createRoom<TRes>
    implements CopyWith$Mutation$CreateRoom$createRoom<TRes> {
  _CopyWithStubImpl$Mutation$CreateRoom$createRoom(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
