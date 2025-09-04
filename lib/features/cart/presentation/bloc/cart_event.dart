import 'package:equatable/equatable.dart';
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';

abstract class CartEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCartEvent extends CartEvent {}

class AddToCartEvent extends CartEvent {
  final CartItem item;
  AddToCartEvent(this.item);
  @override
  List<Object?> get props => [item];
}

class RemoveFromCartEvent extends CartEvent {
  final int id;
  RemoveFromCartEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class IncreaseQuantityEvent extends CartEvent {
  final int id;
  IncreaseQuantityEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class DecreaseQuantityEvent extends CartEvent {
  final int id;
  DecreaseQuantityEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class ClearCartEvent extends CartEvent {}





// abstract class CartEvent {}

// class LoadCartEvent extends CartEvent {}

// class AddToCartEvent extends CartEvent {
//   final MockBook book;
//   final double price;

//   AddToCartEvent(this.book, this.price);
// }

// class RemoveFromCart extends CartEvent {
//   final MockBook book;
//   RemoveFromCart({required this.book});
// }

// class IncreaseQuantity extends CartEvent {
//   final MockBook book;

//   IncreaseQuantity(this.book);
// }

// class DecreaseQuantity extends CartEvent {
//   final MockBook book;

//   DecreaseQuantity(this.book);
// }
