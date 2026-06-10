import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/reviews/domain/repositories/review_repository.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_event.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final ReviewRepository reviewRepository;
  final ErrorDisplayService errorDisplayService;

  ReviewBloc(this.reviewRepository, this.errorDisplayService) : super(const ReviewState.initial()) {
    on<GetReviewsByProductEvent>(_onGetReviewsByProduct);
    on<GetMyReviewsEvent>(_onGetMyReviews);
    on<CreateReviewEvent>(_onCreateReview);
    on<UpdateReviewEvent>(_onUpdateReview);
    on<DeleteReviewEvent>(_onDeleteReview);
  }

  Future<void> _onGetReviewsByProduct(
    GetReviewsByProductEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewState.loading());

    try {
      final result = await reviewRepository.getReviewsByProduct(event.productId);
      emit(ReviewState.loaded(reviews: result.reviews, pagination: result.pagination));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ReviewState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onGetMyReviews(
    GetMyReviewsEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewState.loading());

    try {
      final result = await reviewRepository.getMyReviews();
      emit(ReviewState.loaded(reviews: result.reviews, pagination: result.pagination));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ReviewState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onCreateReview(
    CreateReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewState.loading());

    try {
      final review = await reviewRepository.createReview(event.request);
      emit(ReviewState.reviewCreated(review: review));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ReviewState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onUpdateReview(
    UpdateReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewState.loading());

    try {
      final review = await reviewRepository.updateReview(
        event.id,
        event.request,
      );
      emit(ReviewState.reviewUpdated(review: review));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ReviewState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onDeleteReview(
    DeleteReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewState.loading());

    try {
      await reviewRepository.deleteReview(event.id);
      emit(ReviewState.reviewDeleted(deletedId: event.id));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ReviewState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
