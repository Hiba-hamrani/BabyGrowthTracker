import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'database_helper.dart';
// import 'api_service.dart';
import 'auth_provider.dart';

class SyncState {
  final bool isSyncing;
  final String? lastSyncTime;
  final String? errorMessage;
  final bool syncSuccess;

  const SyncState({
    this.isSyncing = false,
    this.lastSyncTime,
    this.errorMessage,
    this.syncSuccess = false,
  });

  SyncState copyWith({
    bool? isSyncing,
    String? lastSyncTime,
    String? errorMessage,
    bool? syncSuccess,
  }) {
    return SyncState(
      isSyncing: isSyncing ?? this.isSyncing,
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      errorMessage: errorMessage,
      syncSuccess: syncSuccess ?? false,
    );
  }
}

class SyncNotifier extends Notifier<SyncState> {
  @override
  SyncState build() {
    return const SyncState();
  }

  Future<bool> syncData() async {
    state = state.copyWith(isSyncing: true, errorMessage: null, syncSuccess: false);

    try {
      final authState = ref.read(authProvider);
      if (!authState.isLoggedIn || authState.token == null) {
        state = state.copyWith(isSyncing: false, errorMessage: 'not_connected');
        return false;
      }

      final database = ref.read(databaseProvider);
      final apiService = ref.read(apiServiceProvider);
      apiService.setToken(authState.token!);

      // 1. Collect unsynced data from local database
      final babies = await database.getUnsyncedBabies();
      final growthRecords = await database.getUnsyncedGrowthRecords();
      final vaccinations = await database.getUnsyncedVaccinations();
      final appointments = await database.getUnsyncedAppointments();

      // 2. Prepare sync payload
      final payload = <String, dynamic>{
        'babies': babies.map((b) => <String, dynamic>{
          'local_id': b.id,
          'name': b.name,
          'birth_date': b.birthDate.toIso8601String().split('T')[0],
          'gender': b.gender,
        }).toList(),
        'growth_records': growthRecords.map((g) => <String, dynamic>{
          'baby_local_id': g.babyId,
          'date_recorded': g.dateRecorded.toIso8601String(),
          'weight_kg': g.weightKg,
          'height_cm': g.heightCm,
          'head_circumference_cm': g.headCircumferenceCm,
        }).toList(),
        'vaccinations': vaccinations.map((v) => <String, dynamic>{
          'baby_local_id': v.babyId,
          'vaccine_id': v.vaccineId,
          'date_given': v.dateAdministered.toIso8601String(),
        }).toList(),
        'appointments': appointments.map((a) => <String, dynamic>{
          'baby_local_id': a.babyId,
          'appointment_date': a.appointmentDate.toIso8601String(),
          'title': a.reason ?? '',
          'doctor_name': a.doctorName,
          'notes': a.notes,
        }).toList(),
        'feedings': (await database.getUnsyncedFeedings()).map((f) => <String, dynamic>{
          'baby_local_id': f.babyId,
          'type': f.type,
          'side': f.side,
          'quantity': f.quantity,
          'start_time': f.startTime.toIso8601String(),
          'end_time': f.endTime?.toIso8601String(),
          'notes': f.notes,
        }).toList(),
        'sleep_records': (await database.getUnsyncedSleepRecords()).map((s) => <String, dynamic>{
          'baby_local_id': s.babyId,
          'start_time': s.startTime.toIso8601String(),
          'end_time': s.endTime?.toIso8601String(),
          'notes': s.notes,
        }).toList(),
        'diaper_changes': (await database.getUnsyncedDiaperChanges()).map((d) => <String, dynamic>{
          'baby_local_id': d.babyId,
          'time': d.time.toIso8601String(),
          'type': d.type,
          'texture': d.texture,
          'color': d.color,
          'notes': d.notes,
        }).toList(),
      };

      // 3. Send to server
      final success = await apiService.syncData(payload);

      if (success) {
        // 4. Mark local data as synced
        await database.markAllAsSynced();
        
        final now = DateTime.now();
        final timeStr = '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
        state = state.copyWith(
          isSyncing: false, 
          syncSuccess: true,
          lastSyncTime: timeStr,
        );
        return true;
      } else {
        state = state.copyWith(isSyncing: false, errorMessage: 'sync_failed');
        return false;
      }
    } catch (e) {
      print('SYNC ERROR: $e');
      state = state.copyWith(isSyncing: false, errorMessage: 'Erreur: $e');
      return false;
    }
  }

  Future<void> fetchMonthlyInfos() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      final database = ref.read(databaseProvider);
      
      final data = await apiService.getMonthlyInfos();
      if (data != null) {
        final companions = data.map((item) {
          return MonthlyInfosCompanion(
            monthAge: drift.Value(int.parse(item['month_age'].toString())),
            description: drift.Value(item['description']),
            foodAdvice: drift.Value(item['food_advice']),
          );
        }).toList();
        
        await database.insertMonthlyInfos(companions);
      }
    } catch (_) {
      // Ignore errors for background sync
    }
  }
}

final syncProvider = NotifierProvider<SyncNotifier, SyncState>(() {
  return SyncNotifier();
});
