import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/celia_memory.dart';
import '../../providers/theme_provider.dart';
import '../../services/memory_service.dart';

/// Lets the user see and delete what Celia remembers from chat and Avatar Mode.
class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key, this.service});

  final MemoryService? service;

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  late final MemoryService _service = widget.service ?? MemoryService();

  bool _loading = true;
  String? _error;
  CeliaMemorySnapshot _memory = const CeliaMemorySnapshot();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final memory = await _service.fetch();
      if (!mounted) return;
      setState(() {
        _memory = memory;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = AppLocalizations.of(context).memoryLoadError;
      });
    }
  }

  Future<void> _deleteItem({required String type, required String id}) async {
    final l10n = AppLocalizations.of(context);
    try {
      await _service.deleteItem(type: type, id: id);
      if (!mounted) return;
      await _load();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.memoryDeleteError)),
      );
    }
  }

  Future<void> _clearAll() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.memoryClearConfirmTitle),
        content: Text(l10n.memoryClearConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.memoryClearConfirmButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await _service.clearAll();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.memoryCleared)),
      );
      await _load();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.memoryDeleteError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        backgroundColor: theme.background,
        foregroundColor: theme.textPrimary,
        title: Text(l10n.memoryTitle),
      ),
      body: _buildBody(l10n, theme),
    );
  }

  Widget _buildBody(AppLocalizations l10n, ThemeProvider theme) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: TextStyle(color: theme.textPrimary, fontSize: 16),
              ),
              const SizedBox(height: 16),
              TextButton(onPressed: _load, child: Text(l10n.actionRetry)),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      children: [
        Text(
          l10n.memoryIntro,
          style: TextStyle(
            color: theme.textSecondary,
            fontSize: 15,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 20),
        if (_memory.isEmpty)
          Text(
            l10n.memoryEmpty,
            style: TextStyle(color: theme.textPrimary, fontSize: 16),
          )
        else ...[
          if (_memory.facts.isNotEmpty) ...[
            _heading(l10n.memoryFactsHeading, theme),
            const SizedBox(height: 8),
            for (final fact in _memory.facts) ...[
              _MemoryCard(
                theme: theme,
                title: fact.fact,
                subtitle: l10n.memoryLearnedFact(fact.category),
                deleteLabel: l10n.memoryDeleteFact,
                onDelete: () => _deleteItem(type: 'fact', id: fact.id),
              ),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 12),
          ],
          if (_memory.episodes.isNotEmpty) ...[
            _heading(l10n.memoryEpisodesHeading, theme),
            const SizedBox(height: 8),
            for (final episode in _memory.episodes) ...[
              _MemoryCard(
                theme: theme,
                title: episode.summary,
                subtitle: episode.fromAvatar
                    ? l10n.memoryFromAvatar
                    : l10n.memoryFromChat,
                deleteLabel: l10n.memoryDeleteEpisode,
                onDelete: () => _deleteItem(type: 'episode', id: episode.id),
              ),
              const SizedBox(height: 8),
            ],
          ],
          const SizedBox(height: 16),
          SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: _clearAll,
              child: Text(l10n.memoryClearAll),
            ),
          ),
        ],
      ],
    );
  }

  Widget _heading(String text, ThemeProvider theme) {
    return Text(
      text,
      style: TextStyle(
        color: theme.textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  const _MemoryCard({
    required this.theme,
    required this.title,
    required this.subtitle,
    required this.deleteLabel,
    required this.onDelete,
  });

  final ThemeProvider theme;
  final String title;
  final String subtitle;
  final String deleteLabel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 15,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: theme.textSecondary, fontSize: 13),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDelete,
            tooltip: deleteLabel,
            icon: Icon(Icons.delete_outline, color: theme.textSecondary),
          ),
        ],
      ),
    );
  }
}
