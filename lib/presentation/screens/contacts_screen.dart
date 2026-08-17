import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/i18n/app_strings.dart';
import '../../core/services/avatar_service.dart';
import '../../data/local/db/app_database.dart';
import '../../data/repositories/email_repository.dart';
import '../widgets/glass.dart';
import 'compose_screen.dart';

/// Contacts learned from received and sent mail. Tap to compose.
class ContactsScreen extends StatefulWidget {
  final AppDatabase database;
  final int accountId;

  const ContactsScreen({super.key, required this.database, required this.accountId});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  late EmailRepository _repository;
  List<Contact> _contacts = [];

  @override
  void initState() {
    super.initState();
    _repository = EmailRepository(widget.database);
    _load();
  }

  Future<void> _load() async {
    final contacts = await _repository.getContacts(widget.accountId);
    if (mounted) setState(() => _contacts = contacts);
  }

  Future<void> _delete(Contact contact) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'remove_contact_title')),
        content: Text(AppStrings.t(context, 'remove_contact_msg', args: {
          'name': contact.name.isNotEmpty ? contact.name : contact.email,
        })),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.t(context, 'remove'), style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repository.deleteContact(contact.id);
      await _load();
    }
  }

  void _compose(Contact contact) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ComposeScreen(
          database: widget.database,
          accountId: widget.accountId,
          initialTo: contact.email,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, color: context.onSurface, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            AppStrings.t(context, 'contacts'),
            style: GoogleFonts.inter(
              color: context.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
        ),
        body: _contacts.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.people_outline, size: 56, color: context.onSurface.withOpacity(0.15)),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.t(context, 'no_contacts'),
                      style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: context.onSurface54),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppStrings.t(context, 'contacts_hint'),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(fontSize: 13, color: context.onSurface38, height: 1.5),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: _contacts.length,
                itemBuilder: (context, index) {
                  final contact = _contacts[index];
                  return GlassCard(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _compose(contact),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: AvatarService.colorFor(contact.email),
                        child: Text(
                          AvatarService.instance.initialFor(contact.name, contact.email),
                          style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
                        ),
                      ),
                      title: Text(
                        contact.name.isNotEmpty ? contact.name : contact.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      subtitle: contact.name.isNotEmpty
                          ? Text(contact.email, style: GoogleFonts.inter(fontSize: 12, color: context.onSurface45))
                          : null,
                      trailing: IconButton(
                        icon: Icon(Icons.delete_outline, size: 20, color: context.onSurface38),
                        onPressed: () => _delete(contact),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
