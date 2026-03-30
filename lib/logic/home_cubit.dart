import 'package:flutter_bloc/flutter_bloc.dart';

enum HomePage {
  tabs,
  search,
  bookDetails,
  placeOrder,
  checkoutCard,
  orderSuccess,
  editProfile,
  updatePassword,
  myOrders,
}

class BookItem {
  const BookItem({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
  });

  final String id;
  final String title;
  final double price;
  final String image;
  final String description;
}

class CartItem {
  const CartItem({
    required this.book,
    this.quantity = 1,
  });

  final BookItem book;
  final int quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      book: book,
      quantity: quantity ?? this.quantity,
    );
  }
}

class OrderItem {
  const OrderItem({
    required this.id,
    required this.date,
    required this.total,
  });

  final String id;
  final String date;
  final double total;
}

class HomeState {
  const HomeState({
    this.bottomNavIndex = 0,
    this.bannerIndex = 0,
    this.page = HomePage.tabs,
    this.selectedBook,
    this.searchQuery = '',
    this.wishlistIds = const {},
    this.cartItems = const [],
    this.orders = const [],
    this.fullName = 'Sayed Abdul-Aziz',
    this.phone = '',
    this.address = '',
    this.governorate = 'Cairo',
  });

  final int bottomNavIndex;
  final int bannerIndex;
  final HomePage page;
  final BookItem? selectedBook;
  final String searchQuery;
  final Set<String> wishlistIds;
  final List<CartItem> cartItems;
  final List<OrderItem> orders;
  final String fullName;
  final String phone;
  final String address;
  final String governorate;

  double get cartTotal {
    return cartItems.fold<double>(
      0,
      (sum, item) => sum + (item.book.price * item.quantity),
    );
  }

  HomeState copyWith({
    int? bottomNavIndex,
    int? bannerIndex,
    HomePage? page,
    BookItem? selectedBook,
    bool clearSelectedBook = false,
    String? searchQuery,
    Set<String>? wishlistIds,
    List<CartItem>? cartItems,
    List<OrderItem>? orders,
    String? fullName,
    String? phone,
    String? address,
    String? governorate,
  }) {
    return HomeState(
      bottomNavIndex: bottomNavIndex ?? this.bottomNavIndex,
      bannerIndex: bannerIndex ?? this.bannerIndex,
      page: page ?? this.page,
      selectedBook: clearSelectedBook ? null : (selectedBook ?? this.selectedBook),
      searchQuery: searchQuery ?? this.searchQuery,
      wishlistIds: wishlistIds ?? this.wishlistIds,
      cartItems: cartItems ?? this.cartItems,
      orders: orders ?? this.orders,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      governorate: governorate ?? this.governorate,
    );
  }
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  static const List<BookItem> catalog = [
    BookItem(
      id: 'b1',
      title: 'The Republic',
      price: 235,
      image:
          'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?auto=format&fit=crop&w=500&q=80',
      description:
          'A timeless philosophical classic by Plato about justice, society, and the ideal state.',
    ),
    BookItem(
      id: 'b2',
      title: 'The Republic (Part II)',
      price: 235,
      image:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&w=500&q=80',
      description:
          'Continuation of the core dialogues, exploring ethics and civic responsibility.',
    ),
    BookItem(
      id: 'b3',
      title: 'Black Heart',
      price: 285,
      image:
          'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?auto=format&fit=crop&w=500&q=80',
      description:
          'A modern dark-fiction title with emotional storytelling and fast pacing.',
    ),
    BookItem(
      id: 'b4',
      title: 'Mystic Archive',
      price: 210,
      image:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=500&q=80',
      description:
          'Fantasy adventure packed with lore, hidden history, and magical kingdoms.',
    ),
  ];

  List<BookItem> get bestSellers => catalog;

  List<BookItem> get wishlistBooks => catalog
      .where((book) => state.wishlistIds.contains(book.id))
      .toList(growable: false);

  List<BookItem> get filteredBooks {
    final q = state.searchQuery.toLowerCase();
    if (q.isEmpty) {
      return catalog;
    }
    return catalog
        .where((book) => book.title.toLowerCase().contains(q))
        .toList(growable: false);
  }

  void setBottomNavIndex(int index) {
    emit(state.copyWith(bottomNavIndex: index, page: HomePage.tabs));
  }

  void setBannerIndex(int index) {
    emit(state.copyWith(bannerIndex: index));
  }

  void openSearch() => emit(state.copyWith(page: HomePage.search));

  void openBookDetails(BookItem book) {
    emit(state.copyWith(page: HomePage.bookDetails, selectedBook: book));
  }

  void openPlaceOrder() => emit(state.copyWith(page: HomePage.placeOrder));

  void openCheckoutCard() => emit(state.copyWith(page: HomePage.checkoutCard));

  void openEditProfile() => emit(state.copyWith(page: HomePage.editProfile));

  void openUpdatePassword() => emit(state.copyWith(page: HomePage.updatePassword));

  void openMyOrders() => emit(state.copyWith(page: HomePage.myOrders));

  void backToTabs() => emit(
        state.copyWith(
          page: HomePage.tabs,
          clearSelectedBook: true,
        ),
      );

  void backFromInnerPage() {
    switch (state.page) {
      case HomePage.search:
      case HomePage.bookDetails:
      case HomePage.editProfile:
      case HomePage.updatePassword:
      case HomePage.myOrders:
      case HomePage.orderSuccess:
        backToTabs();
        return;
      case HomePage.placeOrder:
        emit(state.copyWith(page: HomePage.tabs, bottomNavIndex: 2));
        return;
      case HomePage.checkoutCard:
        emit(state.copyWith(page: HomePage.placeOrder));
        return;
      case HomePage.tabs:
        return;
    }
  }

  void toggleWishlist(BookItem book) {
    final ids = <String>{...state.wishlistIds};
    if (ids.contains(book.id)) {
      ids.remove(book.id);
    } else {
      ids.add(book.id);
    }
    emit(state.copyWith(wishlistIds: ids));
  }

  bool isWishlisted(BookItem book) => state.wishlistIds.contains(book.id);

  void addToCart(BookItem book) {
    final items = [...state.cartItems];
    final index = items.indexWhere((item) => item.book.id == book.id);
    if (index == -1) {
      items.add(CartItem(book: book));
    } else {
      final current = items[index];
      items[index] = current.copyWith(quantity: current.quantity + 1);
    }
    emit(state.copyWith(cartItems: items));
  }

  void removeFromCart(BookItem book) {
    final items = state.cartItems
        .where((item) => item.book.id != book.id)
        .toList(growable: false);
    emit(state.copyWith(cartItems: items));
  }

  void increaseQuantity(BookItem book) {
    final items = [...state.cartItems];
    final index = items.indexWhere((item) => item.book.id == book.id);
    if (index == -1) {
      return;
    }
    final current = items[index];
    items[index] = current.copyWith(quantity: current.quantity + 1);
    emit(state.copyWith(cartItems: items));
  }

  void decreaseQuantity(BookItem book) {
    final items = [...state.cartItems];
    final index = items.indexWhere((item) => item.book.id == book.id);
    if (index == -1) {
      return;
    }
    final current = items[index];
    if (current.quantity <= 1) {
      items.removeAt(index);
    } else {
      items[index] = current.copyWith(quantity: current.quantity - 1);
    }
    emit(state.copyWith(cartItems: items));
  }

  void setSearchQuery(String value) => emit(state.copyWith(searchQuery: value));

  void updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) {
    emit(
      state.copyWith(
        fullName: fullName,
        phone: phone,
        address: address,
        page: HomePage.tabs,
      ),
    );
  }

  void updatePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) {
    if (currentPassword.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty ||
        newPassword != confirmPassword) {
      return;
    }
    emit(state.copyWith(page: HomePage.tabs));
  }

  void setGovernorate(String value) => emit(state.copyWith(governorate: value));

  void submitOrder() {
    if (state.cartItems.isEmpty) {
      return;
    }
    final nextOrder = OrderItem(
      id: 'Order No${DateTime.now().millisecondsSinceEpoch}',
      date:
          '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
      total: state.cartTotal,
    );
    emit(
      state.copyWith(
        page: HomePage.orderSuccess,
        cartItems: const [],
        orders: [nextOrder, ...state.orders],
      ),
    );
  }
}
