// manifest: startProject

import 'package:drift/drift.dart';

// Этот интерфейс теперь не содержит 'AppDatabase', 
// чтобы избежать прямой зависимости от Drift в других пакетах.
// Пакеты будут работать с DAO, которые получают эту зависимость "под капотом".
abstract class IDatabaseService {
  Future<void> close();
  GeneratedDatabase get database;
}