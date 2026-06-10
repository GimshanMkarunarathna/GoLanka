import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import 'route_options_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final List<_SavedRoute> _saved = [
    const _SavedRoute(
      label: 'Work',
      icon: Icons.work_outline_rounded,
      from: 'Kottawa',
      to: 'Pettah',
      routeNumber: '138',
      type: TransportType.bus,
      via: 'High Level Road',
    ),
    const _SavedRoute(
      label: 'Home',
      icon: Icons.home_outlined,
      from: 'Pettah',
      to: 'Kottawa',
      routeNumber: '138',
      type: TransportType.bus,
      via: 'High Level Road',
    ),
    const _SavedRoute(
      label: 'University',
      icon: Icons.school_outlined,
      from: 'Kottawa',
      to: 'Colombo Fort',
      routeNumber: 'KVL',
      type: TransportType.train,
      via: 'Kelani Valley Line',
    ),
    const _SavedRoute(
      label: 'Hospital',
      icon: Icons.local_hospital_outlined,
      from: 'Nugegoda',
      to: 'Pettah',
      routeNumber: '122',
      type: TransportType.bus,
      via: 'High Level Road',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Saved Routes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, color: Colors.white),
            onPressed: () => _showAddDialog(context),
          ),
        ],
      ),
      body: _saved.isEmpty
          ? _EmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _saved.length,
              itemBuilder: (_, i) {
                return _SavedCard(
                  data: _saved[i],
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => RouteOptionsScreen(
                        from: _saved[i].from, to: _saved[i].to),
                  )),
                  onDelete: () => setState(() => _saved.removeAt(i)),
                )
                    .animate(delay: Duration(milliseconds: 60 * i))
                    .fadeIn(duration: 350.ms)
                    .slideX(begin: 0.05);
              },
            ),
    );
  }

  void _showAddDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddSavedSheet(
        onAdd: (route) => setState(() => _saved.add(route)),
      ),
    );
  }
}

class _SavedCard extends StatelessWidget {
  final _SavedRoute data;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _SavedCard(
      {required this.data, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final isBus = data.type == TransportType.bus;
    return Dismissible(
      key: ValueKey(data.label),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppColors.delayRed,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline_rounded,
            color: Colors.white, size: 26),
      ),
      onDismissed: (_) => onDelete(),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isBus
                      ? AppColors.busBlue.withOpacity(0.1)
                      : AppColors.trainGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(data.icon,
                    color: isBus ? AppColors.busBlue : AppColors.trainGreen,
                    size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(data.label,
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w700)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: isBus ? AppColors.busBlue : AppColors.trainGreen,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(data.routeNumber,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('${data.from} → ${data.to}',
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textSecondary)),
                    Text('Via ${data.via}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.favorite_border_rounded,
                size: 52, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          const Text('No saved routes yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Save your frequent routes for quick access',
              style:
                  TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _AddSavedSheet extends StatefulWidget {
  final ValueChanged<_SavedRoute> onAdd;
  const _AddSavedSheet({required this.onAdd});

  @override
  State<_AddSavedSheet> createState() => _AddSavedSheetState();
}

class _AddSavedSheetState extends State<_AddSavedSheet> {
  final _labelCtrl = TextEditingController();
  final _fromCtrl = TextEditingController();
  final _toCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 20, right: 20, top: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add Saved Route',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 20),
          _Field(controller: _labelCtrl, label: 'Label (e.g. Work, Home)'),
          const SizedBox(height: 12),
          _Field(controller: _fromCtrl, label: 'From'),
          const SizedBox(height: 12),
          _Field(controller: _toCtrl, label: 'To'),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                if (_labelCtrl.text.isEmpty ||
                    _fromCtrl.text.isEmpty ||
                    _toCtrl.text.isEmpty) return;
                widget.onAdd(_SavedRoute(
                  label: _labelCtrl.text,
                  icon: Icons.place_outlined,
                  from: _fromCtrl.text,
                  to: _toCtrl.text,
                  routeNumber: '?',
                  type: TransportType.bus,
                  via: 'High Level Road',
                ));
                Navigator.pop(context);
              },
              child: const Text('Save Route'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  const _Field({required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
      ),
    );
  }
}

class _SavedRoute {
  final String label;
  final IconData icon;
  final String from;
  final String to;
  final String routeNumber;
  final TransportType type;
  final String via;
  const _SavedRoute({
    required this.label,
    required this.icon,
    required this.from,
    required this.to,
    required this.routeNumber,
    required this.type,
    required this.via,
  });
}
