

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';
import 'package:sanly_kitap/features/cart/domain/usecase/cart_usecases.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_event.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartUseCases useCases;

  CartBloc(this.useCases) : super(CartInitial()) {
    on<LoadCartEvent>(_onLoadCart);
    on<AddToCartEvent>(_onAddToCart);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<IncreaseQuantityEvent>(_onIncreaseQuantity);
    on<DecreaseQuantityEvent>(_onDecreaseQuantity);
    on<ClearCartEvent>(_onClearCart);
  }

  Future<void> _onLoadCart(LoadCartEvent event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final items = await useCases.getCartItems();
      final total = _calculateTotal(items);
      emit(CartLoaded(items: items, totalPrice: total));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onAddToCart(AddToCartEvent event, Emitter<CartState> emit) async {
    try {
      await useCases.addToCart(event.item);
      add(LoadCartEvent());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onRemoveFromCart(RemoveFromCartEvent event, Emitter<CartState> emit) async {
    try {
      await useCases.removeFromCart(event.id);
      add(LoadCartEvent());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onIncreaseQuantity(IncreaseQuantityEvent event, Emitter<CartState> emit) async {
    try {
      await useCases.increaseQuantity(event.id);
      add(LoadCartEvent());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onDecreaseQuantity(DecreaseQuantityEvent event, Emitter<CartState> emit) async {
    try {
      await useCases.decreaseQuantity(event.id);
      add(LoadCartEvent());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onClearCart(ClearCartEvent event, Emitter<CartState> emit) async {
    try {
      await useCases.clearCart();
      add(LoadCartEvent());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  double _calculateTotal(List<CartItem> items) {
    return items.fold(0, (sum, item) {
      final price = item.price;
      return sum + price * item.quantity;
    });
  }
}

