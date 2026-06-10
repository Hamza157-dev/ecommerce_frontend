import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/payments/domain/repositories/payment_repository.dart';
import 'package:ecommerce_user/features/payments/presentation/bloc/payment_event.dart';
import 'package:ecommerce_user/features/payments/presentation/bloc/payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository paymentRepository;
  final ErrorDisplayService errorDisplayService;

  PaymentBloc(this.paymentRepository, this.errorDisplayService) : super(const PaymentState.initial()) {
    on<CreatePaymentIntentEvent>(_onCreatePaymentIntent);
    on<ResetPaymentEvent>(_onReset);
  }

  Future<void> _onReset(
    ResetPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(const PaymentState.initial());
  }

  Future<void> _onCreatePaymentIntent(
    CreatePaymentIntentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(const PaymentState.loading());

    try {
      final paymentIntent = await paymentRepository.createPaymentIntent(
        event.orderId,
      );
      emit(PaymentState.paymentIntentCreated(paymentIntent: paymentIntent));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(PaymentState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
