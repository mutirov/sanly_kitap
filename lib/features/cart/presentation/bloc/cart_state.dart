import 'package:equatable/equatable.dart';
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final double totalPrice;

  CartLoaded({required this.items, required this.totalPrice});

  @override
  List<Object?> get props => [items, totalPrice];
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
  @override
  List<Object?> get props => [message];
}


// abstract class CartState {}

// class CartInitial extends CartState {}

// class CartUpdated extends CartState {
//   final List<CartItem> items;
//   final double totalPrice;

//   CartUpdated({required this.items, required this.totalPrice});
// }
