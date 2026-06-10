abstract class FavoriteRepository {
  Future<List<String>> getFavorites();
  Future<void> addToFavorites(String productId);
  Future<void> removeFromFavorites(String productId);
  Future<bool> checkFavorite(String productId);
}
