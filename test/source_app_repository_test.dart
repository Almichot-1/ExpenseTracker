import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/source_apps/data/source_app_repository.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sync preserves user enabled state for persisted source apps', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final repository = SourceAppRepository(database);
    addTearDown(database.close);

    await repository.syncInstalledApps(const [
      InstalledSourceApp(
        packageName: 'com.bank.app',
        displayName: 'Bank App',
        isLikelyFinanceApp: true,
        isSystemApp: false,
      ),
    ]);

    final firstSnapshot = await database.getSourceApps();
    await repository.setSourceEnabled(
      sourceApp: firstSnapshot.single,
      isEnabled: true,
    );

    await repository.syncInstalledApps(const [
      InstalledSourceApp(
        packageName: 'com.bank.app',
        displayName: 'Bank App Updated',
        isLikelyFinanceApp: true,
        isSystemApp: false,
      ),
    ]);

    final secondSnapshot = await database.getSourceApps();
    expect(secondSnapshot.single.displayName, 'Bank App Updated');
    expect(secondSnapshot.single.isEnabled, isTrue);
    expect(await repository.countEnabled(), 1);
  });
}
