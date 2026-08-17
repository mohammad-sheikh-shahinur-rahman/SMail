import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../core/i18n/app_strings.dart';
import '../../core/services/avatar_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/services/settings_service.dart';
import '../../data/local/db/app_database.dart';
import '../../data/repositories/email_repository.dart';
import '../widgets/glass.dart';
import 'compose_screen.dart';
import 'contacts_screen.dart';
import 'email_detail_screen.dart';
import 'login_screen.dart';
import 'settings_screen.dart';

class InboxScreen extends StatefulWidget {
  final AppDatabase database;
  final SettingsService settings;
  const InboxScreen({super.key, required this.database, required this.settings});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  late EmailRepository _repository;
  bool _isSyncing = false;
  Account? _activeAccount;
  List<Account> _accounts = [];
  String _searchQuery = '';
  final _searchController = TextEditingController();

  // Navigation
  String _activeFolder = EmailFolder.inbox;
  bool _showStarred = false;
  bool _showSnoozed = false;
  bool _showScheduled = false;
  List<ScheduledEmail> _scheduled = [];
  int _olderOffset = 0;
  bool _isSearchingServer = false;

  // Bulk selection
  final Set<int> _selectedIds = {};
  bool get _selectionMode => _selectedIds.isNotEmpty;

  Timer? _autoSyncTimer;

  static const _folders = [
    (EmailFolder.inbox, Icons.inbox_outlined, 'Inbox'),
    (EmailFolder.sent, Icons.send_outlined, 'Sent'),
    (EmailFolder.drafts, Icons.drafts_outlined, 'Drafts'),
    (EmailFolder.trash, Icons.delete_outline, 'Trash'),
    (EmailFolder.archive, Icons.archive_outlined, 'Archive'),
  ];

  @override
  void initState() {
    super.initState();
    _repository = EmailRepository(widget.database);
    _loadAccounts();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    widget.settings.removeListener(_onSettingsChanged);
    _searchController.dispose();
    _autoSyncTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadAccounts() async {
    final accounts = await _repository.getAccounts();
    if (accounts.isNotEmpty) {
      setState(() {
        _accounts = accounts;
        _activeAccount = accounts.first;
      });
      await _syncCurrentAccount();
      _startAutoSync();
      _updateBadge();
    }
  }

  void _startAutoSync() {
    _autoSyncTimer?.cancel();
    widget.settings.addListener(_onSettingsChanged);
    if (!widget.settings.autoSync) return;
    _autoSyncTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      _syncCurrentAccount(silent: true);
    });
  }

  void _onSettingsChanged() {
    if (!mounted) return;
    if (widget.settings.autoSync && _autoSyncTimer == null) {
      _autoSyncTimer = Timer.periodic(const Duration(minutes: 5), (_) {
        _syncCurrentAccount(silent: true);
      });
    } else if (!widget.settings.autoSync && _autoSyncTimer != null) {
      _autoSyncTimer?.cancel();
      _autoSyncTimer = null;
    }
  }

  Future<void> _syncCurrentAccount({bool silent = false}) async {
    if (_activeAccount == null) return;
    if (!silent) setState(() => _isSyncing = true);
    final before = await _repository.getEmails(_activeAccount!.id, folder: EmailFolder.inbox);
    final beforeIds = before.map((e) => e.messageId).toSet();
    await _repository.syncEmails(_activeAccount!.id);
    // Deliver any scheduled emails that became due.
    await _repository.processScheduledEmails();
    final after = await _repository.getEmails(_activeAccount!.id, folder: EmailFolder.inbox);
    final newEmails = after.where((e) => !beforeIds.contains(e.messageId)).toList();
    if (newEmails.isNotEmpty && mounted) {
      final latest = newEmails.first;
      NotificationService.instance.showNewEmailNotification(
        from: latest.fromName,
        subject: latest.subject,
        id: latest.id,
      );
    }
    if (mounted && !silent) setState(() => _isSyncing = false);
    await _updateBadge();
  }

  void _switchAccount(Account account) {
    setState(() {
      _activeAccount = account;
      _activeFolder = EmailFolder.inbox;
      _showStarred = false;
      _selectedIds.clear();
    });
    Navigator.pop(context);
    _syncCurrentAccount();
  }

  void _showAccountSwitcher() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.sheetBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppStrings.t(context, 'switch_account'),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              ..._accounts.map((acc) => ListTile(
                    leading: CircleAvatar(
                      backgroundColor: context.onSurface.withOpacity(0.05),
                      child: Text(acc.email[0].toUpperCase(), style: TextStyle(color: context.onSurface)),
                    ),
                    title: Text(acc.name, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                    subtitle: Text(acc.email, style: GoogleFonts.inter(fontSize: 12)),
                    trailing: _activeAccount?.id == acc.id
                        ? Icon(Icons.check_circle, color: context.onSurface)
                        : null,
                    onTap: () => _switchAccount(acc),
                  )),
              const Divider(),
              ListTile(
                leading: Icon(Icons.add, color: context.onSurface),
                title: Text(AppStrings.t(context, 'add_another_account'), style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LoginScreen(
                        database: widget.database,
                        settings: widget.settings,
                      ),
                    ),
                  ).then((_) => _loadAccounts());
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          database: widget.database,
          account: _activeAccount!,
          settings: widget.settings,
        ),
      ),
    ).then((_) => _loadAccounts());
  }

  void _toggleSelection(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _clearSelection() {
    setState(() => _selectedIds.clear());
  }

  void _bulkAction(EmailBulkAction action) {
    switch (action) {
      case EmailBulkAction.read:
        _repository.bulkMarkRead(_selectedIds.toList(), read: true);
      case EmailBulkAction.unread:
        _repository.bulkMarkRead(_selectedIds.toList(), read: false);
      case EmailBulkAction.archive:
        _repository.bulkArchive(_selectedIds.toList());
      case EmailBulkAction.delete:
        _repository.bulkDelete(_selectedIds.toList());
    }
    _clearSelection();
  }

  void _navigateToFolder(String folder, {bool starred = false}) {
    setState(() {
      _activeFolder = folder;
      _showStarred = starred;
      _showSnoozed = false;
      _showScheduled = false;
      _olderOffset = 0;
    });
  }

  void _navigateToSnoozed() {
    setState(() {
      _showSnoozed = true;
      _showStarred = false;
      _showScheduled = false;
    });
  }

  void _navigateToScheduled() {
    setState(() {
      _showScheduled = true;
      _showSnoozed = false;
      _showStarred = false;
    });
    _loadScheduled();
  }

  Future<void> _loadScheduled() async {
    if (_activeAccount == null) return;
    final items = await _repository.getScheduledEmails(_activeAccount!.id);
    if (mounted) setState(() => _scheduled = items);
  }

  Future<void> _cancelScheduled(int id) async {
    await _repository.cancelScheduledEmail(id);
    await _loadScheduled();
  }

  Future<void> _loadOlder() async {
    if (_activeAccount == null) return;
    final added = await _repository.syncFolderOlder(
      _activeAccount!.id,
      _activeFolder,
      offset: _olderOffset,
      limit: 30,
    );
    if (mounted) {
      setState(() => _olderOffset += 30);
      if (added == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'no_more_emails'))),
        );
      }
    }
  }

  Future<void> _serverSearch() async {
    if (_activeAccount == null || _searchQuery.trim().isEmpty) return;
    setState(() => _isSearchingServer = true);
    final count = await _repository.searchServerEmails(
      _activeAccount!.id,
      _searchQuery.trim(),
      folder: _activeFolder,
    );
    if (mounted) {
      setState(() => _isSearchingServer = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(count > 0
              ? AppStrings.t(context, 'found_on_server', args: {'n': '$count'})
              : AppStrings.t(context, 'no_matches_server')),
        ),
      );
    }
  }

  Future<void> _updateBadge() async {
    if (_activeAccount == null) return;
    final unread = await _repository.getUnreadCount(_activeAccount!.id);
    if (mounted) {
      await NotificationService.instance.setBadge(unread);
    }
  }

  Future<void> _onEmailTap(CachedEmail email) async {
    if (_selectionMode) {
      _toggleSelection(email.id);
      return;
    }
    _repository.markAsRead(email.id);
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EmailDetailScreen(
          email: email,
          database: widget.database,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_greeting()}, ${_activeAccount?.name.split(' ').first ?? 'Shahinur'}',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: context.onSurface54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/logo.png',
                            height: 24,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            _showStarred
                                ? AppStrings.t(context, 'starred')
                                : _showSnoozed
                                    ? AppStrings.t(context, 'snoozed')
                                    : _showScheduled
                                        ? AppStrings.t(context, 'scheduled')
                                        : _folderLabel(_activeFolder),
                            style: GoogleFonts.inter(
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                              color: context.onSurface,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: _showAccountSwitcher,
                        child: Hero(
                          tag: 'avatar',
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: context.onSurface12,
                            child                            : _isSyncing
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: context.onSurface26),
                                  )
                                : Icon(Icons.person_outline, color: context.onSurface87),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Column(
                children: [
                  GlassCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    borderRadius: BorderRadius.circular(14),
                    child: SizedBox(
                      height: 48,
                      child: Row(
                        children: [
                          Icon(Icons.search, color: context.onSurface45, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              decoration: InputDecoration(
                                hintText: AppStrings.t(context, 'search_emails'),
                                hintStyle: GoogleFonts.inter(
                                  color: context.onSurface45,
                                  fontSize: 15,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Server-side search offer
                  if (_searchQuery.trim().isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: _isSearchingServer ? null : _serverSearch,
                        icon: _isSearchingServer
                            ? SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(strokeWidth: 2, color: context.onSurface45),
                              )
                            : const Icon(Icons.manage_search, size: 18),
                        label: Text(
                          _isSearchingServer
                              ? AppStrings.t(context, 'searching_server')
                              : AppStrings.t(context, 'search_on_server'),
                          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Folder tabs
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildFolderChip(Icons.star_outline, AppStrings.t(context, 'starred'), _showStarred, () => _navigateToFolder(EmailFolder.inbox, starred: true)),
                  _buildFolderChip(Icons.snooze_outlined, AppStrings.t(context, 'snoozed'), _showSnoozed, _navigateToSnoozed),
                  _buildFolderChip(Icons.schedule_send_outlined, AppStrings.t(context, 'scheduled'), _showScheduled, _navigateToScheduled),
                  for (final (folder, icon, _) in _folders)
                    _buildFolderChip(
                      icon,
                      _folderLabel(folder),
                      !_showStarred && !_showSnoozed && !_showScheduled && _activeFolder == folder,
                      () => _navigateToFolder(folder),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 4),

            // Email List
            Expanded(
              child: _activeAccount == null
                  ? const SizedBox.shrink()
                  : _showScheduled
                      ? _buildScheduledList()
                      : RefreshIndicator(
                          onRefresh: _syncCurrentAccount,                                  color: context.onSurface,
                          child: StreamBuilder<List<CachedEmail>>(
                            stream: _repository.watchEmails(
                              _activeAccount!.id,
                              folder: _activeFolder,
                              searchQuery: _searchQuery,
                              starredOnly: _showStarred,
                              includeSnoozed: _showSnoozed,
                            ),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                return _buildEmptyState();
                              }

                              final emails = snapshot.data!;
                              final canLoadMore = !_showStarred &&
                                  !_showSnoozed &&
                                  !_searchQuery.trim().isNotEmpty &&
                                  (_activeFolder == EmailFolder.inbox ||
                                      _activeFolder == EmailFolder.sent ||
                                      _activeFolder == EmailFolder.trash ||
                                      _activeFolder == EmailFolder.archive);
                              final itemCount = emails.length + (canLoadMore ? 1 : 0);
                              return ListView.builder(
                                padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
                                itemCount: itemCount,
                                itemBuilder: (context, index) {
                                  if (index >= emails.length) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Center(
                                        child: OutlinedButton.icon(
                                          onPressed: _loadOlder,
                                          icon: const Icon(Icons.expand_more, size: 18),
                                          label: Text(AppStrings.t(context, 'load_older')),
                                        ),
                                      ),
                                    );
                                  }
                                  final email = emails[index];
                                  return _buildEmailItem(email);
                                },
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _selectionMode
          ? _buildBulkBar()
          : GlassCard(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              boxShadow: const [],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(Icons.home_filled, AppStrings.t(context, 'inbox'), !_showStarred && !_showSnoozed && !_showScheduled && _activeFolder == EmailFolder.inbox, () => _navigateToFolder(EmailFolder.inbox)),
                  _buildNavItem(Icons.star_outline, AppStrings.t(context, 'starred'), _showStarred, () => _navigateToFolder(EmailFolder.inbox, starred: true)),
                  _buildNavItem(
                    Icons.people_outline,
                    AppStrings.t(context, 'contacts'),
                    false,
                    () {
                      if (_activeAccount != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ContactsScreen(
                              database: widget.database,
                              accountId: _activeAccount!.id,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  _buildNavItem(Icons.settings_outlined, AppStrings.t(context, 'settings'), false, _openSettings),
                ],
              ),
            ),
      floatingActionButton: _selectionMode
          ? null
          : FloatingActionButton(
              onPressed: () {
                if (_activeAccount != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ComposeScreen(
                        database: widget.database,
                        accountId: _activeAccount!.id,
                      ),
                    ),
                  );
                }
              },
              backgroundColor: const Color(0xFF0A84FF),
              elevation: 6,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return AppStrings.t(context, 'good_morning');
    if (hour < 17) return AppStrings.t(context, 'good_afternoon');
    return AppStrings.t(context, 'good_evening');
  }

  Widget _buildEmptyState() {
    final hasQuery = _searchQuery.trim().isNotEmpty;
    return ListView(
      children: [
        const SizedBox(height: 100),
        Icon(
          hasQuery ? Icons.search_off : Icons.inbox_outlined,
          size: 56,
          color: context.onSurface.withOpacity(0.12),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            hasQuery
                ? AppStrings.t(context, 'no_results_for', args: {'q': _searchQuery})
                : AppStrings.t(context, 'inbox_empty'),
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: context.onSurface45,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            hasQuery
                ? AppStrings.t(context, 'try_server_search')
                : AppStrings.t(context, 'pull_to_refresh'),
            style: GoogleFonts.inter(fontSize: 13, color: context.onSurface38),
          ),
        ),
      ],
    );
  }

  Widget _buildScheduledList() {
    if (_scheduled.isEmpty) {
      return ListView(
        children: [
          const SizedBox(height: 100),
          Icon(Icons.schedule_send_outlined, size: 56, color: context.onSurface.withOpacity(0.12)),
          const SizedBox(height: 16),
          Center(
            child:                    Text(
                      AppStrings.t(context, 'no_scheduled'),
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: context.onSurface45),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              AppStrings.t(context, 'schedule_from_compose'),
              style: GoogleFonts.inter(fontSize: 13, color: context.onSurface38),
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
      itemCount: _scheduled.length,
      itemBuilder: (context, index) {
        final item = _scheduled[index];
        return GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          borderRadius: BorderRadius.circular(18),
          child: Row(
            children: [
              Icon(Icons.schedule_send_outlined, color: context.onSurface54, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.subject.isEmpty ? AppStrings.t(context, 'no_subject') : item.subject,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: context.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${AppStrings.t(context, 'to_label')}${item.to}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(fontSize: 12, color: context.onSurface45),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${AppStrings.t(context, 'scheduled_at')}${DateFormat('MMM d, h:mm a').format(item.sendAt)}',
                      style: GoogleFonts.inter(fontSize: 12, color: context.onSurface38),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, size: 20, color: context.onSurface38),
                tooltip: AppStrings.t(context, 'cancel_scheduled'),
                onPressed: () => _cancelScheduled(item.id),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFolderChip(IconData icon, String label, bool isActive, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          borderRadius: BorderRadius.circular(20),
          opacity: isActive ? 0.9 : 0.45,
          tint: isActive ? Colors.black : Colors.white,
          boxShadow: const [],
          child: Row(
            children: [
              Icon(icon, size: 16, color: isActive ? Colors.white : context.onSurface54),
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isActive ? Colors.white : context.onSurface54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailItem(CachedEmail email) {
    final selected = _selectedIds.contains(email.id);
    final isArchived = email.folder == EmailFolder.archive;

    Widget child = Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: EmailListItem(
        sender: email.fromName,
        subject: email.subject,
        preview: email.bodyText ?? email.bodyHtml ?? '',
        time: _formatDate(email.receivedAt),
        isUnread: !email.isRead,
        isStarred: email.isStarred,
        hasAttachments: email.hasAttachments,
        avatarUrl: AvatarService.instance.avatarUrlFor(email.fromEmail),
        onStarToggle: () => _repository.toggleStar(email.id, email.isStarred),
        onLongPress: () => _toggleSelection(email.id),
      ),
    );

    if (!_selectionMode) {
      if (_showSnoozed) {
        // In the snoozed view, swiping restores the email to its folder.
        child = Dismissible(
          key: ValueKey('unsnooze-${email.id}'),
          direction: DismissDirection.horizontal,
          background: _swipeBackground(
            Alignment.centerLeft,
            const EdgeInsets.only(left: 24),
            Colors.blueAccent,
            Icons.snooze_outlined,
          ),
          secondaryBackground: _swipeBackground(
            Alignment.centerRight,
            const EdgeInsets.only(right: 24),
            Colors.blueAccent,
            Icons.snooze_outlined,
          ),
          confirmDismiss: (direction) async {
            await _repository.unsnoozeEmail(email.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(AppStrings.t(context, 'unsnoozed'))),
            );
            return true;
          },
          child: child,
        );
      } else {
        child = Dismissible(
          key: ValueKey('dismiss-${email.id}'),
          direction: DismissDirection.horizontal,
          background: _swipeBackground(
            Alignment.centerLeft,
            const EdgeInsets.only(left: 24),
            Colors.redAccent,
            Icons.delete_outline,
          ),
          secondaryBackground: _swipeBackground(
            Alignment.centerRight,
            const EdgeInsets.only(right: 24),
            Colors.teal,
            Icons.archive_outlined,
          ),
          confirmDismiss: (direction) async {
            if (direction == DismissDirection.startToEnd) {
              await _repository.deleteEmail(email.id);
            } else {
              if (isArchived) {
                await _repository.unarchiveEmail(email.id);
              } else {
                await _repository.archiveEmail(email.id);
              }
            }
            return true;
          },
          child: child,
        );
      }
    } else {
      child = InkWell(
        onTap: () => _toggleSelection(email.id),
        child: Container(
          decoration: BoxDecoration(
            color: selected ? context.onSurface.withOpacity(0.05) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Checkbox(
                value: selected,
                onChanged: (_) => _toggleSelection(email.id),
                activeColor: context.onSurface,
              ),
              Expanded(child: child),
            ],
          ),
        ),
      );
    }

    return GlassCard(
      onTap: _selectionMode ? null : () => _onEmailTap(email),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(18),
      child: child,
    );
  }

  Widget _buildBulkBar() {
    return GlassCard(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      padding: const EdgeInsets.symmetric(vertical: 8),
      boxShadow: const [],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildBulkAction(Icons.mark_email_read_outlined, AppStrings.t(context, 'read'), () => _bulkAction(EmailBulkAction.read)),
          _buildBulkAction(Icons.mark_email_unread_outlined, AppStrings.t(context, 'unread'), () => _bulkAction(EmailBulkAction.unread)),
          _buildBulkAction(Icons.archive_outlined, AppStrings.t(context, 'archive'), () => _bulkAction(EmailBulkAction.archive)),
          _buildBulkAction(Icons.delete_outline, AppStrings.t(context, 'delete'), () => _bulkAction(EmailBulkAction.delete)),
          _buildBulkAction(Icons.close, AppStrings.t(context, 'cancel'), _clearSelection),
        ],
      ),
    );
  }

  Widget _buildBulkAction(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: context.onSurface87),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.inter(fontSize: 10, color: context.onSurface54),
          ),
        ],
      ),
    );
  }

  Widget _swipeBackground(Alignment alignment, EdgeInsets padding, Color color, IconData icon) {
    return Container(
      alignment: alignment,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  String _folderLabel(String folder) {
    switch (folder) {
      case EmailFolder.inbox:
        return AppStrings.t(context, 'inbox');
      case EmailFolder.sent:
        return AppStrings.t(context, 'sent');
      case EmailFolder.drafts:
        return AppStrings.t(context, 'drafts');
      case EmailFolder.trash:
        return AppStrings.t(context, 'trash');
      case EmailFolder.archive:
        return AppStrings.t(context, 'archive');
    }
    return folder;
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    if (date.day == now.day && date.month == now.month && date.year == now.year) {
      return DateFormat.Hm().format(date);
    }
    return DateFormat.MMMd().format(date);
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? context.onSurface : context.onSurface38,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              color: isActive ? context.onSurface : context.onSurface38,
            ),
          ),
        ],
      ),
    );
  }
}

enum EmailBulkAction { read, unread, archive, delete }

class EmailListItem extends StatelessWidget {
  final String sender;
  final String subject;
  final String preview;
  final String time;
  final bool isUnread;
  final bool isStarred;
  final bool hasAttachments;
  final String? avatarUrl;
  final VoidCallback onStarToggle;
  final VoidCallback onLongPress;

  const EmailListItem({
    super.key,
    required this.sender,
    required this.subject,
    required this.preview,
    required this.time,
    required this.isUnread,
    this.isStarred = false,
    this.hasAttachments = false,
    this.avatarUrl,
    required this.onStarToggle,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.transparent,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            CircleAvatar(
              radius: 22,
              backgroundColor: AvatarService.colorFor(sender),
              child: avatarUrl != null
                  ? ClipOval(
                      child: Image.network(
                        avatarUrl!,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _initialLetter(),
                      ),
                    )
                  : _initialLetter(),
            ),
            const SizedBox(width: 16),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          sender,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: isUnread ? FontWeight.w700 : FontWeight.w600,
                            color: context.onSurface,
                          ),
                        ),
                      ),
                      Text(
                        time,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: context.onSurface38,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    subject,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: isUnread ? FontWeight.w600 : FontWeight.w500,
                                      color: context.onSurface87,
                                    ),
                                  ),
                                ),
                                if (hasAttachments) ...[
                                  const SizedBox(width: 6),
                                  Icon(Icons.attach_file, size: 14, color: context.onSurface26),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              preview.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), ''), // Strip HTML tags for preview
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: context.onSurface45,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          isStarred ? Icons.star : Icons.star_outline,
                          color: isStarred ? Colors.amber : context.onSurface12,
                          size: 20,
                        ),
                        onPressed: onStarToggle,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _initialLetter() {
    return Center(
      child: Text(
        sender.isNotEmpty ? sender[0].toUpperCase() : '?',
        style: GoogleFonts.inter(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }
}
