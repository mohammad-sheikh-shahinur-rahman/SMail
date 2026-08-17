// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imapServerMeta = const VerificationMeta(
    'imapServer',
  );
  @override
  late final GeneratedColumn<String> imapServer = GeneratedColumn<String>(
    'imap_server',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imapPortMeta = const VerificationMeta(
    'imapPort',
  );
  @override
  late final GeneratedColumn<int> imapPort = GeneratedColumn<int>(
    'imap_port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _smtpServerMeta = const VerificationMeta(
    'smtpServer',
  );
  @override
  late final GeneratedColumn<String> smtpServer = GeneratedColumn<String>(
    'smtp_server',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _smtpPortMeta = const VerificationMeta(
    'smtpPort',
  );
  @override
  late final GeneratedColumn<int> smtpPort = GeneratedColumn<int>(
    'smtp_port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signatureMeta = const VerificationMeta(
    'signature',
  );
  @override
  late final GeneratedColumn<String> signature = GeneratedColumn<String>(
    'signature',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    email,
    name,
    imapServer,
    imapPort,
    smtpServer,
    smtpPort,
    signature,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('imap_server')) {
      context.handle(
        _imapServerMeta,
        imapServer.isAcceptableOrUnknown(data['imap_server']!, _imapServerMeta),
      );
    } else if (isInserting) {
      context.missing(_imapServerMeta);
    }
    if (data.containsKey('imap_port')) {
      context.handle(
        _imapPortMeta,
        imapPort.isAcceptableOrUnknown(data['imap_port']!, _imapPortMeta),
      );
    } else if (isInserting) {
      context.missing(_imapPortMeta);
    }
    if (data.containsKey('smtp_server')) {
      context.handle(
        _smtpServerMeta,
        smtpServer.isAcceptableOrUnknown(data['smtp_server']!, _smtpServerMeta),
      );
    } else if (isInserting) {
      context.missing(_smtpServerMeta);
    }
    if (data.containsKey('smtp_port')) {
      context.handle(
        _smtpPortMeta,
        smtpPort.isAcceptableOrUnknown(data['smtp_port']!, _smtpPortMeta),
      );
    } else if (isInserting) {
      context.missing(_smtpPortMeta);
    }
    if (data.containsKey('signature')) {
      context.handle(
        _signatureMeta,
        signature.isAcceptableOrUnknown(data['signature']!, _signatureMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imapServer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imap_server'],
      )!,
      imapPort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imap_port'],
      )!,
      smtpServer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}smtp_server'],
      )!,
      smtpPort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}smtp_port'],
      )!,
      signature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature'],
      ),
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final int id;
  final String email;
  final String name;
  final String imapServer;
  final int imapPort;
  final String smtpServer;
  final int smtpPort;
  final String? signature;
  const Account({
    required this.id,
    required this.email,
    required this.name,
    required this.imapServer,
    required this.imapPort,
    required this.smtpServer,
    required this.smtpPort,
    this.signature,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['email'] = Variable<String>(email);
    map['name'] = Variable<String>(name);
    map['imap_server'] = Variable<String>(imapServer);
    map['imap_port'] = Variable<int>(imapPort);
    map['smtp_server'] = Variable<String>(smtpServer);
    map['smtp_port'] = Variable<int>(smtpPort);
    if (!nullToAbsent || signature != null) {
      map['signature'] = Variable<String>(signature);
    }
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      email: Value(email),
      name: Value(name),
      imapServer: Value(imapServer),
      imapPort: Value(imapPort),
      smtpServer: Value(smtpServer),
      smtpPort: Value(smtpPort),
      signature: signature == null && nullToAbsent
          ? const Value.absent()
          : Value(signature),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<int>(json['id']),
      email: serializer.fromJson<String>(json['email']),
      name: serializer.fromJson<String>(json['name']),
      imapServer: serializer.fromJson<String>(json['imapServer']),
      imapPort: serializer.fromJson<int>(json['imapPort']),
      smtpServer: serializer.fromJson<String>(json['smtpServer']),
      smtpPort: serializer.fromJson<int>(json['smtpPort']),
      signature: serializer.fromJson<String?>(json['signature']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'email': serializer.toJson<String>(email),
      'name': serializer.toJson<String>(name),
      'imapServer': serializer.toJson<String>(imapServer),
      'imapPort': serializer.toJson<int>(imapPort),
      'smtpServer': serializer.toJson<String>(smtpServer),
      'smtpPort': serializer.toJson<int>(smtpPort),
      'signature': serializer.toJson<String?>(signature),
    };
  }

  Account copyWith({
    int? id,
    String? email,
    String? name,
    String? imapServer,
    int? imapPort,
    String? smtpServer,
    int? smtpPort,
    Value<String?> signature = const Value.absent(),
  }) => Account(
    id: id ?? this.id,
    email: email ?? this.email,
    name: name ?? this.name,
    imapServer: imapServer ?? this.imapServer,
    imapPort: imapPort ?? this.imapPort,
    smtpServer: smtpServer ?? this.smtpServer,
    smtpPort: smtpPort ?? this.smtpPort,
    signature: signature.present ? signature.value : this.signature,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      name: data.name.present ? data.name.value : this.name,
      imapServer: data.imapServer.present
          ? data.imapServer.value
          : this.imapServer,
      imapPort: data.imapPort.present ? data.imapPort.value : this.imapPort,
      smtpServer: data.smtpServer.present
          ? data.smtpServer.value
          : this.smtpServer,
      smtpPort: data.smtpPort.present ? data.smtpPort.value : this.smtpPort,
      signature: data.signature.present ? data.signature.value : this.signature,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('name: $name, ')
          ..write('imapServer: $imapServer, ')
          ..write('imapPort: $imapPort, ')
          ..write('smtpServer: $smtpServer, ')
          ..write('smtpPort: $smtpPort, ')
          ..write('signature: $signature')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    email,
    name,
    imapServer,
    imapPort,
    smtpServer,
    smtpPort,
    signature,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.email == this.email &&
          other.name == this.name &&
          other.imapServer == this.imapServer &&
          other.imapPort == this.imapPort &&
          other.smtpServer == this.smtpServer &&
          other.smtpPort == this.smtpPort &&
          other.signature == this.signature);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<int> id;
  final Value<String> email;
  final Value<String> name;
  final Value<String> imapServer;
  final Value<int> imapPort;
  final Value<String> smtpServer;
  final Value<int> smtpPort;
  final Value<String?> signature;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.name = const Value.absent(),
    this.imapServer = const Value.absent(),
    this.imapPort = const Value.absent(),
    this.smtpServer = const Value.absent(),
    this.smtpPort = const Value.absent(),
    this.signature = const Value.absent(),
  });
  AccountsCompanion.insert({
    this.id = const Value.absent(),
    required String email,
    required String name,
    required String imapServer,
    required int imapPort,
    required String smtpServer,
    required int smtpPort,
    this.signature = const Value.absent(),
  }) : email = Value(email),
       name = Value(name),
       imapServer = Value(imapServer),
       imapPort = Value(imapPort),
       smtpServer = Value(smtpServer),
       smtpPort = Value(smtpPort);
  static Insertable<Account> custom({
    Expression<int>? id,
    Expression<String>? email,
    Expression<String>? name,
    Expression<String>? imapServer,
    Expression<int>? imapPort,
    Expression<String>? smtpServer,
    Expression<int>? smtpPort,
    Expression<String>? signature,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (name != null) 'name': name,
      if (imapServer != null) 'imap_server': imapServer,
      if (imapPort != null) 'imap_port': imapPort,
      if (smtpServer != null) 'smtp_server': smtpServer,
      if (smtpPort != null) 'smtp_port': smtpPort,
      if (signature != null) 'signature': signature,
    });
  }

  AccountsCompanion copyWith({
    Value<int>? id,
    Value<String>? email,
    Value<String>? name,
    Value<String>? imapServer,
    Value<int>? imapPort,
    Value<String>? smtpServer,
    Value<int>? smtpPort,
    Value<String?>? signature,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      imapServer: imapServer ?? this.imapServer,
      imapPort: imapPort ?? this.imapPort,
      smtpServer: smtpServer ?? this.smtpServer,
      smtpPort: smtpPort ?? this.smtpPort,
      signature: signature ?? this.signature,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imapServer.present) {
      map['imap_server'] = Variable<String>(imapServer.value);
    }
    if (imapPort.present) {
      map['imap_port'] = Variable<int>(imapPort.value);
    }
    if (smtpServer.present) {
      map['smtp_server'] = Variable<String>(smtpServer.value);
    }
    if (smtpPort.present) {
      map['smtp_port'] = Variable<int>(smtpPort.value);
    }
    if (signature.present) {
      map['signature'] = Variable<String>(signature.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('name: $name, ')
          ..write('imapServer: $imapServer, ')
          ..write('imapPort: $imapPort, ')
          ..write('smtpServer: $smtpServer, ')
          ..write('smtpPort: $smtpPort, ')
          ..write('signature: $signature')
          ..write(')'))
        .toString();
  }
}

class $CachedEmailsTable extends CachedEmails
    with TableInfo<$CachedEmailsTable, CachedEmail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedEmailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _fromNameMeta = const VerificationMeta(
    'fromName',
  );
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
    'from_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromEmailMeta = const VerificationMeta(
    'fromEmail',
  );
  @override
  late final GeneratedColumn<String> fromEmail = GeneratedColumn<String>(
    'from_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toEmailMeta = const VerificationMeta(
    'toEmail',
  );
  @override
  late final GeneratedColumn<String> toEmail = GeneratedColumn<String>(
    'to_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ccEmailMeta = const VerificationMeta(
    'ccEmail',
  );
  @override
  late final GeneratedColumn<String> ccEmail = GeneratedColumn<String>(
    'cc_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bccEmailMeta = const VerificationMeta(
    'bccEmail',
  );
  @override
  late final GeneratedColumn<String> bccEmail = GeneratedColumn<String>(
    'bcc_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyHtmlMeta = const VerificationMeta(
    'bodyHtml',
  );
  @override
  late final GeneratedColumn<String> bodyHtml = GeneratedColumn<String>(
    'body_html',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyTextMeta = const VerificationMeta(
    'bodyText',
  );
  @override
  late final GeneratedColumn<String> bodyText = GeneratedColumn<String>(
    'body_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receivedAtMeta = const VerificationMeta(
    'receivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> receivedAt = GeneratedColumn<DateTime>(
    'received_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'is_read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isStarredMeta = const VerificationMeta(
    'isStarred',
  );
  @override
  late final GeneratedColumn<bool> isStarred = GeneratedColumn<bool>(
    'is_starred',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_starred" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasAttachmentsMeta = const VerificationMeta(
    'hasAttachments',
  );
  @override
  late final GeneratedColumn<bool> hasAttachments = GeneratedColumn<bool>(
    'has_attachments',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_attachments" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _folderMeta = const VerificationMeta('folder');
  @override
  late final GeneratedColumn<String> folder = GeneratedColumn<String>(
    'folder',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(EmailFolder.inbox),
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> snoozedUntil = GeneratedColumn<DateTime>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    messageId,
    fromName,
    fromEmail,
    toEmail,
    ccEmail,
    bccEmail,
    subject,
    bodyHtml,
    bodyText,
    receivedAt,
    isRead,
    isStarred,
    hasAttachments,
    folder,
    snoozedUntil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_emails';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedEmail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('from_name')) {
      context.handle(
        _fromNameMeta,
        fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fromNameMeta);
    }
    if (data.containsKey('from_email')) {
      context.handle(
        _fromEmailMeta,
        fromEmail.isAcceptableOrUnknown(data['from_email']!, _fromEmailMeta),
      );
    } else if (isInserting) {
      context.missing(_fromEmailMeta);
    }
    if (data.containsKey('to_email')) {
      context.handle(
        _toEmailMeta,
        toEmail.isAcceptableOrUnknown(data['to_email']!, _toEmailMeta),
      );
    }
    if (data.containsKey('cc_email')) {
      context.handle(
        _ccEmailMeta,
        ccEmail.isAcceptableOrUnknown(data['cc_email']!, _ccEmailMeta),
      );
    }
    if (data.containsKey('bcc_email')) {
      context.handle(
        _bccEmailMeta,
        bccEmail.isAcceptableOrUnknown(data['bcc_email']!, _bccEmailMeta),
      );
    }
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectMeta);
    }
    if (data.containsKey('body_html')) {
      context.handle(
        _bodyHtmlMeta,
        bodyHtml.isAcceptableOrUnknown(data['body_html']!, _bodyHtmlMeta),
      );
    }
    if (data.containsKey('body_text')) {
      context.handle(
        _bodyTextMeta,
        bodyText.isAcceptableOrUnknown(data['body_text']!, _bodyTextMeta),
      );
    }
    if (data.containsKey('received_at')) {
      context.handle(
        _receivedAtMeta,
        receivedAt.isAcceptableOrUnknown(data['received_at']!, _receivedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_receivedAtMeta);
    }
    if (data.containsKey('is_read')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta),
      );
    }
    if (data.containsKey('is_starred')) {
      context.handle(
        _isStarredMeta,
        isStarred.isAcceptableOrUnknown(data['is_starred']!, _isStarredMeta),
      );
    }
    if (data.containsKey('has_attachments')) {
      context.handle(
        _hasAttachmentsMeta,
        hasAttachments.isAcceptableOrUnknown(
          data['has_attachments']!,
          _hasAttachmentsMeta,
        ),
      );
    }
    if (data.containsKey('folder')) {
      context.handle(
        _folderMeta,
        folder.isAcceptableOrUnknown(data['folder']!, _folderMeta),
      );
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedEmail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedEmail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      )!,
      fromName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_name'],
      )!,
      fromEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_email'],
      )!,
      toEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_email'],
      ),
      ccEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cc_email'],
      ),
      bccEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bcc_email'],
      ),
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      )!,
      bodyHtml: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_html'],
      ),
      bodyText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_text'],
      ),
      receivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}received_at'],
      )!,
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_read'],
      )!,
      isStarred: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_starred'],
      )!,
      hasAttachments: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_attachments'],
      )!,
      folder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folder'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
    );
  }

  @override
  $CachedEmailsTable createAlias(String alias) {
    return $CachedEmailsTable(attachedDatabase, alias);
  }
}

class CachedEmail extends DataClass implements Insertable<CachedEmail> {
  final int id;
  final int accountId;
  final String messageId;
  final String fromName;
  final String fromEmail;
  final String? toEmail;
  final String? ccEmail;
  final String? bccEmail;
  final String subject;
  final String? bodyHtml;
  final String? bodyText;
  final DateTime receivedAt;
  final bool isRead;
  final bool isStarred;
  final bool hasAttachments;
  final String folder;
  final DateTime? snoozedUntil;
  const CachedEmail({
    required this.id,
    required this.accountId,
    required this.messageId,
    required this.fromName,
    required this.fromEmail,
    this.toEmail,
    this.ccEmail,
    this.bccEmail,
    required this.subject,
    this.bodyHtml,
    this.bodyText,
    required this.receivedAt,
    required this.isRead,
    required this.isStarred,
    required this.hasAttachments,
    required this.folder,
    this.snoozedUntil,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    map['message_id'] = Variable<String>(messageId);
    map['from_name'] = Variable<String>(fromName);
    map['from_email'] = Variable<String>(fromEmail);
    if (!nullToAbsent || toEmail != null) {
      map['to_email'] = Variable<String>(toEmail);
    }
    if (!nullToAbsent || ccEmail != null) {
      map['cc_email'] = Variable<String>(ccEmail);
    }
    if (!nullToAbsent || bccEmail != null) {
      map['bcc_email'] = Variable<String>(bccEmail);
    }
    map['subject'] = Variable<String>(subject);
    if (!nullToAbsent || bodyHtml != null) {
      map['body_html'] = Variable<String>(bodyHtml);
    }
    if (!nullToAbsent || bodyText != null) {
      map['body_text'] = Variable<String>(bodyText);
    }
    map['received_at'] = Variable<DateTime>(receivedAt);
    map['is_read'] = Variable<bool>(isRead);
    map['is_starred'] = Variable<bool>(isStarred);
    map['has_attachments'] = Variable<bool>(hasAttachments);
    map['folder'] = Variable<String>(folder);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    return map;
  }

  CachedEmailsCompanion toCompanion(bool nullToAbsent) {
    return CachedEmailsCompanion(
      id: Value(id),
      accountId: Value(accountId),
      messageId: Value(messageId),
      fromName: Value(fromName),
      fromEmail: Value(fromEmail),
      toEmail: toEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(toEmail),
      ccEmail: ccEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(ccEmail),
      bccEmail: bccEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(bccEmail),
      subject: Value(subject),
      bodyHtml: bodyHtml == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyHtml),
      bodyText: bodyText == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyText),
      receivedAt: Value(receivedAt),
      isRead: Value(isRead),
      isStarred: Value(isStarred),
      hasAttachments: Value(hasAttachments),
      folder: Value(folder),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
    );
  }

  factory CachedEmail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedEmail(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      messageId: serializer.fromJson<String>(json['messageId']),
      fromName: serializer.fromJson<String>(json['fromName']),
      fromEmail: serializer.fromJson<String>(json['fromEmail']),
      toEmail: serializer.fromJson<String?>(json['toEmail']),
      ccEmail: serializer.fromJson<String?>(json['ccEmail']),
      bccEmail: serializer.fromJson<String?>(json['bccEmail']),
      subject: serializer.fromJson<String>(json['subject']),
      bodyHtml: serializer.fromJson<String?>(json['bodyHtml']),
      bodyText: serializer.fromJson<String?>(json['bodyText']),
      receivedAt: serializer.fromJson<DateTime>(json['receivedAt']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      isStarred: serializer.fromJson<bool>(json['isStarred']),
      hasAttachments: serializer.fromJson<bool>(json['hasAttachments']),
      folder: serializer.fromJson<String>(json['folder']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'messageId': serializer.toJson<String>(messageId),
      'fromName': serializer.toJson<String>(fromName),
      'fromEmail': serializer.toJson<String>(fromEmail),
      'toEmail': serializer.toJson<String?>(toEmail),
      'ccEmail': serializer.toJson<String?>(ccEmail),
      'bccEmail': serializer.toJson<String?>(bccEmail),
      'subject': serializer.toJson<String>(subject),
      'bodyHtml': serializer.toJson<String?>(bodyHtml),
      'bodyText': serializer.toJson<String?>(bodyText),
      'receivedAt': serializer.toJson<DateTime>(receivedAt),
      'isRead': serializer.toJson<bool>(isRead),
      'isStarred': serializer.toJson<bool>(isStarred),
      'hasAttachments': serializer.toJson<bool>(hasAttachments),
      'folder': serializer.toJson<String>(folder),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
    };
  }

  CachedEmail copyWith({
    int? id,
    int? accountId,
    String? messageId,
    String? fromName,
    String? fromEmail,
    Value<String?> toEmail = const Value.absent(),
    Value<String?> ccEmail = const Value.absent(),
    Value<String?> bccEmail = const Value.absent(),
    String? subject,
    Value<String?> bodyHtml = const Value.absent(),
    Value<String?> bodyText = const Value.absent(),
    DateTime? receivedAt,
    bool? isRead,
    bool? isStarred,
    bool? hasAttachments,
    String? folder,
    Value<DateTime?> snoozedUntil = const Value.absent(),
  }) => CachedEmail(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    messageId: messageId ?? this.messageId,
    fromName: fromName ?? this.fromName,
    fromEmail: fromEmail ?? this.fromEmail,
    toEmail: toEmail.present ? toEmail.value : this.toEmail,
    ccEmail: ccEmail.present ? ccEmail.value : this.ccEmail,
    bccEmail: bccEmail.present ? bccEmail.value : this.bccEmail,
    subject: subject ?? this.subject,
    bodyHtml: bodyHtml.present ? bodyHtml.value : this.bodyHtml,
    bodyText: bodyText.present ? bodyText.value : this.bodyText,
    receivedAt: receivedAt ?? this.receivedAt,
    isRead: isRead ?? this.isRead,
    isStarred: isStarred ?? this.isStarred,
    hasAttachments: hasAttachments ?? this.hasAttachments,
    folder: folder ?? this.folder,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
  );
  CachedEmail copyWithCompanion(CachedEmailsCompanion data) {
    return CachedEmail(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      fromEmail: data.fromEmail.present ? data.fromEmail.value : this.fromEmail,
      toEmail: data.toEmail.present ? data.toEmail.value : this.toEmail,
      ccEmail: data.ccEmail.present ? data.ccEmail.value : this.ccEmail,
      bccEmail: data.bccEmail.present ? data.bccEmail.value : this.bccEmail,
      subject: data.subject.present ? data.subject.value : this.subject,
      bodyHtml: data.bodyHtml.present ? data.bodyHtml.value : this.bodyHtml,
      bodyText: data.bodyText.present ? data.bodyText.value : this.bodyText,
      receivedAt: data.receivedAt.present
          ? data.receivedAt.value
          : this.receivedAt,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      isStarred: data.isStarred.present ? data.isStarred.value : this.isStarred,
      hasAttachments: data.hasAttachments.present
          ? data.hasAttachments.value
          : this.hasAttachments,
      folder: data.folder.present ? data.folder.value : this.folder,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedEmail(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('messageId: $messageId, ')
          ..write('fromName: $fromName, ')
          ..write('fromEmail: $fromEmail, ')
          ..write('toEmail: $toEmail, ')
          ..write('ccEmail: $ccEmail, ')
          ..write('bccEmail: $bccEmail, ')
          ..write('subject: $subject, ')
          ..write('bodyHtml: $bodyHtml, ')
          ..write('bodyText: $bodyText, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('isRead: $isRead, ')
          ..write('isStarred: $isStarred, ')
          ..write('hasAttachments: $hasAttachments, ')
          ..write('folder: $folder, ')
          ..write('snoozedUntil: $snoozedUntil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    messageId,
    fromName,
    fromEmail,
    toEmail,
    ccEmail,
    bccEmail,
    subject,
    bodyHtml,
    bodyText,
    receivedAt,
    isRead,
    isStarred,
    hasAttachments,
    folder,
    snoozedUntil,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedEmail &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.messageId == this.messageId &&
          other.fromName == this.fromName &&
          other.fromEmail == this.fromEmail &&
          other.toEmail == this.toEmail &&
          other.ccEmail == this.ccEmail &&
          other.bccEmail == this.bccEmail &&
          other.subject == this.subject &&
          other.bodyHtml == this.bodyHtml &&
          other.bodyText == this.bodyText &&
          other.receivedAt == this.receivedAt &&
          other.isRead == this.isRead &&
          other.isStarred == this.isStarred &&
          other.hasAttachments == this.hasAttachments &&
          other.folder == this.folder &&
          other.snoozedUntil == this.snoozedUntil);
}

class CachedEmailsCompanion extends UpdateCompanion<CachedEmail> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<String> messageId;
  final Value<String> fromName;
  final Value<String> fromEmail;
  final Value<String?> toEmail;
  final Value<String?> ccEmail;
  final Value<String?> bccEmail;
  final Value<String> subject;
  final Value<String?> bodyHtml;
  final Value<String?> bodyText;
  final Value<DateTime> receivedAt;
  final Value<bool> isRead;
  final Value<bool> isStarred;
  final Value<bool> hasAttachments;
  final Value<String> folder;
  final Value<DateTime?> snoozedUntil;
  const CachedEmailsCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.messageId = const Value.absent(),
    this.fromName = const Value.absent(),
    this.fromEmail = const Value.absent(),
    this.toEmail = const Value.absent(),
    this.ccEmail = const Value.absent(),
    this.bccEmail = const Value.absent(),
    this.subject = const Value.absent(),
    this.bodyHtml = const Value.absent(),
    this.bodyText = const Value.absent(),
    this.receivedAt = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isStarred = const Value.absent(),
    this.hasAttachments = const Value.absent(),
    this.folder = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
  });
  CachedEmailsCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required String messageId,
    required String fromName,
    required String fromEmail,
    this.toEmail = const Value.absent(),
    this.ccEmail = const Value.absent(),
    this.bccEmail = const Value.absent(),
    required String subject,
    this.bodyHtml = const Value.absent(),
    this.bodyText = const Value.absent(),
    required DateTime receivedAt,
    this.isRead = const Value.absent(),
    this.isStarred = const Value.absent(),
    this.hasAttachments = const Value.absent(),
    this.folder = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
  }) : accountId = Value(accountId),
       messageId = Value(messageId),
       fromName = Value(fromName),
       fromEmail = Value(fromEmail),
       subject = Value(subject),
       receivedAt = Value(receivedAt);
  static Insertable<CachedEmail> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? messageId,
    Expression<String>? fromName,
    Expression<String>? fromEmail,
    Expression<String>? toEmail,
    Expression<String>? ccEmail,
    Expression<String>? bccEmail,
    Expression<String>? subject,
    Expression<String>? bodyHtml,
    Expression<String>? bodyText,
    Expression<DateTime>? receivedAt,
    Expression<bool>? isRead,
    Expression<bool>? isStarred,
    Expression<bool>? hasAttachments,
    Expression<String>? folder,
    Expression<DateTime>? snoozedUntil,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (messageId != null) 'message_id': messageId,
      if (fromName != null) 'from_name': fromName,
      if (fromEmail != null) 'from_email': fromEmail,
      if (toEmail != null) 'to_email': toEmail,
      if (ccEmail != null) 'cc_email': ccEmail,
      if (bccEmail != null) 'bcc_email': bccEmail,
      if (subject != null) 'subject': subject,
      if (bodyHtml != null) 'body_html': bodyHtml,
      if (bodyText != null) 'body_text': bodyText,
      if (receivedAt != null) 'received_at': receivedAt,
      if (isRead != null) 'is_read': isRead,
      if (isStarred != null) 'is_starred': isStarred,
      if (hasAttachments != null) 'has_attachments': hasAttachments,
      if (folder != null) 'folder': folder,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
    });
  }

  CachedEmailsCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<String>? messageId,
    Value<String>? fromName,
    Value<String>? fromEmail,
    Value<String?>? toEmail,
    Value<String?>? ccEmail,
    Value<String?>? bccEmail,
    Value<String>? subject,
    Value<String?>? bodyHtml,
    Value<String?>? bodyText,
    Value<DateTime>? receivedAt,
    Value<bool>? isRead,
    Value<bool>? isStarred,
    Value<bool>? hasAttachments,
    Value<String>? folder,
    Value<DateTime?>? snoozedUntil,
  }) {
    return CachedEmailsCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      messageId: messageId ?? this.messageId,
      fromName: fromName ?? this.fromName,
      fromEmail: fromEmail ?? this.fromEmail,
      toEmail: toEmail ?? this.toEmail,
      ccEmail: ccEmail ?? this.ccEmail,
      bccEmail: bccEmail ?? this.bccEmail,
      subject: subject ?? this.subject,
      bodyHtml: bodyHtml ?? this.bodyHtml,
      bodyText: bodyText ?? this.bodyText,
      receivedAt: receivedAt ?? this.receivedAt,
      isRead: isRead ?? this.isRead,
      isStarred: isStarred ?? this.isStarred,
      hasAttachments: hasAttachments ?? this.hasAttachments,
      folder: folder ?? this.folder,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (fromEmail.present) {
      map['from_email'] = Variable<String>(fromEmail.value);
    }
    if (toEmail.present) {
      map['to_email'] = Variable<String>(toEmail.value);
    }
    if (ccEmail.present) {
      map['cc_email'] = Variable<String>(ccEmail.value);
    }
    if (bccEmail.present) {
      map['bcc_email'] = Variable<String>(bccEmail.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (bodyHtml.present) {
      map['body_html'] = Variable<String>(bodyHtml.value);
    }
    if (bodyText.present) {
      map['body_text'] = Variable<String>(bodyText.value);
    }
    if (receivedAt.present) {
      map['received_at'] = Variable<DateTime>(receivedAt.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (isStarred.present) {
      map['is_starred'] = Variable<bool>(isStarred.value);
    }
    if (hasAttachments.present) {
      map['has_attachments'] = Variable<bool>(hasAttachments.value);
    }
    if (folder.present) {
      map['folder'] = Variable<String>(folder.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedEmailsCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('messageId: $messageId, ')
          ..write('fromName: $fromName, ')
          ..write('fromEmail: $fromEmail, ')
          ..write('toEmail: $toEmail, ')
          ..write('ccEmail: $ccEmail, ')
          ..write('bccEmail: $bccEmail, ')
          ..write('subject: $subject, ')
          ..write('bodyHtml: $bodyHtml, ')
          ..write('bodyText: $bodyText, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('isRead: $isRead, ')
          ..write('isStarred: $isStarred, ')
          ..write('hasAttachments: $hasAttachments, ')
          ..write('folder: $folder, ')
          ..write('snoozedUntil: $snoozedUntil')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, Attachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _emailIdMeta = const VerificationMeta(
    'emailId',
  );
  @override
  late final GeneratedColumn<int> emailId = GeneratedColumn<int>(
    'email_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cached_emails (id)',
    ),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<int> size = GeneratedColumn<int>(
    'size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    emailId,
    fileName,
    mimeType,
    size,
    localPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Attachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('email_id')) {
      context.handle(
        _emailIdMeta,
        emailId.isAcceptableOrUnknown(data['email_id']!, _emailIdMeta),
      );
    } else if (isInserting) {
      context.missing(_emailIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Attachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      emailId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}email_id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size'],
      ),
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      ),
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }
}

class Attachment extends DataClass implements Insertable<Attachment> {
  final int id;
  final int emailId;
  final String fileName;
  final String? mimeType;
  final int? size;
  final String? localPath;
  const Attachment({
    required this.id,
    required this.emailId,
    required this.fileName,
    this.mimeType,
    this.size,
    this.localPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['email_id'] = Variable<int>(emailId);
    map['file_name'] = Variable<String>(fileName);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || size != null) {
      map['size'] = Variable<int>(size);
    }
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      emailId: Value(emailId),
      fileName: Value(fileName),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      size: size == null && nullToAbsent ? const Value.absent() : Value(size),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
    );
  }

  factory Attachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attachment(
      id: serializer.fromJson<int>(json['id']),
      emailId: serializer.fromJson<int>(json['emailId']),
      fileName: serializer.fromJson<String>(json['fileName']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      size: serializer.fromJson<int?>(json['size']),
      localPath: serializer.fromJson<String?>(json['localPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'emailId': serializer.toJson<int>(emailId),
      'fileName': serializer.toJson<String>(fileName),
      'mimeType': serializer.toJson<String?>(mimeType),
      'size': serializer.toJson<int?>(size),
      'localPath': serializer.toJson<String?>(localPath),
    };
  }

  Attachment copyWith({
    int? id,
    int? emailId,
    String? fileName,
    Value<String?> mimeType = const Value.absent(),
    Value<int?> size = const Value.absent(),
    Value<String?> localPath = const Value.absent(),
  }) => Attachment(
    id: id ?? this.id,
    emailId: emailId ?? this.emailId,
    fileName: fileName ?? this.fileName,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    size: size.present ? size.value : this.size,
    localPath: localPath.present ? localPath.value : this.localPath,
  );
  Attachment copyWithCompanion(AttachmentsCompanion data) {
    return Attachment(
      id: data.id.present ? data.id.value : this.id,
      emailId: data.emailId.present ? data.emailId.value : this.emailId,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      size: data.size.present ? data.size.value : this.size,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attachment(')
          ..write('id: $id, ')
          ..write('emailId: $emailId, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('size: $size, ')
          ..write('localPath: $localPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, emailId, fileName, mimeType, size, localPath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attachment &&
          other.id == this.id &&
          other.emailId == this.emailId &&
          other.fileName == this.fileName &&
          other.mimeType == this.mimeType &&
          other.size == this.size &&
          other.localPath == this.localPath);
}

class AttachmentsCompanion extends UpdateCompanion<Attachment> {
  final Value<int> id;
  final Value<int> emailId;
  final Value<String> fileName;
  final Value<String?> mimeType;
  final Value<int?> size;
  final Value<String?> localPath;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.emailId = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.size = const Value.absent(),
    this.localPath = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    this.id = const Value.absent(),
    required int emailId,
    required String fileName,
    this.mimeType = const Value.absent(),
    this.size = const Value.absent(),
    this.localPath = const Value.absent(),
  }) : emailId = Value(emailId),
       fileName = Value(fileName);
  static Insertable<Attachment> custom({
    Expression<int>? id,
    Expression<int>? emailId,
    Expression<String>? fileName,
    Expression<String>? mimeType,
    Expression<int>? size,
    Expression<String>? localPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (emailId != null) 'email_id': emailId,
      if (fileName != null) 'file_name': fileName,
      if (mimeType != null) 'mime_type': mimeType,
      if (size != null) 'size': size,
      if (localPath != null) 'local_path': localPath,
    });
  }

  AttachmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? emailId,
    Value<String>? fileName,
    Value<String?>? mimeType,
    Value<int?>? size,
    Value<String?>? localPath,
  }) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      emailId: emailId ?? this.emailId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      size: size ?? this.size,
      localPath: localPath ?? this.localPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (emailId.present) {
      map['email_id'] = Variable<int>(emailId.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (size.present) {
      map['size'] = Variable<int>(size.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('emailId: $emailId, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('size: $size, ')
          ..write('localPath: $localPath')
          ..write(')'))
        .toString();
  }
}

class $EmailRulesTable extends EmailRules
    with TableInfo<$EmailRulesTable, EmailRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmailRulesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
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
  static const VerificationMeta _conditionFieldMeta = const VerificationMeta(
    'conditionField',
  );
  @override
  late final GeneratedColumn<String> conditionField = GeneratedColumn<String>(
    'condition_field',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionValueMeta = const VerificationMeta(
    'conditionValue',
  );
  @override
  late final GeneratedColumn<String> conditionValue = GeneratedColumn<String>(
    'condition_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    name,
    conditionField,
    conditionValue,
    action,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'email_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmailRule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('condition_field')) {
      context.handle(
        _conditionFieldMeta,
        conditionField.isAcceptableOrUnknown(
          data['condition_field']!,
          _conditionFieldMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conditionFieldMeta);
    }
    if (data.containsKey('condition_value')) {
      context.handle(
        _conditionValueMeta,
        conditionValue.isAcceptableOrUnknown(
          data['condition_value']!,
          _conditionValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conditionValueMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmailRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmailRule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      conditionField: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition_field'],
      )!,
      conditionValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition_value'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $EmailRulesTable createAlias(String alias) {
    return $EmailRulesTable(attachedDatabase, alias);
  }
}

class EmailRule extends DataClass implements Insertable<EmailRule> {
  final int id;
  final int accountId;
  final String name;
  final String conditionField;
  final String conditionValue;
  final String action;
  final bool enabled;
  const EmailRule({
    required this.id,
    required this.accountId,
    required this.name,
    required this.conditionField,
    required this.conditionValue,
    required this.action,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    map['name'] = Variable<String>(name);
    map['condition_field'] = Variable<String>(conditionField);
    map['condition_value'] = Variable<String>(conditionValue);
    map['action'] = Variable<String>(action);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  EmailRulesCompanion toCompanion(bool nullToAbsent) {
    return EmailRulesCompanion(
      id: Value(id),
      accountId: Value(accountId),
      name: Value(name),
      conditionField: Value(conditionField),
      conditionValue: Value(conditionValue),
      action: Value(action),
      enabled: Value(enabled),
    );
  }

  factory EmailRule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmailRule(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      name: serializer.fromJson<String>(json['name']),
      conditionField: serializer.fromJson<String>(json['conditionField']),
      conditionValue: serializer.fromJson<String>(json['conditionValue']),
      action: serializer.fromJson<String>(json['action']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'name': serializer.toJson<String>(name),
      'conditionField': serializer.toJson<String>(conditionField),
      'conditionValue': serializer.toJson<String>(conditionValue),
      'action': serializer.toJson<String>(action),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  EmailRule copyWith({
    int? id,
    int? accountId,
    String? name,
    String? conditionField,
    String? conditionValue,
    String? action,
    bool? enabled,
  }) => EmailRule(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    name: name ?? this.name,
    conditionField: conditionField ?? this.conditionField,
    conditionValue: conditionValue ?? this.conditionValue,
    action: action ?? this.action,
    enabled: enabled ?? this.enabled,
  );
  EmailRule copyWithCompanion(EmailRulesCompanion data) {
    return EmailRule(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      name: data.name.present ? data.name.value : this.name,
      conditionField: data.conditionField.present
          ? data.conditionField.value
          : this.conditionField,
      conditionValue: data.conditionValue.present
          ? data.conditionValue.value
          : this.conditionValue,
      action: data.action.present ? data.action.value : this.action,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmailRule(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('name: $name, ')
          ..write('conditionField: $conditionField, ')
          ..write('conditionValue: $conditionValue, ')
          ..write('action: $action, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    name,
    conditionField,
    conditionValue,
    action,
    enabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmailRule &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.name == this.name &&
          other.conditionField == this.conditionField &&
          other.conditionValue == this.conditionValue &&
          other.action == this.action &&
          other.enabled == this.enabled);
}

class EmailRulesCompanion extends UpdateCompanion<EmailRule> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<String> name;
  final Value<String> conditionField;
  final Value<String> conditionValue;
  final Value<String> action;
  final Value<bool> enabled;
  const EmailRulesCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.name = const Value.absent(),
    this.conditionField = const Value.absent(),
    this.conditionValue = const Value.absent(),
    this.action = const Value.absent(),
    this.enabled = const Value.absent(),
  });
  EmailRulesCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required String name,
    required String conditionField,
    required String conditionValue,
    required String action,
    this.enabled = const Value.absent(),
  }) : accountId = Value(accountId),
       name = Value(name),
       conditionField = Value(conditionField),
       conditionValue = Value(conditionValue),
       action = Value(action);
  static Insertable<EmailRule> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? name,
    Expression<String>? conditionField,
    Expression<String>? conditionValue,
    Expression<String>? action,
    Expression<bool>? enabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (name != null) 'name': name,
      if (conditionField != null) 'condition_field': conditionField,
      if (conditionValue != null) 'condition_value': conditionValue,
      if (action != null) 'action': action,
      if (enabled != null) 'enabled': enabled,
    });
  }

  EmailRulesCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<String>? name,
    Value<String>? conditionField,
    Value<String>? conditionValue,
    Value<String>? action,
    Value<bool>? enabled,
  }) {
    return EmailRulesCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      name: name ?? this.name,
      conditionField: conditionField ?? this.conditionField,
      conditionValue: conditionValue ?? this.conditionValue,
      action: action ?? this.action,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (conditionField.present) {
      map['condition_field'] = Variable<String>(conditionField.value);
    }
    if (conditionValue.present) {
      map['condition_value'] = Variable<String>(conditionValue.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmailRulesCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('name: $name, ')
          ..write('conditionField: $conditionField, ')
          ..write('conditionValue: $conditionValue, ')
          ..write('action: $action, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }
}

class $ScheduledEmailsTable extends ScheduledEmails
    with TableInfo<$ScheduledEmailsTable, ScheduledEmail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduledEmailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _toMeta = const VerificationMeta('to');
  @override
  late final GeneratedColumn<String> to = GeneratedColumn<String>(
    'to',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ccMeta = const VerificationMeta('cc');
  @override
  late final GeneratedColumn<String> cc = GeneratedColumn<String>(
    'cc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bccMeta = const VerificationMeta('bcc');
  @override
  late final GeneratedColumn<String> bcc = GeneratedColumn<String>(
    'bcc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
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
  static const VerificationMeta _recipientNameMeta = const VerificationMeta(
    'recipientName',
  );
  @override
  late final GeneratedColumn<String> recipientName = GeneratedColumn<String>(
    'recipient_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recipientDesignationMeta =
      const VerificationMeta('recipientDesignation');
  @override
  late final GeneratedColumn<String> recipientDesignation =
      GeneratedColumn<String>(
        'recipient_designation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _attachmentsMeta = const VerificationMeta(
    'attachments',
  );
  @override
  late final GeneratedColumn<String> attachments = GeneratedColumn<String>(
    'attachments',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sendAtMeta = const VerificationMeta('sendAt');
  @override
  late final GeneratedColumn<DateTime> sendAt = GeneratedColumn<DateTime>(
    'send_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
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
    defaultValue: Constant(DateTime.fromMillisecondsSinceEpoch(0)),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    to,
    cc,
    bcc,
    subject,
    body,
    recipientName,
    recipientDesignation,
    attachments,
    sendAt,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scheduled_emails';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduledEmail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('to')) {
      context.handle(_toMeta, to.isAcceptableOrUnknown(data['to']!, _toMeta));
    } else if (isInserting) {
      context.missing(_toMeta);
    }
    if (data.containsKey('cc')) {
      context.handle(_ccMeta, cc.isAcceptableOrUnknown(data['cc']!, _ccMeta));
    }
    if (data.containsKey('bcc')) {
      context.handle(
        _bccMeta,
        bcc.isAcceptableOrUnknown(data['bcc']!, _bccMeta),
      );
    }
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('recipient_name')) {
      context.handle(
        _recipientNameMeta,
        recipientName.isAcceptableOrUnknown(
          data['recipient_name']!,
          _recipientNameMeta,
        ),
      );
    }
    if (data.containsKey('recipient_designation')) {
      context.handle(
        _recipientDesignationMeta,
        recipientDesignation.isAcceptableOrUnknown(
          data['recipient_designation']!,
          _recipientDesignationMeta,
        ),
      );
    }
    if (data.containsKey('attachments')) {
      context.handle(
        _attachmentsMeta,
        attachments.isAcceptableOrUnknown(
          data['attachments']!,
          _attachmentsMeta,
        ),
      );
    }
    if (data.containsKey('send_at')) {
      context.handle(
        _sendAtMeta,
        sendAt.isAcceptableOrUnknown(data['send_at']!, _sendAtMeta),
      );
    } else if (isInserting) {
      context.missing(_sendAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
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
  ScheduledEmail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduledEmail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      to: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to'],
      )!,
      cc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cc'],
      ),
      bcc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bcc'],
      ),
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      recipientName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipient_name'],
      ),
      recipientDesignation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipient_designation'],
      ),
      attachments: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachments'],
      ),
      sendAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}send_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ScheduledEmailsTable createAlias(String alias) {
    return $ScheduledEmailsTable(attachedDatabase, alias);
  }
}

class ScheduledEmail extends DataClass implements Insertable<ScheduledEmail> {
  final int id;
  final int accountId;
  final String to;
  final String? cc;
  final String? bcc;
  final String subject;
  final String body;
  final String? recipientName;
  final String? recipientDesignation;
  final String? attachments;
  final DateTime sendAt;
  final String status;
  final DateTime createdAt;
  const ScheduledEmail({
    required this.id,
    required this.accountId,
    required this.to,
    this.cc,
    this.bcc,
    required this.subject,
    required this.body,
    this.recipientName,
    this.recipientDesignation,
    this.attachments,
    required this.sendAt,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    map['to'] = Variable<String>(to);
    if (!nullToAbsent || cc != null) {
      map['cc'] = Variable<String>(cc);
    }
    if (!nullToAbsent || bcc != null) {
      map['bcc'] = Variable<String>(bcc);
    }
    map['subject'] = Variable<String>(subject);
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || recipientName != null) {
      map['recipient_name'] = Variable<String>(recipientName);
    }
    if (!nullToAbsent || recipientDesignation != null) {
      map['recipient_designation'] = Variable<String>(recipientDesignation);
    }
    if (!nullToAbsent || attachments != null) {
      map['attachments'] = Variable<String>(attachments);
    }
    map['send_at'] = Variable<DateTime>(sendAt);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ScheduledEmailsCompanion toCompanion(bool nullToAbsent) {
    return ScheduledEmailsCompanion(
      id: Value(id),
      accountId: Value(accountId),
      to: Value(to),
      cc: cc == null && nullToAbsent ? const Value.absent() : Value(cc),
      bcc: bcc == null && nullToAbsent ? const Value.absent() : Value(bcc),
      subject: Value(subject),
      body: Value(body),
      recipientName: recipientName == null && nullToAbsent
          ? const Value.absent()
          : Value(recipientName),
      recipientDesignation: recipientDesignation == null && nullToAbsent
          ? const Value.absent()
          : Value(recipientDesignation),
      attachments: attachments == null && nullToAbsent
          ? const Value.absent()
          : Value(attachments),
      sendAt: Value(sendAt),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory ScheduledEmail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduledEmail(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      to: serializer.fromJson<String>(json['to']),
      cc: serializer.fromJson<String?>(json['cc']),
      bcc: serializer.fromJson<String?>(json['bcc']),
      subject: serializer.fromJson<String>(json['subject']),
      body: serializer.fromJson<String>(json['body']),
      recipientName: serializer.fromJson<String?>(json['recipientName']),
      recipientDesignation: serializer.fromJson<String?>(
        json['recipientDesignation'],
      ),
      attachments: serializer.fromJson<String?>(json['attachments']),
      sendAt: serializer.fromJson<DateTime>(json['sendAt']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'to': serializer.toJson<String>(to),
      'cc': serializer.toJson<String?>(cc),
      'bcc': serializer.toJson<String?>(bcc),
      'subject': serializer.toJson<String>(subject),
      'body': serializer.toJson<String>(body),
      'recipientName': serializer.toJson<String?>(recipientName),
      'recipientDesignation': serializer.toJson<String?>(recipientDesignation),
      'attachments': serializer.toJson<String?>(attachments),
      'sendAt': serializer.toJson<DateTime>(sendAt),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ScheduledEmail copyWith({
    int? id,
    int? accountId,
    String? to,
    Value<String?> cc = const Value.absent(),
    Value<String?> bcc = const Value.absent(),
    String? subject,
    String? body,
    Value<String?> recipientName = const Value.absent(),
    Value<String?> recipientDesignation = const Value.absent(),
    Value<String?> attachments = const Value.absent(),
    DateTime? sendAt,
    String? status,
    DateTime? createdAt,
  }) => ScheduledEmail(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    to: to ?? this.to,
    cc: cc.present ? cc.value : this.cc,
    bcc: bcc.present ? bcc.value : this.bcc,
    subject: subject ?? this.subject,
    body: body ?? this.body,
    recipientName: recipientName.present
        ? recipientName.value
        : this.recipientName,
    recipientDesignation: recipientDesignation.present
        ? recipientDesignation.value
        : this.recipientDesignation,
    attachments: attachments.present ? attachments.value : this.attachments,
    sendAt: sendAt ?? this.sendAt,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  ScheduledEmail copyWithCompanion(ScheduledEmailsCompanion data) {
    return ScheduledEmail(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      to: data.to.present ? data.to.value : this.to,
      cc: data.cc.present ? data.cc.value : this.cc,
      bcc: data.bcc.present ? data.bcc.value : this.bcc,
      subject: data.subject.present ? data.subject.value : this.subject,
      body: data.body.present ? data.body.value : this.body,
      recipientName: data.recipientName.present
          ? data.recipientName.value
          : this.recipientName,
      recipientDesignation: data.recipientDesignation.present
          ? data.recipientDesignation.value
          : this.recipientDesignation,
      attachments: data.attachments.present
          ? data.attachments.value
          : this.attachments,
      sendAt: data.sendAt.present ? data.sendAt.value : this.sendAt,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledEmail(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('to: $to, ')
          ..write('cc: $cc, ')
          ..write('bcc: $bcc, ')
          ..write('subject: $subject, ')
          ..write('body: $body, ')
          ..write('recipientName: $recipientName, ')
          ..write('recipientDesignation: $recipientDesignation, ')
          ..write('attachments: $attachments, ')
          ..write('sendAt: $sendAt, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    to,
    cc,
    bcc,
    subject,
    body,
    recipientName,
    recipientDesignation,
    attachments,
    sendAt,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduledEmail &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.to == this.to &&
          other.cc == this.cc &&
          other.bcc == this.bcc &&
          other.subject == this.subject &&
          other.body == this.body &&
          other.recipientName == this.recipientName &&
          other.recipientDesignation == this.recipientDesignation &&
          other.attachments == this.attachments &&
          other.sendAt == this.sendAt &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ScheduledEmailsCompanion extends UpdateCompanion<ScheduledEmail> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<String> to;
  final Value<String?> cc;
  final Value<String?> bcc;
  final Value<String> subject;
  final Value<String> body;
  final Value<String?> recipientName;
  final Value<String?> recipientDesignation;
  final Value<String?> attachments;
  final Value<DateTime> sendAt;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const ScheduledEmailsCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.to = const Value.absent(),
    this.cc = const Value.absent(),
    this.bcc = const Value.absent(),
    this.subject = const Value.absent(),
    this.body = const Value.absent(),
    this.recipientName = const Value.absent(),
    this.recipientDesignation = const Value.absent(),
    this.attachments = const Value.absent(),
    this.sendAt = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ScheduledEmailsCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required String to,
    this.cc = const Value.absent(),
    this.bcc = const Value.absent(),
    required String subject,
    required String body,
    this.recipientName = const Value.absent(),
    this.recipientDesignation = const Value.absent(),
    this.attachments = const Value.absent(),
    required DateTime sendAt,
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : accountId = Value(accountId),
       to = Value(to),
       subject = Value(subject),
       body = Value(body),
       sendAt = Value(sendAt);
  static Insertable<ScheduledEmail> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? to,
    Expression<String>? cc,
    Expression<String>? bcc,
    Expression<String>? subject,
    Expression<String>? body,
    Expression<String>? recipientName,
    Expression<String>? recipientDesignation,
    Expression<String>? attachments,
    Expression<DateTime>? sendAt,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (to != null) 'to': to,
      if (cc != null) 'cc': cc,
      if (bcc != null) 'bcc': bcc,
      if (subject != null) 'subject': subject,
      if (body != null) 'body': body,
      if (recipientName != null) 'recipient_name': recipientName,
      if (recipientDesignation != null)
        'recipient_designation': recipientDesignation,
      if (attachments != null) 'attachments': attachments,
      if (sendAt != null) 'send_at': sendAt,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ScheduledEmailsCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<String>? to,
    Value<String?>? cc,
    Value<String?>? bcc,
    Value<String>? subject,
    Value<String>? body,
    Value<String?>? recipientName,
    Value<String?>? recipientDesignation,
    Value<String?>? attachments,
    Value<DateTime>? sendAt,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return ScheduledEmailsCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      to: to ?? this.to,
      cc: cc ?? this.cc,
      bcc: bcc ?? this.bcc,
      subject: subject ?? this.subject,
      body: body ?? this.body,
      recipientName: recipientName ?? this.recipientName,
      recipientDesignation: recipientDesignation ?? this.recipientDesignation,
      attachments: attachments ?? this.attachments,
      sendAt: sendAt ?? this.sendAt,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (to.present) {
      map['to'] = Variable<String>(to.value);
    }
    if (cc.present) {
      map['cc'] = Variable<String>(cc.value);
    }
    if (bcc.present) {
      map['bcc'] = Variable<String>(bcc.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (recipientName.present) {
      map['recipient_name'] = Variable<String>(recipientName.value);
    }
    if (recipientDesignation.present) {
      map['recipient_designation'] = Variable<String>(
        recipientDesignation.value,
      );
    }
    if (attachments.present) {
      map['attachments'] = Variable<String>(attachments.value);
    }
    if (sendAt.present) {
      map['send_at'] = Variable<DateTime>(sendAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledEmailsCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('to: $to, ')
          ..write('cc: $cc, ')
          ..write('bcc: $bcc, ')
          ..write('subject: $subject, ')
          ..write('body: $body, ')
          ..write('recipientName: $recipientName, ')
          ..write('recipientDesignation: $recipientDesignation, ')
          ..write('attachments: $attachments, ')
          ..write('sendAt: $sendAt, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BlockedSendersTable extends BlockedSenders
    with TableInfo<$BlockedSendersTable, BlockedSender> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlockedSendersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _patternMeta = const VerificationMeta(
    'pattern',
  );
  @override
  late final GeneratedColumn<String> pattern = GeneratedColumn<String>(
    'pattern',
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
    requiredDuringInsert: false,
    defaultValue: Constant(DateTime.fromMillisecondsSinceEpoch(0)),
  );
  @override
  List<GeneratedColumn> get $columns => [id, accountId, pattern, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blocked_senders';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlockedSender> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('pattern')) {
      context.handle(
        _patternMeta,
        pattern.isAcceptableOrUnknown(data['pattern']!, _patternMeta),
      );
    } else if (isInserting) {
      context.missing(_patternMeta);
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
  BlockedSender map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlockedSender(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      pattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pattern'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BlockedSendersTable createAlias(String alias) {
    return $BlockedSendersTable(attachedDatabase, alias);
  }
}

class BlockedSender extends DataClass implements Insertable<BlockedSender> {
  final int id;
  final int accountId;
  final String pattern;
  final DateTime createdAt;
  const BlockedSender({
    required this.id,
    required this.accountId,
    required this.pattern,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    map['pattern'] = Variable<String>(pattern);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BlockedSendersCompanion toCompanion(bool nullToAbsent) {
    return BlockedSendersCompanion(
      id: Value(id),
      accountId: Value(accountId),
      pattern: Value(pattern),
      createdAt: Value(createdAt),
    );
  }

  factory BlockedSender.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlockedSender(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      pattern: serializer.fromJson<String>(json['pattern']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'pattern': serializer.toJson<String>(pattern),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BlockedSender copyWith({
    int? id,
    int? accountId,
    String? pattern,
    DateTime? createdAt,
  }) => BlockedSender(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    pattern: pattern ?? this.pattern,
    createdAt: createdAt ?? this.createdAt,
  );
  BlockedSender copyWithCompanion(BlockedSendersCompanion data) {
    return BlockedSender(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      pattern: data.pattern.present ? data.pattern.value : this.pattern,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlockedSender(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('pattern: $pattern, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, accountId, pattern, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlockedSender &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.pattern == this.pattern &&
          other.createdAt == this.createdAt);
}

class BlockedSendersCompanion extends UpdateCompanion<BlockedSender> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<String> pattern;
  final Value<DateTime> createdAt;
  const BlockedSendersCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.pattern = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BlockedSendersCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required String pattern,
    this.createdAt = const Value.absent(),
  }) : accountId = Value(accountId),
       pattern = Value(pattern);
  static Insertable<BlockedSender> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? pattern,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (pattern != null) 'pattern': pattern,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BlockedSendersCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<String>? pattern,
    Value<DateTime>? createdAt,
  }) {
    return BlockedSendersCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      pattern: pattern ?? this.pattern,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (pattern.present) {
      map['pattern'] = Variable<String>(pattern.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlockedSendersCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('pattern: $pattern, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $EmailTemplatesTable extends EmailTemplates
    with TableInfo<$EmailTemplatesTable, EmailTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmailTemplatesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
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
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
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
  @override
  List<GeneratedColumn> get $columns => [id, accountId, name, subject, body];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'email_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmailTemplate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmailTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmailTemplate(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $EmailTemplatesTable createAlias(String alias) {
    return $EmailTemplatesTable(attachedDatabase, alias);
  }
}

class EmailTemplate extends DataClass implements Insertable<EmailTemplate> {
  final int id;
  final int accountId;
  final String name;
  final String subject;
  final String body;
  const EmailTemplate({
    required this.id,
    required this.accountId,
    required this.name,
    required this.subject,
    required this.body,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    map['name'] = Variable<String>(name);
    map['subject'] = Variable<String>(subject);
    map['body'] = Variable<String>(body);
    return map;
  }

  EmailTemplatesCompanion toCompanion(bool nullToAbsent) {
    return EmailTemplatesCompanion(
      id: Value(id),
      accountId: Value(accountId),
      name: Value(name),
      subject: Value(subject),
      body: Value(body),
    );
  }

  factory EmailTemplate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmailTemplate(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      name: serializer.fromJson<String>(json['name']),
      subject: serializer.fromJson<String>(json['subject']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'name': serializer.toJson<String>(name),
      'subject': serializer.toJson<String>(subject),
      'body': serializer.toJson<String>(body),
    };
  }

  EmailTemplate copyWith({
    int? id,
    int? accountId,
    String? name,
    String? subject,
    String? body,
  }) => EmailTemplate(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    name: name ?? this.name,
    subject: subject ?? this.subject,
    body: body ?? this.body,
  );
  EmailTemplate copyWithCompanion(EmailTemplatesCompanion data) {
    return EmailTemplate(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      name: data.name.present ? data.name.value : this.name,
      subject: data.subject.present ? data.subject.value : this.subject,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmailTemplate(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('name: $name, ')
          ..write('subject: $subject, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, accountId, name, subject, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmailTemplate &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.name == this.name &&
          other.subject == this.subject &&
          other.body == this.body);
}

class EmailTemplatesCompanion extends UpdateCompanion<EmailTemplate> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<String> name;
  final Value<String> subject;
  final Value<String> body;
  const EmailTemplatesCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.name = const Value.absent(),
    this.subject = const Value.absent(),
    this.body = const Value.absent(),
  });
  EmailTemplatesCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required String name,
    required String subject,
    required String body,
  }) : accountId = Value(accountId),
       name = Value(name),
       subject = Value(subject),
       body = Value(body);
  static Insertable<EmailTemplate> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? name,
    Expression<String>? subject,
    Expression<String>? body,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (name != null) 'name': name,
      if (subject != null) 'subject': subject,
      if (body != null) 'body': body,
    });
  }

  EmailTemplatesCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<String>? name,
    Value<String>? subject,
    Value<String>? body,
  }) {
    return EmailTemplatesCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      name: name ?? this.name,
      subject: subject ?? this.subject,
      body: body ?? this.body,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmailTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('name: $name, ')
          ..write('subject: $subject, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts with TableInfo<$ContactsTable, Contact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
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
  static const VerificationMeta _lastSeenMeta = const VerificationMeta(
    'lastSeen',
  );
  @override
  late final GeneratedColumn<DateTime> lastSeen = GeneratedColumn<DateTime>(
    'last_seen',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: Constant(DateTime.fromMillisecondsSinceEpoch(0)),
  );
  @override
  List<GeneratedColumn> get $columns => [id, accountId, email, name, lastSeen];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Contact> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('last_seen')) {
      context.handle(
        _lastSeenMeta,
        lastSeen.isAcceptableOrUnknown(data['last_seen']!, _lastSeenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {accountId, email},
  ];
  @override
  Contact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contact(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      lastSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_seen'],
      )!,
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }
}

class Contact extends DataClass implements Insertable<Contact> {
  final int id;
  final int accountId;
  final String email;
  final String name;
  final DateTime lastSeen;
  const Contact({
    required this.id,
    required this.accountId,
    required this.email,
    required this.name,
    required this.lastSeen,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<int>(accountId);
    map['email'] = Variable<String>(email);
    map['name'] = Variable<String>(name);
    map['last_seen'] = Variable<DateTime>(lastSeen);
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      id: Value(id),
      accountId: Value(accountId),
      email: Value(email),
      name: Value(name),
      lastSeen: Value(lastSeen),
    );
  }

  factory Contact.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contact(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<int>(json['accountId']),
      email: serializer.fromJson<String>(json['email']),
      name: serializer.fromJson<String>(json['name']),
      lastSeen: serializer.fromJson<DateTime>(json['lastSeen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<int>(accountId),
      'email': serializer.toJson<String>(email),
      'name': serializer.toJson<String>(name),
      'lastSeen': serializer.toJson<DateTime>(lastSeen),
    };
  }

  Contact copyWith({
    int? id,
    int? accountId,
    String? email,
    String? name,
    DateTime? lastSeen,
  }) => Contact(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    email: email ?? this.email,
    name: name ?? this.name,
    lastSeen: lastSeen ?? this.lastSeen,
  );
  Contact copyWithCompanion(ContactsCompanion data) {
    return Contact(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      email: data.email.present ? data.email.value : this.email,
      name: data.name.present ? data.name.value : this.name,
      lastSeen: data.lastSeen.present ? data.lastSeen.value : this.lastSeen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contact(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('email: $email, ')
          ..write('name: $name, ')
          ..write('lastSeen: $lastSeen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, accountId, email, name, lastSeen);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contact &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.email == this.email &&
          other.name == this.name &&
          other.lastSeen == this.lastSeen);
}

class ContactsCompanion extends UpdateCompanion<Contact> {
  final Value<int> id;
  final Value<int> accountId;
  final Value<String> email;
  final Value<String> name;
  final Value<DateTime> lastSeen;
  const ContactsCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.email = const Value.absent(),
    this.name = const Value.absent(),
    this.lastSeen = const Value.absent(),
  });
  ContactsCompanion.insert({
    this.id = const Value.absent(),
    required int accountId,
    required String email,
    required String name,
    this.lastSeen = const Value.absent(),
  }) : accountId = Value(accountId),
       email = Value(email),
       name = Value(name);
  static Insertable<Contact> custom({
    Expression<int>? id,
    Expression<int>? accountId,
    Expression<String>? email,
    Expression<String>? name,
    Expression<DateTime>? lastSeen,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (email != null) 'email': email,
      if (name != null) 'name': name,
      if (lastSeen != null) 'last_seen': lastSeen,
    });
  }

  ContactsCompanion copyWith({
    Value<int>? id,
    Value<int>? accountId,
    Value<String>? email,
    Value<String>? name,
    Value<DateTime>? lastSeen,
  }) {
    return ContactsCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      email: email ?? this.email,
      name: name ?? this.name,
      lastSeen: lastSeen ?? this.lastSeen,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lastSeen.present) {
      map['last_seen'] = Variable<DateTime>(lastSeen.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('email: $email, ')
          ..write('name: $name, ')
          ..write('lastSeen: $lastSeen')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $CachedEmailsTable cachedEmails = $CachedEmailsTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $EmailRulesTable emailRules = $EmailRulesTable(this);
  late final $ScheduledEmailsTable scheduledEmails = $ScheduledEmailsTable(
    this,
  );
  late final $BlockedSendersTable blockedSenders = $BlockedSendersTable(this);
  late final $EmailTemplatesTable emailTemplates = $EmailTemplatesTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accounts,
    cachedEmails,
    attachments,
    emailRules,
    scheduledEmails,
    blockedSenders,
    emailTemplates,
    contacts,
  ];
}

typedef $$AccountsTableCreateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      required String email,
      required String name,
      required String imapServer,
      required int imapPort,
      required String smtpServer,
      required int smtpPort,
      Value<String?> signature,
    });
typedef $$AccountsTableUpdateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      Value<String> email,
      Value<String> name,
      Value<String> imapServer,
      Value<int> imapPort,
      Value<String> smtpServer,
      Value<int> smtpPort,
      Value<String?> signature,
    });

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CachedEmailsTable, List<CachedEmail>>
  _cachedEmailsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cachedEmails,
    aliasName: 'accounts__id__cached_emails__account_id',
  );

  $$CachedEmailsTableProcessedTableManager get cachedEmailsRefs {
    final manager = $$CachedEmailsTableTableManager(
      $_db,
      $_db.cachedEmails,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cachedEmailsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EmailRulesTable, List<EmailRule>>
  _emailRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.emailRules,
    aliasName: 'accounts__id__email_rules__account_id',
  );

  $$EmailRulesTableProcessedTableManager get emailRulesRefs {
    final manager = $$EmailRulesTableTableManager(
      $_db,
      $_db.emailRules,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_emailRulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ScheduledEmailsTable, List<ScheduledEmail>>
  _scheduledEmailsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scheduledEmails,
    aliasName: 'accounts__id__scheduled_emails__account_id',
  );

  $$ScheduledEmailsTableProcessedTableManager get scheduledEmailsRefs {
    final manager = $$ScheduledEmailsTableTableManager(
      $_db,
      $_db.scheduledEmails,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scheduledEmailsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BlockedSendersTable, List<BlockedSender>>
  _blockedSendersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.blockedSenders,
    aliasName: 'accounts__id__blocked_senders__account_id',
  );

  $$BlockedSendersTableProcessedTableManager get blockedSendersRefs {
    final manager = $$BlockedSendersTableTableManager(
      $_db,
      $_db.blockedSenders,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_blockedSendersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EmailTemplatesTable, List<EmailTemplate>>
  _emailTemplatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.emailTemplates,
    aliasName: 'accounts__id__email_templates__account_id',
  );

  $$EmailTemplatesTableProcessedTableManager get emailTemplatesRefs {
    final manager = $$EmailTemplatesTableTableManager(
      $_db,
      $_db.emailTemplates,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_emailTemplatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContactsTable, List<Contact>> _contactsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.contacts,
    aliasName: 'accounts__id__contacts__account_id',
  );

  $$ContactsTableProcessedTableManager get contactsRefs {
    final manager = $$ContactsTableTableManager(
      $_db,
      $_db.contacts,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_contactsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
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

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imapServer => $composableBuilder(
    column: $table.imapServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get imapPort => $composableBuilder(
    column: $table.imapPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get smtpPort => $composableBuilder(
    column: $table.smtpPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signature => $composableBuilder(
    column: $table.signature,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> cachedEmailsRefs(
    Expression<bool> Function($$CachedEmailsTableFilterComposer f) f,
  ) {
    final $$CachedEmailsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cachedEmails,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedEmailsTableFilterComposer(
            $db: $db,
            $table: $db.cachedEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> emailRulesRefs(
    Expression<bool> Function($$EmailRulesTableFilterComposer f) f,
  ) {
    final $$EmailRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.emailRules,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmailRulesTableFilterComposer(
            $db: $db,
            $table: $db.emailRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> scheduledEmailsRefs(
    Expression<bool> Function($$ScheduledEmailsTableFilterComposer f) f,
  ) {
    final $$ScheduledEmailsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduledEmails,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduledEmailsTableFilterComposer(
            $db: $db,
            $table: $db.scheduledEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> blockedSendersRefs(
    Expression<bool> Function($$BlockedSendersTableFilterComposer f) f,
  ) {
    final $$BlockedSendersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.blockedSenders,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlockedSendersTableFilterComposer(
            $db: $db,
            $table: $db.blockedSenders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> emailTemplatesRefs(
    Expression<bool> Function($$EmailTemplatesTableFilterComposer f) f,
  ) {
    final $$EmailTemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.emailTemplates,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmailTemplatesTableFilterComposer(
            $db: $db,
            $table: $db.emailTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contactsRefs(
    Expression<bool> Function($$ContactsTableFilterComposer f) f,
  ) {
    final $$ContactsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableFilterComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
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

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imapServer => $composableBuilder(
    column: $table.imapServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get imapPort => $composableBuilder(
    column: $table.imapPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get smtpPort => $composableBuilder(
    column: $table.smtpPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signature => $composableBuilder(
    column: $table.signature,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imapServer => $composableBuilder(
    column: $table.imapServer,
    builder: (column) => column,
  );

  GeneratedColumn<int> get imapPort =>
      $composableBuilder(column: $table.imapPort, builder: (column) => column);

  GeneratedColumn<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => column,
  );

  GeneratedColumn<int> get smtpPort =>
      $composableBuilder(column: $table.smtpPort, builder: (column) => column);

  GeneratedColumn<String> get signature =>
      $composableBuilder(column: $table.signature, builder: (column) => column);

  Expression<T> cachedEmailsRefs<T extends Object>(
    Expression<T> Function($$CachedEmailsTableAnnotationComposer a) f,
  ) {
    final $$CachedEmailsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cachedEmails,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedEmailsTableAnnotationComposer(
            $db: $db,
            $table: $db.cachedEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> emailRulesRefs<T extends Object>(
    Expression<T> Function($$EmailRulesTableAnnotationComposer a) f,
  ) {
    final $$EmailRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.emailRules,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmailRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.emailRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> scheduledEmailsRefs<T extends Object>(
    Expression<T> Function($$ScheduledEmailsTableAnnotationComposer a) f,
  ) {
    final $$ScheduledEmailsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduledEmails,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduledEmailsTableAnnotationComposer(
            $db: $db,
            $table: $db.scheduledEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> blockedSendersRefs<T extends Object>(
    Expression<T> Function($$BlockedSendersTableAnnotationComposer a) f,
  ) {
    final $$BlockedSendersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.blockedSenders,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlockedSendersTableAnnotationComposer(
            $db: $db,
            $table: $db.blockedSenders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> emailTemplatesRefs<T extends Object>(
    Expression<T> Function($$EmailTemplatesTableAnnotationComposer a) f,
  ) {
    final $$EmailTemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.emailTemplates,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmailTemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.emailTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contactsRefs<T extends Object>(
    Expression<T> Function($$ContactsTableAnnotationComposer a) f,
  ) {
    final $$ContactsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableAnnotationComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({
            bool cachedEmailsRefs,
            bool emailRulesRefs,
            bool scheduledEmailsRefs,
            bool blockedSendersRefs,
            bool emailTemplatesRefs,
            bool contactsRefs,
          })
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imapServer = const Value.absent(),
                Value<int> imapPort = const Value.absent(),
                Value<String> smtpServer = const Value.absent(),
                Value<int> smtpPort = const Value.absent(),
                Value<String?> signature = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                email: email,
                name: name,
                imapServer: imapServer,
                imapPort: imapPort,
                smtpServer: smtpServer,
                smtpPort: smtpPort,
                signature: signature,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String email,
                required String name,
                required String imapServer,
                required int imapPort,
                required String smtpServer,
                required int smtpPort,
                Value<String?> signature = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                email: email,
                name: name,
                imapServer: imapServer,
                imapPort: imapPort,
                smtpServer: smtpServer,
                smtpPort: smtpPort,
                signature: signature,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cachedEmailsRefs = false,
                emailRulesRefs = false,
                scheduledEmailsRefs = false,
                blockedSendersRefs = false,
                emailTemplatesRefs = false,
                contactsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (cachedEmailsRefs) db.cachedEmails,
                    if (emailRulesRefs) db.emailRules,
                    if (scheduledEmailsRefs) db.scheduledEmails,
                    if (blockedSendersRefs) db.blockedSenders,
                    if (emailTemplatesRefs) db.emailTemplates,
                    if (contactsRefs) db.contacts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (cachedEmailsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          CachedEmail
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._cachedEmailsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).cachedEmailsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (emailRulesRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          EmailRule
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._emailRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).emailRulesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (scheduledEmailsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          ScheduledEmail
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._scheduledEmailsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).scheduledEmailsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (blockedSendersRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          BlockedSender
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._blockedSendersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).blockedSendersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (emailTemplatesRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          EmailTemplate
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._emailTemplatesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).emailTemplatesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (contactsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          Contact
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._contactsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).contactsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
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

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({
        bool cachedEmailsRefs,
        bool emailRulesRefs,
        bool scheduledEmailsRefs,
        bool blockedSendersRefs,
        bool emailTemplatesRefs,
        bool contactsRefs,
      })
    >;
typedef $$CachedEmailsTableCreateCompanionBuilder =
    CachedEmailsCompanion Function({
      Value<int> id,
      required int accountId,
      required String messageId,
      required String fromName,
      required String fromEmail,
      Value<String?> toEmail,
      Value<String?> ccEmail,
      Value<String?> bccEmail,
      required String subject,
      Value<String?> bodyHtml,
      Value<String?> bodyText,
      required DateTime receivedAt,
      Value<bool> isRead,
      Value<bool> isStarred,
      Value<bool> hasAttachments,
      Value<String> folder,
      Value<DateTime?> snoozedUntil,
    });
typedef $$CachedEmailsTableUpdateCompanionBuilder =
    CachedEmailsCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<String> messageId,
      Value<String> fromName,
      Value<String> fromEmail,
      Value<String?> toEmail,
      Value<String?> ccEmail,
      Value<String?> bccEmail,
      Value<String> subject,
      Value<String?> bodyHtml,
      Value<String?> bodyText,
      Value<DateTime> receivedAt,
      Value<bool> isRead,
      Value<bool> isStarred,
      Value<bool> hasAttachments,
      Value<String> folder,
      Value<DateTime?> snoozedUntil,
    });

final class $$CachedEmailsTableReferences
    extends BaseReferences<_$AppDatabase, $CachedEmailsTable, CachedEmail> {
  $$CachedEmailsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('cached_emails__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AttachmentsTable, List<Attachment>>
  _attachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attachments,
    aliasName: 'cached_emails__id__attachments__email_id',
  );

  $$AttachmentsTableProcessedTableManager get attachmentsRefs {
    final manager = $$AttachmentsTableTableManager(
      $_db,
      $_db.attachments,
    ).filter((f) => f.emailId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_attachmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CachedEmailsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedEmailsTable> {
  $$CachedEmailsTableFilterComposer({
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

  ColumnFilters<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromEmail => $composableBuilder(
    column: $table.fromEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toEmail => $composableBuilder(
    column: $table.toEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ccEmail => $composableBuilder(
    column: $table.ccEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bccEmail => $composableBuilder(
    column: $table.bccEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyHtml => $composableBuilder(
    column: $table.bodyHtml,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyText => $composableBuilder(
    column: $table.bodyText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStarred => $composableBuilder(
    column: $table.isStarred,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasAttachments => $composableBuilder(
    column: $table.hasAttachments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folder => $composableBuilder(
    column: $table.folder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> attachmentsRefs(
    Expression<bool> Function($$AttachmentsTableFilterComposer f) f,
  ) {
    final $$AttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.emailId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CachedEmailsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedEmailsTable> {
  $$CachedEmailsTableOrderingComposer({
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

  ColumnOrderings<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromEmail => $composableBuilder(
    column: $table.fromEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toEmail => $composableBuilder(
    column: $table.toEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ccEmail => $composableBuilder(
    column: $table.ccEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bccEmail => $composableBuilder(
    column: $table.bccEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyHtml => $composableBuilder(
    column: $table.bodyHtml,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyText => $composableBuilder(
    column: $table.bodyText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStarred => $composableBuilder(
    column: $table.isStarred,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasAttachments => $composableBuilder(
    column: $table.hasAttachments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folder => $composableBuilder(
    column: $table.folder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CachedEmailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedEmailsTable> {
  $$CachedEmailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<String> get fromEmail =>
      $composableBuilder(column: $table.fromEmail, builder: (column) => column);

  GeneratedColumn<String> get toEmail =>
      $composableBuilder(column: $table.toEmail, builder: (column) => column);

  GeneratedColumn<String> get ccEmail =>
      $composableBuilder(column: $table.ccEmail, builder: (column) => column);

  GeneratedColumn<String> get bccEmail =>
      $composableBuilder(column: $table.bccEmail, builder: (column) => column);

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get bodyHtml =>
      $composableBuilder(column: $table.bodyHtml, builder: (column) => column);

  GeneratedColumn<String> get bodyText =>
      $composableBuilder(column: $table.bodyText, builder: (column) => column);

  GeneratedColumn<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<bool> get isStarred =>
      $composableBuilder(column: $table.isStarred, builder: (column) => column);

  GeneratedColumn<bool> get hasAttachments => $composableBuilder(
    column: $table.hasAttachments,
    builder: (column) => column,
  );

  GeneratedColumn<String> get folder =>
      $composableBuilder(column: $table.folder, builder: (column) => column);

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> attachmentsRefs<T extends Object>(
    Expression<T> Function($$AttachmentsTableAnnotationComposer a) f,
  ) {
    final $$AttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.emailId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CachedEmailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedEmailsTable,
          CachedEmail,
          $$CachedEmailsTableFilterComposer,
          $$CachedEmailsTableOrderingComposer,
          $$CachedEmailsTableAnnotationComposer,
          $$CachedEmailsTableCreateCompanionBuilder,
          $$CachedEmailsTableUpdateCompanionBuilder,
          (CachedEmail, $$CachedEmailsTableReferences),
          CachedEmail,
          PrefetchHooks Function({bool accountId, bool attachmentsRefs})
        > {
  $$CachedEmailsTableTableManager(_$AppDatabase db, $CachedEmailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedEmailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedEmailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedEmailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String> messageId = const Value.absent(),
                Value<String> fromName = const Value.absent(),
                Value<String> fromEmail = const Value.absent(),
                Value<String?> toEmail = const Value.absent(),
                Value<String?> ccEmail = const Value.absent(),
                Value<String?> bccEmail = const Value.absent(),
                Value<String> subject = const Value.absent(),
                Value<String?> bodyHtml = const Value.absent(),
                Value<String?> bodyText = const Value.absent(),
                Value<DateTime> receivedAt = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<bool> isStarred = const Value.absent(),
                Value<bool> hasAttachments = const Value.absent(),
                Value<String> folder = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
              }) => CachedEmailsCompanion(
                id: id,
                accountId: accountId,
                messageId: messageId,
                fromName: fromName,
                fromEmail: fromEmail,
                toEmail: toEmail,
                ccEmail: ccEmail,
                bccEmail: bccEmail,
                subject: subject,
                bodyHtml: bodyHtml,
                bodyText: bodyText,
                receivedAt: receivedAt,
                isRead: isRead,
                isStarred: isStarred,
                hasAttachments: hasAttachments,
                folder: folder,
                snoozedUntil: snoozedUntil,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required String messageId,
                required String fromName,
                required String fromEmail,
                Value<String?> toEmail = const Value.absent(),
                Value<String?> ccEmail = const Value.absent(),
                Value<String?> bccEmail = const Value.absent(),
                required String subject,
                Value<String?> bodyHtml = const Value.absent(),
                Value<String?> bodyText = const Value.absent(),
                required DateTime receivedAt,
                Value<bool> isRead = const Value.absent(),
                Value<bool> isStarred = const Value.absent(),
                Value<bool> hasAttachments = const Value.absent(),
                Value<String> folder = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
              }) => CachedEmailsCompanion.insert(
                id: id,
                accountId: accountId,
                messageId: messageId,
                fromName: fromName,
                fromEmail: fromEmail,
                toEmail: toEmail,
                ccEmail: ccEmail,
                bccEmail: bccEmail,
                subject: subject,
                bodyHtml: bodyHtml,
                bodyText: bodyText,
                receivedAt: receivedAt,
                isRead: isRead,
                isStarred: isStarred,
                hasAttachments: hasAttachments,
                folder: folder,
                snoozedUntil: snoozedUntil,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CachedEmailsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({accountId = false, attachmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (attachmentsRefs) db.attachments,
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
                        if (accountId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.accountId,
                                    referencedTable:
                                        $$CachedEmailsTableReferences
                                            ._accountIdTable(db),
                                    referencedColumn:
                                        $$CachedEmailsTableReferences
                                            ._accountIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (attachmentsRefs)
                        await $_getPrefetchedData<
                          CachedEmail,
                          $CachedEmailsTable,
                          Attachment
                        >(
                          currentTable: table,
                          referencedTable: $$CachedEmailsTableReferences
                              ._attachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CachedEmailsTableReferences(
                                db,
                                table,
                                p0,
                              ).attachmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.emailId == item.id,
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

typedef $$CachedEmailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedEmailsTable,
      CachedEmail,
      $$CachedEmailsTableFilterComposer,
      $$CachedEmailsTableOrderingComposer,
      $$CachedEmailsTableAnnotationComposer,
      $$CachedEmailsTableCreateCompanionBuilder,
      $$CachedEmailsTableUpdateCompanionBuilder,
      (CachedEmail, $$CachedEmailsTableReferences),
      CachedEmail,
      PrefetchHooks Function({bool accountId, bool attachmentsRefs})
    >;
typedef $$AttachmentsTableCreateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<int> id,
      required int emailId,
      required String fileName,
      Value<String?> mimeType,
      Value<int?> size,
      Value<String?> localPath,
    });
typedef $$AttachmentsTableUpdateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<int> id,
      Value<int> emailId,
      Value<String> fileName,
      Value<String?> mimeType,
      Value<int?> size,
      Value<String?> localPath,
    });

final class $$AttachmentsTableReferences
    extends BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment> {
  $$AttachmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CachedEmailsTable _emailIdTable(_$AppDatabase db) =>
      db.cachedEmails.createAlias('attachments__email_id__cached_emails__id');

  $$CachedEmailsTableProcessedTableManager get emailId {
    final $_column = $_itemColumn<int>('email_id')!;

    final manager = $$CachedEmailsTableTableManager(
      $_db,
      $_db.cachedEmails,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_emailIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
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

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  $$CachedEmailsTableFilterComposer get emailId {
    final $$CachedEmailsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.emailId,
      referencedTable: $db.cachedEmails,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedEmailsTableFilterComposer(
            $db: $db,
            $table: $db.cachedEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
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

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  $$CachedEmailsTableOrderingComposer get emailId {
    final $$CachedEmailsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.emailId,
      referencedTable: $db.cachedEmails,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedEmailsTableOrderingComposer(
            $db: $db,
            $table: $db.cachedEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  $$CachedEmailsTableAnnotationComposer get emailId {
    final $$CachedEmailsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.emailId,
      referencedTable: $db.cachedEmails,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedEmailsTableAnnotationComposer(
            $db: $db,
            $table: $db.cachedEmails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentsTable,
          Attachment,
          $$AttachmentsTableFilterComposer,
          $$AttachmentsTableOrderingComposer,
          $$AttachmentsTableAnnotationComposer,
          $$AttachmentsTableCreateCompanionBuilder,
          $$AttachmentsTableUpdateCompanionBuilder,
          (Attachment, $$AttachmentsTableReferences),
          Attachment,
          PrefetchHooks Function({bool emailId})
        > {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> emailId = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> size = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
              }) => AttachmentsCompanion(
                id: id,
                emailId: emailId,
                fileName: fileName,
                mimeType: mimeType,
                size: size,
                localPath: localPath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int emailId,
                required String fileName,
                Value<String?> mimeType = const Value.absent(),
                Value<int?> size = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
              }) => AttachmentsCompanion.insert(
                id: id,
                emailId: emailId,
                fileName: fileName,
                mimeType: mimeType,
                size: size,
                localPath: localPath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({emailId = false}) {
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
                    if (emailId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.emailId,
                                referencedTable: $$AttachmentsTableReferences
                                    ._emailIdTable(db),
                                referencedColumn: $$AttachmentsTableReferences
                                    ._emailIdTable(db)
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

typedef $$AttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentsTable,
      Attachment,
      $$AttachmentsTableFilterComposer,
      $$AttachmentsTableOrderingComposer,
      $$AttachmentsTableAnnotationComposer,
      $$AttachmentsTableCreateCompanionBuilder,
      $$AttachmentsTableUpdateCompanionBuilder,
      (Attachment, $$AttachmentsTableReferences),
      Attachment,
      PrefetchHooks Function({bool emailId})
    >;
typedef $$EmailRulesTableCreateCompanionBuilder =
    EmailRulesCompanion Function({
      Value<int> id,
      required int accountId,
      required String name,
      required String conditionField,
      required String conditionValue,
      required String action,
      Value<bool> enabled,
    });
typedef $$EmailRulesTableUpdateCompanionBuilder =
    EmailRulesCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<String> name,
      Value<String> conditionField,
      Value<String> conditionValue,
      Value<String> action,
      Value<bool> enabled,
    });

final class $$EmailRulesTableReferences
    extends BaseReferences<_$AppDatabase, $EmailRulesTable, EmailRule> {
  $$EmailRulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('email_rules__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EmailRulesTableFilterComposer
    extends Composer<_$AppDatabase, $EmailRulesTable> {
  $$EmailRulesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditionField => $composableBuilder(
    column: $table.conditionField,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditionValue => $composableBuilder(
    column: $table.conditionValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $EmailRulesTable> {
  $$EmailRulesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditionField => $composableBuilder(
    column: $table.conditionField,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditionValue => $composableBuilder(
    column: $table.conditionValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmailRulesTable> {
  $$EmailRulesTableAnnotationComposer({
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

  GeneratedColumn<String> get conditionField => $composableBuilder(
    column: $table.conditionField,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conditionValue => $composableBuilder(
    column: $table.conditionValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmailRulesTable,
          EmailRule,
          $$EmailRulesTableFilterComposer,
          $$EmailRulesTableOrderingComposer,
          $$EmailRulesTableAnnotationComposer,
          $$EmailRulesTableCreateCompanionBuilder,
          $$EmailRulesTableUpdateCompanionBuilder,
          (EmailRule, $$EmailRulesTableReferences),
          EmailRule,
          PrefetchHooks Function({bool accountId})
        > {
  $$EmailRulesTableTableManager(_$AppDatabase db, $EmailRulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmailRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmailRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmailRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> conditionField = const Value.absent(),
                Value<String> conditionValue = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => EmailRulesCompanion(
                id: id,
                accountId: accountId,
                name: name,
                conditionField: conditionField,
                conditionValue: conditionValue,
                action: action,
                enabled: enabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required String name,
                required String conditionField,
                required String conditionValue,
                required String action,
                Value<bool> enabled = const Value.absent(),
              }) => EmailRulesCompanion.insert(
                id: id,
                accountId: accountId,
                name: name,
                conditionField: conditionField,
                conditionValue: conditionValue,
                action: action,
                enabled: enabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EmailRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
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
                    if (accountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.accountId,
                                referencedTable: $$EmailRulesTableReferences
                                    ._accountIdTable(db),
                                referencedColumn: $$EmailRulesTableReferences
                                    ._accountIdTable(db)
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

typedef $$EmailRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmailRulesTable,
      EmailRule,
      $$EmailRulesTableFilterComposer,
      $$EmailRulesTableOrderingComposer,
      $$EmailRulesTableAnnotationComposer,
      $$EmailRulesTableCreateCompanionBuilder,
      $$EmailRulesTableUpdateCompanionBuilder,
      (EmailRule, $$EmailRulesTableReferences),
      EmailRule,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$ScheduledEmailsTableCreateCompanionBuilder =
    ScheduledEmailsCompanion Function({
      Value<int> id,
      required int accountId,
      required String to,
      Value<String?> cc,
      Value<String?> bcc,
      required String subject,
      required String body,
      Value<String?> recipientName,
      Value<String?> recipientDesignation,
      Value<String?> attachments,
      required DateTime sendAt,
      Value<String> status,
      Value<DateTime> createdAt,
    });
typedef $$ScheduledEmailsTableUpdateCompanionBuilder =
    ScheduledEmailsCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<String> to,
      Value<String?> cc,
      Value<String?> bcc,
      Value<String> subject,
      Value<String> body,
      Value<String?> recipientName,
      Value<String?> recipientDesignation,
      Value<String?> attachments,
      Value<DateTime> sendAt,
      Value<String> status,
      Value<DateTime> createdAt,
    });

final class $$ScheduledEmailsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ScheduledEmailsTable, ScheduledEmail> {
  $$ScheduledEmailsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('scheduled_emails__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScheduledEmailsTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduledEmailsTable> {
  $$ScheduledEmailsTableFilterComposer({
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

  ColumnFilters<String> get to => $composableBuilder(
    column: $table.to,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cc => $composableBuilder(
    column: $table.cc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bcc => $composableBuilder(
    column: $table.bcc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipientName => $composableBuilder(
    column: $table.recipientName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipientDesignation => $composableBuilder(
    column: $table.recipientDesignation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sendAt => $composableBuilder(
    column: $table.sendAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduledEmailsTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduledEmailsTable> {
  $$ScheduledEmailsTableOrderingComposer({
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

  ColumnOrderings<String> get to => $composableBuilder(
    column: $table.to,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cc => $composableBuilder(
    column: $table.cc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bcc => $composableBuilder(
    column: $table.bcc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipientName => $composableBuilder(
    column: $table.recipientName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipientDesignation => $composableBuilder(
    column: $table.recipientDesignation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sendAt => $composableBuilder(
    column: $table.sendAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduledEmailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduledEmailsTable> {
  $$ScheduledEmailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get to =>
      $composableBuilder(column: $table.to, builder: (column) => column);

  GeneratedColumn<String> get cc =>
      $composableBuilder(column: $table.cc, builder: (column) => column);

  GeneratedColumn<String> get bcc =>
      $composableBuilder(column: $table.bcc, builder: (column) => column);

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get recipientName => $composableBuilder(
    column: $table.recipientName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recipientDesignation => $composableBuilder(
    column: $table.recipientDesignation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sendAt =>
      $composableBuilder(column: $table.sendAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduledEmailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduledEmailsTable,
          ScheduledEmail,
          $$ScheduledEmailsTableFilterComposer,
          $$ScheduledEmailsTableOrderingComposer,
          $$ScheduledEmailsTableAnnotationComposer,
          $$ScheduledEmailsTableCreateCompanionBuilder,
          $$ScheduledEmailsTableUpdateCompanionBuilder,
          (ScheduledEmail, $$ScheduledEmailsTableReferences),
          ScheduledEmail,
          PrefetchHooks Function({bool accountId})
        > {
  $$ScheduledEmailsTableTableManager(
    _$AppDatabase db,
    $ScheduledEmailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduledEmailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScheduledEmailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScheduledEmailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String> to = const Value.absent(),
                Value<String?> cc = const Value.absent(),
                Value<String?> bcc = const Value.absent(),
                Value<String> subject = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String?> recipientName = const Value.absent(),
                Value<String?> recipientDesignation = const Value.absent(),
                Value<String?> attachments = const Value.absent(),
                Value<DateTime> sendAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ScheduledEmailsCompanion(
                id: id,
                accountId: accountId,
                to: to,
                cc: cc,
                bcc: bcc,
                subject: subject,
                body: body,
                recipientName: recipientName,
                recipientDesignation: recipientDesignation,
                attachments: attachments,
                sendAt: sendAt,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required String to,
                Value<String?> cc = const Value.absent(),
                Value<String?> bcc = const Value.absent(),
                required String subject,
                required String body,
                Value<String?> recipientName = const Value.absent(),
                Value<String?> recipientDesignation = const Value.absent(),
                Value<String?> attachments = const Value.absent(),
                required DateTime sendAt,
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ScheduledEmailsCompanion.insert(
                id: id,
                accountId: accountId,
                to: to,
                cc: cc,
                bcc: bcc,
                subject: subject,
                body: body,
                recipientName: recipientName,
                recipientDesignation: recipientDesignation,
                attachments: attachments,
                sendAt: sendAt,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ScheduledEmailsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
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
                    if (accountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.accountId,
                                referencedTable:
                                    $$ScheduledEmailsTableReferences
                                        ._accountIdTable(db),
                                referencedColumn:
                                    $$ScheduledEmailsTableReferences
                                        ._accountIdTable(db)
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

typedef $$ScheduledEmailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduledEmailsTable,
      ScheduledEmail,
      $$ScheduledEmailsTableFilterComposer,
      $$ScheduledEmailsTableOrderingComposer,
      $$ScheduledEmailsTableAnnotationComposer,
      $$ScheduledEmailsTableCreateCompanionBuilder,
      $$ScheduledEmailsTableUpdateCompanionBuilder,
      (ScheduledEmail, $$ScheduledEmailsTableReferences),
      ScheduledEmail,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$BlockedSendersTableCreateCompanionBuilder =
    BlockedSendersCompanion Function({
      Value<int> id,
      required int accountId,
      required String pattern,
      Value<DateTime> createdAt,
    });
typedef $$BlockedSendersTableUpdateCompanionBuilder =
    BlockedSendersCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<String> pattern,
      Value<DateTime> createdAt,
    });

final class $$BlockedSendersTableReferences
    extends BaseReferences<_$AppDatabase, $BlockedSendersTable, BlockedSender> {
  $$BlockedSendersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('blocked_senders__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BlockedSendersTableFilterComposer
    extends Composer<_$AppDatabase, $BlockedSendersTable> {
  $$BlockedSendersTableFilterComposer({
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

  ColumnFilters<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BlockedSendersTableOrderingComposer
    extends Composer<_$AppDatabase, $BlockedSendersTable> {
  $$BlockedSendersTableOrderingComposer({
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

  ColumnOrderings<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BlockedSendersTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlockedSendersTable> {
  $$BlockedSendersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pattern =>
      $composableBuilder(column: $table.pattern, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BlockedSendersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlockedSendersTable,
          BlockedSender,
          $$BlockedSendersTableFilterComposer,
          $$BlockedSendersTableOrderingComposer,
          $$BlockedSendersTableAnnotationComposer,
          $$BlockedSendersTableCreateCompanionBuilder,
          $$BlockedSendersTableUpdateCompanionBuilder,
          (BlockedSender, $$BlockedSendersTableReferences),
          BlockedSender,
          PrefetchHooks Function({bool accountId})
        > {
  $$BlockedSendersTableTableManager(
    _$AppDatabase db,
    $BlockedSendersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlockedSendersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlockedSendersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlockedSendersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String> pattern = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BlockedSendersCompanion(
                id: id,
                accountId: accountId,
                pattern: pattern,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required String pattern,
                Value<DateTime> createdAt = const Value.absent(),
              }) => BlockedSendersCompanion.insert(
                id: id,
                accountId: accountId,
                pattern: pattern,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BlockedSendersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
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
                    if (accountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.accountId,
                                referencedTable: $$BlockedSendersTableReferences
                                    ._accountIdTable(db),
                                referencedColumn:
                                    $$BlockedSendersTableReferences
                                        ._accountIdTable(db)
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

typedef $$BlockedSendersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlockedSendersTable,
      BlockedSender,
      $$BlockedSendersTableFilterComposer,
      $$BlockedSendersTableOrderingComposer,
      $$BlockedSendersTableAnnotationComposer,
      $$BlockedSendersTableCreateCompanionBuilder,
      $$BlockedSendersTableUpdateCompanionBuilder,
      (BlockedSender, $$BlockedSendersTableReferences),
      BlockedSender,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$EmailTemplatesTableCreateCompanionBuilder =
    EmailTemplatesCompanion Function({
      Value<int> id,
      required int accountId,
      required String name,
      required String subject,
      required String body,
    });
typedef $$EmailTemplatesTableUpdateCompanionBuilder =
    EmailTemplatesCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<String> name,
      Value<String> subject,
      Value<String> body,
    });

final class $$EmailTemplatesTableReferences
    extends BaseReferences<_$AppDatabase, $EmailTemplatesTable, EmailTemplate> {
  $$EmailTemplatesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('email_templates__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EmailTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $EmailTemplatesTable> {
  $$EmailTemplatesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $EmailTemplatesTable> {
  $$EmailTemplatesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmailTemplatesTable> {
  $$EmailTemplatesTableAnnotationComposer({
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

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmailTemplatesTable,
          EmailTemplate,
          $$EmailTemplatesTableFilterComposer,
          $$EmailTemplatesTableOrderingComposer,
          $$EmailTemplatesTableAnnotationComposer,
          $$EmailTemplatesTableCreateCompanionBuilder,
          $$EmailTemplatesTableUpdateCompanionBuilder,
          (EmailTemplate, $$EmailTemplatesTableReferences),
          EmailTemplate,
          PrefetchHooks Function({bool accountId})
        > {
  $$EmailTemplatesTableTableManager(
    _$AppDatabase db,
    $EmailTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmailTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmailTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmailTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> subject = const Value.absent(),
                Value<String> body = const Value.absent(),
              }) => EmailTemplatesCompanion(
                id: id,
                accountId: accountId,
                name: name,
                subject: subject,
                body: body,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required String name,
                required String subject,
                required String body,
              }) => EmailTemplatesCompanion.insert(
                id: id,
                accountId: accountId,
                name: name,
                subject: subject,
                body: body,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EmailTemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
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
                    if (accountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.accountId,
                                referencedTable: $$EmailTemplatesTableReferences
                                    ._accountIdTable(db),
                                referencedColumn:
                                    $$EmailTemplatesTableReferences
                                        ._accountIdTable(db)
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

typedef $$EmailTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmailTemplatesTable,
      EmailTemplate,
      $$EmailTemplatesTableFilterComposer,
      $$EmailTemplatesTableOrderingComposer,
      $$EmailTemplatesTableAnnotationComposer,
      $$EmailTemplatesTableCreateCompanionBuilder,
      $$EmailTemplatesTableUpdateCompanionBuilder,
      (EmailTemplate, $$EmailTemplatesTableReferences),
      EmailTemplate,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$ContactsTableCreateCompanionBuilder =
    ContactsCompanion Function({
      Value<int> id,
      required int accountId,
      required String email,
      required String name,
      Value<DateTime> lastSeen,
    });
typedef $$ContactsTableUpdateCompanionBuilder =
    ContactsCompanion Function({
      Value<int> id,
      Value<int> accountId,
      Value<String> email,
      Value<String> name,
      Value<DateTime> lastSeen,
    });

final class $$ContactsTableReferences
    extends BaseReferences<_$AppDatabase, $ContactsTable, Contact> {
  $$ContactsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('contacts__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContactsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableFilterComposer({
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

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSeen => $composableBuilder(
    column: $table.lastSeen,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableOrderingComposer({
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

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSeen => $composableBuilder(
    column: $table.lastSeen,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeen =>
      $composableBuilder(column: $table.lastSeen, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactsTable,
          Contact,
          $$ContactsTableFilterComposer,
          $$ContactsTableOrderingComposer,
          $$ContactsTableAnnotationComposer,
          $$ContactsTableCreateCompanionBuilder,
          $$ContactsTableUpdateCompanionBuilder,
          (Contact, $$ContactsTableReferences),
          Contact,
          PrefetchHooks Function({bool accountId})
        > {
  $$ContactsTableTableManager(_$AppDatabase db, $ContactsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> lastSeen = const Value.absent(),
              }) => ContactsCompanion(
                id: id,
                accountId: accountId,
                email: email,
                name: name,
                lastSeen: lastSeen,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountId,
                required String email,
                required String name,
                Value<DateTime> lastSeen = const Value.absent(),
              }) => ContactsCompanion.insert(
                id: id,
                accountId: accountId,
                email: email,
                name: name,
                lastSeen: lastSeen,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ContactsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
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
                    if (accountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.accountId,
                                referencedTable: $$ContactsTableReferences
                                    ._accountIdTable(db),
                                referencedColumn: $$ContactsTableReferences
                                    ._accountIdTable(db)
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

typedef $$ContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactsTable,
      Contact,
      $$ContactsTableFilterComposer,
      $$ContactsTableOrderingComposer,
      $$ContactsTableAnnotationComposer,
      $$ContactsTableCreateCompanionBuilder,
      $$ContactsTableUpdateCompanionBuilder,
      (Contact, $$ContactsTableReferences),
      Contact,
      PrefetchHooks Function({bool accountId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$CachedEmailsTableTableManager get cachedEmails =>
      $$CachedEmailsTableTableManager(_db, _db.cachedEmails);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$EmailRulesTableTableManager get emailRules =>
      $$EmailRulesTableTableManager(_db, _db.emailRules);
  $$ScheduledEmailsTableTableManager get scheduledEmails =>
      $$ScheduledEmailsTableTableManager(_db, _db.scheduledEmails);
  $$BlockedSendersTableTableManager get blockedSenders =>
      $$BlockedSendersTableTableManager(_db, _db.blockedSenders);
  $$EmailTemplatesTableTableManager get emailTemplates =>
      $$EmailTemplatesTableTableManager(_db, _db.emailTemplates);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
}
