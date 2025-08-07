// manifest: startProject

abstract class ISyncMetadataLocalDataSource {
  Future<DateTime?> getLastSyncTimestamp(String entityType, {required int userId});
  Future<void> updateLastSyncTimestamp(String entityType, DateTime timestamp, {required int userId});
  Future<int> getSyncVersion(String entityType, {required int userId});
  Future<void> updateSyncVersion(String entityType, int version, {required int userId});
  Future<void> clearSyncMetadata(String entityType, {required int userId});
}