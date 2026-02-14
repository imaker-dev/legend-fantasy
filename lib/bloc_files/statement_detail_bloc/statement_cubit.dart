import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/all_repo/statement_repo.dart';

part 'statement_state.dart';

class StatementCubit extends Cubit<StatementState> {
  StatementCubit() : super(StatementInitial());

  StatementRepo statementRepo = StatementRepo();

  Future<void> downloadStatement(dynamic sortType) async {
    try {
      emit(StatementLoading());
      final data = await statementRepo.downloadStatement(sortType);
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        emit(StatementLoaded(data));
      } else {
        emit(StatementError(data.message ?? ''));
      }
    } catch (e) {
      emit(StatementFailure(StringConstant.internalServerError));
    }
  }

  Future<void> statementType() async {
    try {
      emit(StatementLoading());
      final data = await statementRepo.statementTypeList();
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        emit(StatementLoadedList(data));
      } else {
        emit(StatementError(data.message ?? ''));
      }
    } catch (e) {
      emit(StatementFailure(StringConstant.internalServerError));
    }
  }

  Future<void> downloadDepositInVoice(String transactionId) async {
    try {
      emit(StatementLoading());
      final data = await statementRepo.dowanloadDepositInvoice(transactionId);
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        emit(StatementLoaded(data));
      } else {
        emit(StatementError(data.message ?? ''));
      }
    } catch (e) {
      // print(e);
      emit(StatementFailure(StringConstant.internalServerError));
    }
  }

  Future<void> downloadWithdrawalInVoice(String transactionId) async {
    try {
      emit(StatementLoading());
      final data =
          await statementRepo.dowanloadWithdrawalsInvoice(transactionId);
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        emit(StatementLoaded(data));
      } else {
        emit(StatementError(data.message ?? ''));
      }
    } catch (e) {
      // print(e);
      emit(StatementFailure(StringConstant.internalServerError));
    }
  }
}
