part of 'drawer_cubit.dart';

@immutable
sealed class DrawerState {}

final class DrawerInitial extends DrawerState {}

final class DrawerAPI extends DrawerState {}

final class DrawerLoaded extends DrawerState {
  final dynamic data;
  DrawerLoaded(this.data);
}

final class DrawerLoading extends DrawerState {
  final bool isLoading;
  DrawerLoading(this.isLoading);
}

final class DrawerProcessing extends DrawerState {
  DrawerProcessing();
}
final class DrawerOtpSentSucess extends DrawerState {
  final String message;
  DrawerOtpSentSucess(this.message);
}

final class DrawerError extends DrawerState {
  final String error;
  DrawerError(this.error);
}

final class DrawerProfileImageUpdated extends DrawerState {
  final dynamic data;
  DrawerProfileImageUpdated(this.data);
}

class GenderState extends DrawerState {
  final String selectedGender;
  GenderState(this.selectedGender);
}

class DateState extends DrawerState {
  final String dob;
  DateState(this.dob);
}

final class DrawerErrorImage extends DrawerState {
  final String error;
  DrawerErrorImage(this.error);
}

class SupportQueryState extends DrawerState {
  final int selectedIndex;

  SupportQueryState({required this.selectedIndex});
}
final class ExpandedState extends DrawerState {
  final bool isExpanded;
  ExpandedState(this.isExpanded);
}
class SupportChat extends DrawerState {
  final dynamic data;
  SupportChat(this.data);
}

final class DrawerUserStatsLoaded extends DrawerState {
  final dynamic data;
  final UserStatsModel userStatsModel;
  DrawerUserStatsLoaded(this.data, this.userStatsModel);
}

final class SupportLoaded extends DrawerState {
  final dynamic data;
  SupportLoaded(this.data);
}

class ImageSelectedState extends DrawerState {
  final File image;
  ImageSelectedState(this.image);
}

class DeleteSuccess extends DrawerState {
  final dynamic data;
  DeleteSuccess(this.data);
}

class EmailOtpVerifySucess extends DrawerState {
  final dynamic data;
  EmailOtpVerifySucess(this.data);
}

class EnableNotification extends DrawerState {
  final bool onChange;
  EnableNotification(this.onChange);
}


class KycDocumentImageSelectState extends DrawerState {
  final int type;
  final int docType;
  final File file;
  KycDocumentImageSelectState(this.type,this.file, this.docType);
}

