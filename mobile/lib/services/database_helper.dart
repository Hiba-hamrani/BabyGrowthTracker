import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'notification_service.dart';

part 'database_helper.g.dart';

// Tables
class Babies extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  DateTimeColumn get birthDate => dateTime()();
  TextColumn get gender => text().nullable()(); // 'M' or 'F'
  TextColumn get photoUrl => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class GrowthRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  DateTimeColumn get dateRecorded => dateTime()();
  RealColumn get weightKg => real().nullable()();
  RealColumn get heightCm => real().nullable()();
  RealColumn get headCircumferenceCm => real().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class Vaccines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get monthDue => integer()();
  TextColumn get description => text().nullable()();
}

class Vaccinations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  IntColumn get vaccineId => integer().references(Vaccines, #id)();
  DateTimeColumn get dateAdministered => dateTime()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class Appointments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  DateTimeColumn get appointmentDate => dateTime()();
  TextColumn get doctorName => text().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class MonthlyInfos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get monthAge => integer()();
  TextColumn get description => text()();
  TextColumn get foodAdvice => text().nullable()();
}

class Milestones extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get monthExpected => integer()();
  TextColumn get title => text()();
  TextColumn get category => text().nullable()();
}

class BabyMilestones extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  IntColumn get milestoneId => integer().references(Milestones, #id)();
  BoolColumn get isAchieved => boolean().withDefault(const Constant(false))();
  DateTimeColumn get dateAchieved => dateTime().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class BabyPhotos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  TextColumn get photoPath => text()();
  TextColumn get caption => text().nullable()();
  DateTimeColumn get dateTaken => dateTime()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class Feedings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  TextColumn get type => text()(); // breast, bottle, solid
  TextColumn get side => text().nullable()(); // left, right, both
  RealColumn get quantity => real().nullable()();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class SleepRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class DiaperChanges extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get babyId => integer().references(Babies, #id)();
  DateTimeColumn get time => dateTime()();
  TextColumn get type => text()(); // urine, stool, mixed
  TextColumn get texture => text().nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [Babies, GrowthRecords, Vaccines, Vaccinations, Appointments, Milestones, BabyMilestones, MonthlyInfos, BabyPhotos, Feedings, SleepRecords, DiaperChanges])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await _seedDefaultMilestones();
        await _seedDefaultVaccines();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // Create Milestones and BabyMilestones tables for existing databases
          await m.createTable(milestones);
          await m.createTable(babyMilestones);
          await _seedDefaultMilestones();
        }
        if (from < 3) {
          await m.createTable(monthlyInfos);
        }
        if (from < 4) {
          await m.createTable(babyPhotos);
        }
        if (from < 5) {
          await m.createTable(feedings);
          await m.createTable(sleepRecords);
          await m.createTable(diaperChanges);
        }
      },
      beforeOpen: (details) async {
        await _seedDefaultVaccines();
        await _seedDefaultMilestones();
      },
    );
  }

  Future<void> _seedDefaultVaccines() async {
    // Check if empty to avoid duplicates if migration runs again (though onCreate only runs once)
    final count = await (select(vaccines).get()).then((l) => l.length);
    if (count == 0) {
      final defaultVaccines = [
        VaccinesCompanion.insert(name: 'BCG', monthDue: 0, description: const Value('Tuberculose (Naissance)')),
        VaccinesCompanion.insert(name: 'Hépatite B (1)', monthDue: 0, description: const Value('À la naissance')),
        VaccinesCompanion.insert(name: 'Hépatite B (2)', monthDue: 1, description: const Value('À 1 mois')),
        VaccinesCompanion.insert(name: 'DTC-Polio-Hib (1)', monthDue: 2, description: const Value('Pentavalent (2 mois)')),
        VaccinesCompanion.insert(name: 'Pneumocoque (1)', monthDue: 2, description: const Value('Prevenar (2 mois)')),
        VaccinesCompanion.insert(name: 'DTC-Polio-Hib (2)', monthDue: 4, description: const Value('Pentavalent (4 mois)')),
        VaccinesCompanion.insert(name: 'Pneumocoque (2)', monthDue: 4, description: const Value('Prevenar (4 mois)')),
        VaccinesCompanion.insert(name: 'DTC-Polio-Hib (3)', monthDue: 11, description: const Value('Rappel 11 mois')),
        VaccinesCompanion.insert(name: 'Pneumocoque (3)', monthDue: 11, description: const Value('Rappel 11 mois')),
        VaccinesCompanion.insert(name: 'ROR (1)', monthDue: 12, description: const Value('Rougeole-Oreillons-Rubéole')),
        VaccinesCompanion.insert(name: 'Méningocoque C', monthDue: 12, description: const Value('12 mois')),
        VaccinesCompanion.insert(name: 'ROR (2)', monthDue: 16, description: const Value('Rappel 16-18 mois')),
      ];

      await batch((batch) {
        batch.insertAll(vaccines, defaultVaccines);
      });
    }
  }

  Future<void> _seedDefaultMilestones() async {
    final count = await (select(milestones).get()).then((l) => l.length);
    if (count == 0) {
      final defaultMilestones = [
        MilestonesCompanion.insert(monthExpected: 2, title: 'Sourit en réponse', category: const Value('Social')),
        MilestonesCompanion.insert(monthExpected: 2, title: 'Suit des yeux', category: const Value('Moteur')),
        MilestonesCompanion.insert(monthExpected: 4, title: 'Tient sa tête', category: const Value('Moteur')),
        MilestonesCompanion.insert(monthExpected: 4, title: 'Rit aux éclats', category: const Value('Social')),
        MilestonesCompanion.insert(monthExpected: 6, title: 'Tient assis (avec aide)', category: const Value('Moteur')),
        MilestonesCompanion.insert(monthExpected: 6, title: 'Porte les objets à sa bouche', category: const Value('Cognitif')),
        MilestonesCompanion.insert(monthExpected: 9, title: 'Tient assis (sans aide)', category: const Value('Moteur')),
        MilestonesCompanion.insert(monthExpected: 9, title: 'Fait "Coucou" ou "Au revoir"', category: const Value('Social')),
        MilestonesCompanion.insert(monthExpected: 12, title: 'Marche avec appui', category: const Value('Moteur')),
        MilestonesCompanion.insert(monthExpected: 12, title: 'Dit "Papa" ou "Maman"', category: const Value('Langage')),
      ];

      await batch((batch) {
        batch.insertAll(milestones, defaultMilestones);
      });
    }
  }

  // --- Baby Queries ---
  Stream<List<Baby>> watchAllBabies() {
    return (select(babies)..orderBy([(t) => OrderingTerm.desc(t.birthDate)])).watch();
  }
  
  Future<List<Baby>> getAllBabies() {
    return (select(babies)..orderBy([(t) => OrderingTerm.desc(t.birthDate)])).get();
  }

  // --- Milestones Queries ---
  Future<void> toggleMilestone(int babyId, int milestoneId, bool achieved) async {
    // Check if entry exists
    final existing = await (select(babyMilestones)
      ..where((t) => t.babyId.equals(babyId) & t.milestoneId.equals(milestoneId))
    ).getSingleOrNull();

    if (existing == null) {
      if (achieved) {
        await into(babyMilestones).insert(BabyMilestonesCompanion(
          babyId: Value(babyId),
          milestoneId: Value(milestoneId),
          isAchieved: const Value(true),
          dateAchieved: Value(DateTime.now()),
        ));
      }
    } else {
      await (update(babyMilestones)
        ..where((t) => t.id.equals(existing.id))
      ).write(BabyMilestonesCompanion(
        isAchieved: Value(achieved),
        dateAchieved: Value(achieved ? DateTime.now() : null), // Reset date if unchecked? Or keep logic simple
      ));
    }
  }

  Stream<List<MilestoneWithStatus>> watchMilestonesForBaby(int babyId) {
    final query = select(milestones).join([
      leftOuterJoin(babyMilestones, 
        babyMilestones.milestoneId.equalsExp(milestones.id) & 
        babyMilestones.babyId.equals(babyId)
      ),
    ]);
    
    query.orderBy([OrderingTerm(expression: milestones.monthExpected)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return MilestoneWithStatus(
          milestone: row.readTable(milestones),
          babyMilestone: row.readTableOrNull(babyMilestones),
        );
      }).toList();
    });
  }

  // --- Growth Records Queries ---
  Future<int> addGrowthRecord(GrowthRecordsCompanion entry) {
    return into(growthRecords).insert(entry);
  }

  Stream<List<GrowthRecord>> watchGrowthRecordsForBaby(int babyId) {
    return (select(growthRecords)..where((tbl) => tbl.babyId.equals(babyId))
          ..orderBy([(t) => OrderingTerm(expression: t.dateRecorded, mode: OrderingMode.desc)]))
        .watch();
  }

  // Monthly Infos
  Future<void> insertMonthlyInfos(List<MonthlyInfosCompanion> entries) async {
    await batch((batch) {
      batch.insertAll(monthlyInfos, entries, mode: InsertMode.insertOrReplace);
    });
  }

  Future<MonthlyInfo?> getMonthlyInfoForAge(int months) {
    // Find the closest advice that is <= months
    return (select(monthlyInfos)
      ..where((tbl) => tbl.monthAge.isSmallerOrEqualValue(months))
      ..orderBy([(t) => OrderingTerm(expression: t.monthAge, mode: OrderingMode.desc)])
      ..limit(1))
      .getSingleOrNull();
  }

  // --- Appointments Queries ---
  Future<int> addAppointment(AppointmentsCompanion entry) async {
    final id = await into(appointments).insert(entry);
    
    // Schedule notification if date is present
    if (entry.appointmentDate.present) {
      final date = entry.appointmentDate.value;
      final reason = entry.reason.present ? entry.reason.value : 'Rendez-vous médical';
      
      // Schedule reminder 24h before, or 1h before if late
      DateTime reminderDate = date.subtract(const Duration(hours: 24));
      
      
      _scheduleAppointmentReminder(id, date, reason ?? 'Rendez-vous');
      
      // TEST: Show immediate notification to verify system works
      NotificationService().showImmediateNotification(
        title: '✅ RDV créé',
        body: 'Rendez-vous programmé pour ${date.hour}:${date.minute.toString().padLeft(2, '0')}',
      );
    }
    return id;
  }

  Stream<List<Appointment>> watchAppointmentsForBaby(int babyId) {
    return (select(appointments)
          ..where((tbl) => tbl.babyId.equals(babyId))
          ..orderBy([(t) => OrderingTerm(expression: t.appointmentDate)]))
        .watch();
  }

  Future<void> updateAppointment(Appointment entry) async {
    await update(appointments).replace(entry);
    
    // Manage notification
    if (entry.appointmentDate.isAfter(DateTime.now())) {
      _scheduleAppointmentReminder(entry.id, entry.appointmentDate, entry.reason ?? 'Rendez-vous');
    } else {
      NotificationService().cancelNotification(entry.id);
    }
  }

  Future<void> deleteAppointment(int id) async {
    await (delete(appointments)..where((t) => t.id.equals(id))).go();
    NotificationService().cancelNotification(id);
  }

  void _scheduleAppointmentReminder(int id, DateTime date, String reason) {
    final now = DateTime.now();
    DateTime? scheduledTime;
    
    print('🔔 NOTIFICATION DEBUG: Scheduling reminder for appointment ID $id');
    print('🔔 Appointment date: $date');
    print('🔔 Current time: $now');
    print('🔔 Difference in minutes: ${date.difference(now).inMinutes}');
    
    if (date.difference(now).inHours >= 25) { // If > 25h, remind 24h before
      scheduledTime = date.subtract(const Duration(hours: 24));
    } else if (date.difference(now).inMinutes >= 90) { // If > 1.5h, remind 1h before
      scheduledTime = date.subtract(const Duration(hours: 1));
    } else if (date.difference(now).inMinutes >= 20) { // If > 20m, remind 15m before
      scheduledTime = date.subtract(const Duration(minutes: 15));
    } else if (date.isAfter(now)) {
      // If < 20m but future, remind 2 min before, or immediate if very close
      scheduledTime = date.subtract(const Duration(minutes: 2));
      if (scheduledTime.isBefore(now)) {
        scheduledTime = now.add(const Duration(seconds: 5));
      }
    }

    print('🔔 Scheduled notification time: $scheduledTime');

    if (scheduledTime != null && scheduledTime.isAfter(now)) {
      print('🔔 CALLING NotificationService.scheduleNotification()');
      NotificationService().scheduleNotification(
        id: id,
        title: 'Rappel Rendez-vous 📅',
        body: 'Bientôt : $reason',
        scheduledDate: scheduledTime,
      );
    } else {
      print('🔔 NOT scheduling: scheduledTime is null or in the past');
    }
  }

  // --- Vaccines Queries ---
  Future<int> addVaccination(VaccinationsCompanion entry) {
    return into(vaccinations).insert(entry);
  }

  Future<List<Vaccine>> getAllVaccines() {
    return select(vaccines).get();
  }

  // Fetch all vaccines and check if they are done for a specific baby
  Stream<List<VaccineWithStatus>> watchVaccinesStatusForBaby(int babyId) {
    final query = select(vaccines).join([
      leftOuterJoin(vaccinations, 
        vaccinations.vaccineId.equalsExp(vaccines.id) & 
        vaccinations.babyId.equals(babyId)
      ),
    ]);
    
    query.orderBy([OrderingTerm(expression: vaccines.monthDue)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return VaccineWithStatus(
          vaccine: row.readTable(vaccines),
          vaccination: row.readTableOrNull(vaccinations),
        );
      }).toList();
    });
  }

  // --- Baby Photos Queries ---
  Future<int> addPhoto(BabyPhotosCompanion entry) {
    return into(babyPhotos).insert(entry);
  }

  Future<void> deletePhoto(int photoId) {
    return (delete(babyPhotos)..where((p) => p.id.equals(photoId))).go();
  }

  Future<void> updatePhotoCaption(int photoId, String? caption) {
    return (update(babyPhotos)..where((p) => p.id.equals(photoId)))
        .write(BabyPhotosCompanion(caption: Value(caption)));
  }

  Stream<List<BabyPhoto>> watchPhotosForBaby(int babyId) {
    return (select(babyPhotos)
          ..where((p) => p.babyId.equals(babyId))
          ..orderBy([(p) => OrderingTerm.desc(p.dateTaken)]))
        .watch();
  }
}

// Helper class to hold the join result
class VaccineWithStatus {
  final Vaccine vaccine;
  final Vaccination? vaccination;

  VaccineWithStatus({required this.vaccine, this.vaccination});
  
  bool get isDone => vaccination != null;
}

class MilestoneWithStatus {
  final Milestone milestone;
  final BabyMilestone? babyMilestone;
  
  MilestoneWithStatus({required this.milestone, this.babyMilestone});

  bool get isAchieved => babyMilestone?.isAchieved ?? false;
}

// Add these methods to AppDatabase class (at the end before closing brace)
extension SyncQueries on AppDatabase {
  // Get unsynced babies
  Future<List<Baby>> getUnsyncedBabies() async {
    return (select(babies)..where((b) => b.isSynced.equals(false))).get();
  }

  // Get unsynced growth records
  Future<List<GrowthRecord>> getUnsyncedGrowthRecords() async {
    return (select(growthRecords)..where((g) => g.isSynced.equals(false))).get();
  }

  // Get unsynced vaccinations
  Future<List<Vaccination>> getUnsyncedVaccinations() async {
    return (select(vaccinations)..where((v) => v.isSynced.equals(false))).get();
  }

  // Get unsynced appointments
  Future<List<Appointment>> getUnsyncedAppointments() async {
    return (select(appointments)..where((a) => a.isSynced.equals(false))).get();
  }

  // --- Daily Tracking Queries ---
  
  // Feedings
  Future<int> addFeeding(FeedingsCompanion entry) {
    return into(feedings).insert(entry);
  }

  Stream<List<Feeding>> watchFeedingsForBaby(int babyId) {
    return (select(feedings)
          ..where((t) => t.babyId.equals(babyId))
          ..orderBy([(t) => OrderingTerm.desc(t.startTime)]))
        .watch();
  }

  // Sleep Records
  Future<int> addSleepRecord(SleepRecordsCompanion entry) {
    return into(sleepRecords).insert(entry);
  }

  Stream<List<SleepRecord>> watchSleepRecordsForBaby(int babyId) {
    return (select(sleepRecords)
          ..where((t) => t.babyId.equals(babyId))
          ..orderBy([(t) => OrderingTerm.desc(t.startTime)]))
        .watch();
  }

  // Diaper Changes
  Future<int> addDiaperChange(DiaperChangesCompanion entry) {
    return into(diaperChanges).insert(entry);
  }

  Stream<List<DiaperChange>> watchDiaperChangesForBaby(int babyId) {
    return (select(diaperChanges)
          ..where((t) => t.babyId.equals(babyId))
          ..orderBy([(t) => OrderingTerm.desc(t.time)]))
        .watch();
  }

  // Delete Operations
  Future<void> deleteFeeding(int id) {
    return (delete(feedings)..where((t) => t.id.equals(id))).go();
  }

  Future<void> deleteSleepRecord(int id) {
    return (delete(sleepRecords)..where((t) => t.id.equals(id))).go();
  }

  Future<void> deleteDiaperChange(int id) {
    return (delete(diaperChanges)..where((t) => t.id.equals(id))).go();
  }

  // Unsynced Getters for Daily Tracking
  Future<List<Feeding>> getUnsyncedFeedings() async {
    return (select(feedings)..where((t) => t.isSynced.equals(false))).get();
  }

  Future<List<SleepRecord>> getUnsyncedSleepRecords() async {
    return (select(sleepRecords)..where((t) => t.isSynced.equals(false))).get();
  }

  Future<List<DiaperChange>> getUnsyncedDiaperChanges() async {
    return (select(diaperChanges)..where((t) => t.isSynced.equals(false))).get();
  }

  // Getters for PDF Report
  Future<List<Feeding>> getFeedingsForBaby(int babyId) async {
    return (select(feedings)..where((t) => t.babyId.equals(babyId))..orderBy([(t) => OrderingTerm.desc(t.startTime)])).get();
  }

  Future<List<SleepRecord>> getSleepRecordsForBaby(int babyId) async {
    return (select(sleepRecords)..where((t) => t.babyId.equals(babyId))..orderBy([(t) => OrderingTerm.desc(t.startTime)])).get();
  }

  Future<List<DiaperChange>> getDiaperChangesForBaby(int babyId) async {
    return (select(diaperChanges)..where((t) => t.babyId.equals(babyId))..orderBy([(t) => OrderingTerm.desc(t.time)])).get();
  }

  // Mark all as synced
  Future<void> markAllAsSynced() async {
    await (update(babies)..where((b) => b.isSynced.equals(false))).write(const BabiesCompanion(isSynced: Value(true)));
    await (update(growthRecords)..where((g) => g.isSynced.equals(false))).write(const GrowthRecordsCompanion(isSynced: Value(true)));
    await (update(vaccinations)..where((v) => v.isSynced.equals(false))).write(const VaccinationsCompanion(isSynced: Value(true)));
    await (update(appointments)..where((a) => a.isSynced.equals(false))).write(const AppointmentsCompanion(isSynced: Value(true)));
    
    // Daily Tracking
    await (update(feedings)..where((t) => t.isSynced.equals(false))).write(const FeedingsCompanion(isSynced: Value(true)));
    await (update(sleepRecords)..where((t) => t.isSynced.equals(false))).write(const SleepRecordsCompanion(isSynced: Value(true)));
    await (update(diaperChanges)..where((t) => t.isSynced.equals(false))).write(const DiaperChangesCompanion(isSynced: Value(true)));
  }

  // Clear all user data (for logout)
  Future<void> clearAllData() async {
    await delete(babyPhotos).go();
    await delete(babyMilestones).go();
    await delete(growthRecords).go();
    await delete(vaccinations).go();
    await delete(appointments).go();
    
    // Daily Tracking
    await delete(feedings).go();
    await delete(sleepRecords).go();
    await delete(diaperChanges).go();

    await delete(babies).go();
    // Do NOT delete 'vaccines', 'milestones', 'monthlyInfos' as they are static data
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}

final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});
