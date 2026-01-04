import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../services/database_helper.dart';
import '../widgets/custom_drawer.dart';
import '../services/l10n.dart';
import 'package:intl/intl.dart';

class HealthScreen extends ConsumerStatefulWidget {
  final int babyId;
  const HealthScreen({super.key, required this.babyId});

  @override
  ConsumerState<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends ConsumerState<HealthScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(L10n.t(context, 'health_vaccines')),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: const Icon(Icons.medical_services), text: L10n.t(context, 'vaccines')),
            Tab(icon: const Icon(Icons.calendar_today), text: L10n.t(context, 'appointments')),
          ],
        ),
      ),
      drawer: const CustomDrawer(currentScreen: 'health'),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVaccinesList(),
          _buildAppointmentsList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tabController.index == 0 ? _showAddVaccineDialog(context) : _showAddAppointmentDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddAppointmentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddAppointmentDialog(babyId: widget.babyId),
    );
  }

  void _showAddVaccineDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddVaccineDialog(babyId: widget.babyId),
    );
  }

  Widget _buildVaccinesList() {
    final database = ref.watch(databaseProvider);

    return StreamBuilder<List<VaccineWithStatus>>(
      stream: database.watchVaccinesStatusForBaby(widget.babyId),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Center(child: Text('Erreur: ${snapshot.error}'));
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final items = snapshot.data!;
        if (items.isEmpty) return Center(child: Text(L10n.t(context, 'no_vaccines')));

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            final vaccine = item.vaccine;
            final vaccination = item.vaccination;
            
            bool isDone = false;
            bool isScheduled = false;
            
            if (vaccination != null) {
              if (vaccination.dateAdministered.isAfter(DateTime.now())) {
                isScheduled = true;
              } else {
                isDone = true;
              }
            }

            Color? cardColor;
            if (isDone) cardColor = Colors.green.shade50;
            if (isScheduled) cardColor = Colors.blue.shade50;

            IconData icon = Icons.schedule;
            Color iconColor = Colors.orange;
            if (isDone) {
              icon = Icons.check_circle;
              iconColor = Colors.green;
            } else if (isScheduled) {
              icon = Icons.event;
              iconColor = Colors.blue;
            }

            String subtitleText;
            if (isDone) {
              subtitleText = '${L10n.t(context, 'done_on')} ${_formatDate(vaccination!.dateAdministered)}';
            } else if (isScheduled) {
              subtitleText = 'Prévu le : ${_formatDate(vaccination!.dateAdministered)}';
            } else {
              // Not yet recorded
              subtitleText = '${L10n.t(context, 'planned')}: ${vaccine.description ?? "Mois ${vaccine.monthDue}"}';
            }
            
            return Card(
              color: cardColor,
              child: ListTile(
                leading: Icon(icon, color: iconColor),
                title: Text(vaccine.name),
                subtitle: Text(subtitleText),
                trailing: isDone 
                    ? null 
                    : IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _markVaccineAsDone(vaccine),
                      ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAppointmentsList() {
    final database = ref.watch(databaseProvider);

    return StreamBuilder<List<Appointment>>(
      stream: database.watchAppointmentsForBaby(widget.babyId),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Center(child: Text('Erreur: ${snapshot.error}'));
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final appointments = snapshot.data!;
        if (appointments.isEmpty) return Center(child: Text(L10n.t(context, 'no_appointments')));

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: appointments.length,
          itemBuilder: (context, index) {
            final apt = appointments[index];
            return Card(
              child: ListTile(
                onTap: () => _showEditAppointmentDialog(context, apt),
                leading: const Icon(Icons.calendar_month, color: Colors.blue),
                title: Text(apt.doctorName ?? 'Docteur'),
                subtitle: Text('${_formatDate(apt.appointmentDate)} - ${apt.reason ?? ""}'),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditAppointmentDialog(BuildContext context, Appointment apt) {
    showDialog(
      context: context,
      builder: (context) => EditAppointmentDialog(appointment: apt),
    );
  }

  Future<void> _markVaccineAsDone(Vaccine vaccine) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: L10n.t(context, 'vaccination_date'),
    );

    if (date != null) {
      final database = ref.read(databaseProvider);
      await database.addVaccination(VaccinationsCompanion(
         babyId: drift.Value(widget.babyId),
         vaccineId: drift.Value(vaccine.id),
         dateAdministered: drift.Value(date),
      ));
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(L10n.t(context, 'vaccine_registered'))));
    }
  }

  String _formatDate(DateTime d) {
    return DateFormat('dd/MM/yyyy HH:mm').format(d);
  }
}

class AddAppointmentDialog extends ConsumerStatefulWidget {
  final int babyId;
  const AddAppointmentDialog({super.key, required this.babyId});

  @override
  ConsumerState<AddAppointmentDialog> createState() => _AddAppointmentDialogState();
}

class _AddAppointmentDialogState extends ConsumerState<AddAppointmentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _doctorController = TextEditingController();
  final _reasonController = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(L10n.t(context, 'new_appointment')),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _doctorController,
              decoration: InputDecoration(labelText: L10n.t(context, 'doctor_place')),
              validator: (v) => v!.isEmpty ? L10n.t(context, 'required') : null,
            ),
            TextFormField(
              controller: _reasonController,
              decoration: InputDecoration(labelText: L10n.t(context, 'reason_hint')),
              validator: (v) => v!.isEmpty ? L10n.t(context, 'required') : null,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(L10n.t(context, 'date_time') + ': '),
                Flexible(
                  child: TextButton(
                    onPressed: _pickDate,
                    child: Text(
                      DateFormat('dd/MM/yyyy HH:mm').format(_selectedDate),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(L10n.t(context, 'cancel'))),
        ElevatedButton(onPressed: _save, child: Text(L10n.t(context, 'save'))),
      ],
    );
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (d != null) {
      if (!mounted) return;
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate),
      );
      if (t != null) {
        setState(() {
          _selectedDate = DateTime(d.year, d.month, d.day, t.hour, t.minute);
        });
      }
    }
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      final database = ref.read(databaseProvider);
      await database.addAppointment(AppointmentsCompanion(
        babyId: drift.Value(widget.babyId),
        doctorName: drift.Value(_doctorController.text),
        reason: drift.Value(_reasonController.text),
        appointmentDate: drift.Value(_selectedDate),
      ));
      if (mounted) Navigator.pop(context);
    }
  }
}

class EditAppointmentDialog extends ConsumerStatefulWidget {
  final Appointment appointment;
  const EditAppointmentDialog({super.key, required this.appointment});

  @override
  ConsumerState<EditAppointmentDialog> createState() => _EditAppointmentDialogState();
}

class _EditAppointmentDialogState extends ConsumerState<EditAppointmentDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _doctorController;
  late TextEditingController _reasonController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _doctorController = TextEditingController(text: widget.appointment.doctorName);
    _reasonController = TextEditingController(text: widget.appointment.reason);
    _selectedDate = widget.appointment.appointmentDate;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Modifier le rendez-vous'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _doctorController,
              decoration: InputDecoration(labelText: L10n.t(context, 'doctor_place')),
              validator: (v) => v!.isEmpty ? L10n.t(context, 'required') : null,
            ),
            TextFormField(
              controller: _reasonController,
              decoration: InputDecoration(labelText: L10n.t(context, 'reason_hint')),
              validator: (v) => v!.isEmpty ? L10n.t(context, 'required') : null,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(L10n.t(context, 'date_time') + ': '),
                Flexible(
                  child: TextButton(
                    onPressed: _pickDate,
                    child: Text(
                      DateFormat('dd/MM/yyyy HH:mm').format(_selectedDate),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _delete,
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: const Text('Supprimer'),
        ),
        TextButton(onPressed: () => Navigator.pop(context), child: Text(L10n.t(context, 'cancel'))),
        ElevatedButton(onPressed: _save, child: Text(L10n.t(context, 'save'))),
      ],
    );
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (d != null) {
      if (!mounted) return;
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate),
      );
      if (t != null) {
        setState(() {
          _selectedDate = DateTime(d.year, d.month, d.day, t.hour, t.minute);
        });
      }
    }
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      final database = ref.read(databaseProvider);
      final updated = widget.appointment.copyWith(
        doctorName: drift.Value(_doctorController.text),
        reason: drift.Value(_reasonController.text),
        appointmentDate: _selectedDate,
      );
      await database.updateAppointment(updated);
      if (mounted) Navigator.pop(context);
    }
  }

  Future<void> _delete() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer'),
        content: const Text('Voulez-vous vraiment supprimer ce rendez-vous ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Non')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Oui')),
        ],
      ),
    );

    if (confirm == true) {
      final database = ref.read(databaseProvider);
      await database.deleteAppointment(widget.appointment.id);
      if (mounted) Navigator.pop(context);
    }
  }
}

class AddVaccineDialog extends ConsumerStatefulWidget {
  final int babyId;
  const AddVaccineDialog({super.key, required this.babyId});

  @override
  ConsumerState<AddVaccineDialog> createState() => _AddVaccineDialogState();
}

class _AddVaccineDialogState extends ConsumerState<AddVaccineDialog> {
  DateTime _selectedDate = DateTime.now();
  int? _selectedVaccineId;

  @override
  Widget build(BuildContext context) {
    final database = ref.watch(databaseProvider);

    return AlertDialog(
      title: const Text('Enregistrer un vaccin'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Sélectionnez le vaccin administré :'),
          const SizedBox(height: 10),
          FutureBuilder<List<Vaccine>>(
            future: database.getAllVaccines(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const CircularProgressIndicator();
              
              return DropdownButtonFormField<int>(
                isExpanded: true,
                value: _selectedVaccineId,
                items: snapshot.data!.map((v) => DropdownMenuItem(
                  value: v.id,
                  child: Text(v.name),
                )).toList(),
                onChanged: (v) => setState(() => _selectedVaccineId = v),
                hint: const Text('Choisir un vaccin'),
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('Date : '),
              TextButton(
                onPressed: _pickDate,
                child: Text(DateFormat('dd/MM/yyyy').format(_selectedDate)),
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(L10n.t(context, 'cancel'))),
        ElevatedButton(
          onPressed: _selectedVaccineId == null ? null : _save, 
          child: Text(L10n.t(context, 'save')),
        ),
      ],
    );
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (d != null) setState(() => _selectedDate = d);
  }

  Future<void> _save() async {
    if (_selectedVaccineId != null) {
      final database = ref.read(databaseProvider);
      await database.addVaccination(VaccinationsCompanion(
         babyId: drift.Value(widget.babyId),
         vaccineId: drift.Value(_selectedVaccineId!),
         dateAdministered: drift.Value(_selectedDate),
      ));
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(L10n.t(context, 'vaccine_registered'))));
      }
    }
  }
}
