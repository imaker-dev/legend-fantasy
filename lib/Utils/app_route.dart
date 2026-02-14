import 'package:flutter/material.dart';
import 'package:fantasy_app/Custom/camera_scanner_custom.dart';
import 'package:fantasy_app/Custom/custom_no_connection.dart';
import 'package:fantasy_app/Views/Challenge/challenge_chat_group_details_view.dart';
import 'package:fantasy_app/Views/Challenge/challenge_create_group.dart';
import 'package:fantasy_app/Views/Contest/TabViews/GuruStatsTab/guru_profile_view.dart';
import 'package:fantasy_app/Views/Contest/contest_detail_view.dart';
import 'package:fantasy_app/Views/Contest/contest_invite_code_view.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/Views/Contest/create_contest_view.dart';
import 'package:fantasy_app/Views/Contest/private_contest_detail_view.dart';
import 'package:fantasy_app/Views/CreateTeam/create_team.dart';
import 'package:fantasy_app/Views/CreateTeam/switch_team_view.dart';
import 'package:fantasy_app/Views/Profile/aadhar_verify_sucess.dart';
import 'package:fantasy_app/Views/Profile/digital_locker_web_view.dart';
import 'package:fantasy_app/Views/Profile/profile_pending_view.dart';
import 'package:fantasy_app/Views/deep_links/deep_link_contest_details.dart';
import 'package:fantasy_app/Views/deep_links/user_team_preview.dart';
import 'package:fantasy_app/Views/Login/Widget/set_team_name.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_cancel_contest_view.dart';
import 'package:fantasy_app/Views/Profile/verify_details.dart';
import 'package:fantasy_app/Views/CreateTeam/create_team_add_backup.dart';
import 'package:fantasy_app/Views/CreateTeam/line_up.dart';
import 'package:fantasy_app/Views/CreateTeam/select_captain_view.dart';
import 'package:fantasy_app/Views/CreateTeam/select_team_view.dart';
import 'package:fantasy_app/Views/Dashboard/dashboard_view.dart';
import 'package:fantasy_app/Views/Login/Widget/add_mobile_number.dart';
import 'package:fantasy_app/Views/Login/Widget/login_widget.dart';
import 'package:fantasy_app/Views/Login/Widget/new_password_view.dart';
import 'package:fantasy_app/Views/Login/Widget/otp_verification_view.dart';
import 'package:fantasy_app/Views/Login/Widget/password_reset_view.dart';
import 'package:fantasy_app/Views/Login/Widget/register_view.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_match_details_view1.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_match_details_view2.dart';
import 'package:fantasy_app/Views/Notification/notification_view.dart';
import 'package:fantasy_app/Views/Player/player_info.dart';
import 'package:fantasy_app/Views/Profile/skill_score.dart';
import 'package:fantasy_app/Views/Profile/sport_skill_score.dart';
import 'package:fantasy_app/Views/Profile/user_career_stats.dart';
import 'package:fantasy_app/Views/Profile/verify_pancard.dart';
import 'package:fantasy_app/Views/Splash_view.dart';
import 'package:fantasy_app/Views/Wallet/add_cash_view.dart';
import 'package:fantasy_app/Views/Wallet/payment_offer.dart';
import 'package:fantasy_app/Views/Challenge/challenge_chat_screen.dart';
import 'package:fantasy_app/Views/Challenge/challenge_create_chat.dart';
import 'package:fantasy_app/Views/Winners/compare_team.dart';
import 'package:fantasy_app/Views/Winners/mega_contest_details_winners.dart';
import 'package:fantasy_app/Views/Winners/recent_common_matches.dart';
import 'package:fantasy_app/Views/Winners/report_profile.dart';
import 'package:fantasy_app/Views/Winners/report_profile_detail.dart';
import 'package:fantasy_app/Views/Challenge/suggested_people_view.dart';
import 'package:fantasy_app/Views/Challenge/winner_challenge.dart';
import 'package:fantasy_app/Views/Winners/winner_profile.dart';
import 'package:fantasy_app/Views/delete_account.dart';
import 'package:fantasy_app/Views/Challenge/chat_screen.dart';
import 'package:fantasy_app/Views/drawer/business_inquiry_view.dart';
import 'package:fantasy_app/Views/drawer/discount_points_awarded.dart';
import 'package:fantasy_app/Views/drawer/support_chat_screen.dart';
import 'package:fantasy_app/Views/drawer/entry_paid.dart';
import 'package:fantasy_app/Views/drawer/generate_query.dart';
import 'package:fantasy_app/Views/drawer/help_support_view.dart';
import 'package:fantasy_app/Views/drawer/invite_friends.dart';
import 'package:fantasy_app/Views/drawer/level_screen.dart';
import 'package:fantasy_app/Views/drawer/link_wallet.dart';
import 'package:fantasy_app/Views/drawer/link_wallet_otp.dart';
import 'package:fantasy_app/Views/drawer/manage_payments.dart';
import 'package:fantasy_app/Views/drawer/my_balance.dart';
import 'package:fantasy_app/Views/Profile/my_balance_second.dart';
import 'package:fantasy_app/Views/Profile/my_profile.dart';
import 'package:fantasy_app/Views/drawer/my_transactions.dart';
import 'package:fantasy_app/Views/drawer/past_ticket_view.dart';
import 'package:fantasy_app/Views/drawer/permissions_setting.dart';
import 'package:fantasy_app/Views/drawer/setting.dart';
import 'package:fantasy_app/Views/drawer/statement_details.dart';
import 'package:fantasy_app/Views/drawer/term_condition_view.dart';
import 'package:fantasy_app/Views/drawer/ticket_detail_view.dart';
import 'package:fantasy_app/Views/drawer/transaction_deposit_details.dart';
import 'package:fantasy_app/Views/drawer/verify_bank_details.dart';
import 'package:fantasy_app/Views/drawer/withdraw_details.dart';
import 'package:fantasy_app/Views/drawer/withdrawal_amount.dart';
import 'package:fantasy_app/Views/language_view.dart';
import 'package:fantasy_app/Views/official_partner_view.dart';
import 'package:fantasy_app/Views/rewards/earn_more.dart';
import 'package:fantasy_app/Views/rewards/reward_history_list.dart';
import 'package:fantasy_app/Views/rewards/off_discount_details.dart';
import 'package:fantasy_app/license_verify.dart';

class AppRoute {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final arguments = settings.arguments as Map<String, dynamic>?;

    switch (settings.name) {
      case initialPage:
        return MaterialPageRoute(
            builder: (_) => const SplashView()/*isUserLicenseVerify
                ? const SplashView()
                : const LicenseVerify()*/);
      case splashPage:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case noInternet:
        return MaterialPageRoute(builder: (_) => const NoInternetPage());
      case licensePage:
        return MaterialPageRoute(builder: (_) => const LicenseVerify());
      case languagePage:
        return MaterialPageRoute(builder: (_) => const LanguageView());
      case loginWidgetPage:
        return MaterialPageRoute(builder: (_) =>  LoginWidget(from: arguments?["from"]));
      case setTeamName:
        return MaterialPageRoute(builder: (_) =>  SetTeamName(isFirstSignupBonus:arguments?["isFirstSignupBonus"],bonus: arguments?["bonus"],));
      case registerPage:
        return MaterialPageRoute(builder: (_) => RegisterView());
      case guruProfilePage:
        return MaterialPageRoute(builder: (_) => const GuruProfileView());
      case supportChatScreenPage:
        return MaterialPageRoute(
            builder: (_) => SupportChatScreen(
                  ticketId: arguments?['ticketId'],
                  queryType: arguments?['queryType'],
                  from: arguments?['from'],
                ));
      case chatScreen:
        return MaterialPageRoute(builder: (_) => const ChatScreen());
      case myRewardsListPage:
        return MaterialPageRoute(builder: (_) => RewardHistoryList());
      case myProfilePage:
        return MaterialPageRoute(
            builder: (_) => MyProfile(
                  userId: arguments?['userId'],
                  fromScreen: arguments?['fromScreen'],
                ));
      case myBalancePage:
        return MaterialPageRoute(builder: (_) => const MyBalance());
      case inviteFriendsPage:
        return MaterialPageRoute(builder: (_) => const InviteFriends());
      case passwordResetPage:
        return MaterialPageRoute(builder: (_) => const PasswordResetView());
      case settingPage:
        return MaterialPageRoute(builder: (_) => Setting());
      case otpVerificationPage:
        return MaterialPageRoute(
            builder: (_) => OtpVerificationView(
                  from: arguments?['from'],
                  otp: arguments?['otp'],
                  role: arguments?['role'],
                  number: arguments?['number'],
                ));
      case newPasswordViewPage:
        return MaterialPageRoute(builder: (_) => NewPasswordView());
      case helpSupportPage:
        return MaterialPageRoute(builder: (_) => HelpSupportView());
      case pastTicketViewPage:
        return MaterialPageRoute(builder: (_) => PastTicketView());
      case ticketDetailPage:
        return MaterialPageRoute(
            builder: (_) => TicketDetailView(ticketId: arguments?['ticketId']));
      case linkWalletOtpPage:
        return MaterialPageRoute(builder: (_) => const LinkWalletOtp());
      case myBalanceSecondPage:
        return MaterialPageRoute(
            builder: (_) => MyBalanceSecond(
                  isAllVerify: arguments?['isAllVerify'],
                ));
      case myTransactionsPage:
        return MaterialPageRoute(builder: (_) => const MyTransactions());
      case addCashViewPage:
        return MaterialPageRoute(
            builder: (_) => AddCashView(
                  from: "home",
                ));
      case managePaymentsPage:
        return MaterialPageRoute(builder: (_) => const ManagePayments());
      case verifyBankDetailsPage:
        return MaterialPageRoute(
            builder: (_) => VerifyBankDetails(
                  isVerify: arguments?['isVerify'],
                ));

      case statementDetailsPage:
        return MaterialPageRoute(builder: (_) => const StatementDetails());
      case offDiscountDetailsPage:
        return MaterialPageRoute(
            builder: (_) => OffDiscountDetails(
                  offerDetails: arguments?['offerDetails'],
                  screenType: arguments?['screenType'],
                ));
      case officialPartnerPage:
        return MaterialPageRoute(builder: (_) => const OfficialPartnerView1());
      case earnMorePage:
        return MaterialPageRoute(builder: (_) => const EarnMore());
      case permissionsSettingPage:
        return MaterialPageRoute(builder: (_) => PermissionsSetting());
      case contestInviteCodeViewPage:
        return MaterialPageRoute(
            builder: (_) => ContestInviteCodeView(
                  upcomingMatchData: arguments?['upcomingMatchData'],
                ));
      case notificationViewPage:
        return MaterialPageRoute(builder: (_) => NotificationView());
      case selectCaptainViewPage:
        return MaterialPageRoute(
            builder: (_) => SelectCaptainView(
                  matchId: arguments?['matchId'],
                  teamList: arguments?['teamList'],
                  amount: arguments?['amount'],
                  contestId: arguments?['contestId'],
                  upcomingMatchModel: arguments?['upcomingMatchModel'],
                  captain: arguments?['captain'],
                  viceCaptain: arguments?['viceCaptain'],
                  mode: arguments?['mode'],
                  teamData: arguments?['teamData'],
                  isLineUpDeclare: arguments?['isLineUpDeclare'],
                  isFromPrivateContest: arguments?['isFromPrivateContest'],
                  guruTeamId: arguments?['guruTeamId'],
                ));
      case linkWalletPage:
        return MaterialPageRoute(
            builder: (_) =>
                LinkWallet(arguments?['image'], arguments?['title']));
      case createContestViewPage:
        return MaterialPageRoute(
            builder: (_) => CreateContestView(
                upcomingMatchData: arguments?['upcomingMatchData'],
                from: arguments?['from'],
                challengeUserId: arguments?['challengeUserId'],
                groupChatId: arguments?['groupChatId']));
      case contestTabViewPage:
        return MaterialPageRoute(
            builder: (_) => ContestTabView(
                  index: arguments?['index'],
                  upcomingMatchModel: arguments?['upcomingMatchModel'],
                  isOpenJoinContest: arguments?['isOpenJoinContest'],
                ));
      case myMatchDetailsView2Page:
        return MaterialPageRoute(
            builder: (_) => MyMatchDetailsView2(
                  matchStatus: arguments?['matchStatus'],
                  matchData: arguments?['matchData'],
                  contestData: arguments?['contestData'],
                ));
      case myMatchDetailsView1Page:
        return MaterialPageRoute(
            builder: (_) => MyMatchDetailsView1(
                  matchStatus: arguments?['matchStatus'],
                  matchData: arguments?['matchData'],
                ));
      case createTeamTabPage:
        return MaterialPageRoute(
            builder: (_) => CreateTeam(
                  contestId: arguments?['contestId'],
                  teamId: arguments?['teamId'],
                  amount: arguments?['amount'],
                  upcomingMatchData: arguments?['upcomingmatchModel'],
                  mode: arguments?['mode'],
                  isFromPrivateContest: arguments?['isFromPrivateContest'],
                  guruTeamId: arguments?['guruTeamId'],
                  teamData: arguments?['teamData'],
                ));
      case contestDetailPage:
        return MaterialPageRoute(
            builder: (_) => ContestDetailView(
                  contestModel: arguments?['contestModel'],
                  upcomingMatchModel: arguments?['upcomingMatchModel'],
                  fromIndex: arguments?['fromIndex'],
                  chatId: arguments?['chatId'],
                ));
      case megaContestDetailsWinnerPage:
        return MaterialPageRoute(
            builder: (_) => MegaContestDetailsWinners(
                  matchId: arguments?['matchId'],
                  sportList: arguments?['sportList'],
                ));
      case dashBoardViewPage:
        return MaterialPageRoute(
          builder: (_) => DashBoardView(index: arguments?['index'],isFirstSignupBonus: arguments?['isFirstSignupBonus'],bonus: arguments?["bonus"],),
        );
      case playerInfo:
        return MaterialPageRoute(
          builder: (_) => PlayerInfo(
            player: arguments?['player'],
            matchId: arguments?['matchId'],
            playerFullInfo: arguments?['playerFullInfo'],
            teamId: arguments?['teamId'],
            sportId: arguments?['sportId'],
          ),
        );
      case verifyDetails:
        return MaterialPageRoute(builder: (_) => const VerifyDetails());
      case lineUp:
        return MaterialPageRoute(
            builder: (_) => LineUp(
                  contestId: arguments?['contestId'],
                  upcomingMatchModel: arguments?['upcomingMatchModel'],
                  mode: arguments?['mode'],
                  teamData: arguments?['teamData'],
                  selectedPlayer: arguments?['selectedPlayer'],
                  creditCount: arguments?['creditCount'],
                  viceCaptain: arguments?['viceCaptain'],
                  captain: arguments?['captain'],
                ));
      case selectTeam:
        return MaterialPageRoute(
            builder: (_) => SelectTeamView(
                  upcomingMatchData: arguments?['upcomingMatchData'],
                  contestData: arguments?['contestData'],
                  isMultipleTeam: arguments?['isMultipleTeam'],
                  isFromPrivate: arguments?['isFromPrivate'],
                ));
      case addNumber:
        return MaterialPageRoute(
            builder: (_) => AddMobileNumber(
                  verifyType: arguments?['verifyType'],
                ));
      case entryPaid:
        return MaterialPageRoute(
            builder: (_) => EntryPaid(
                  screenType: arguments?['screenType'],
                  data: arguments?['data'],
                ));
      case transactionDepositDetails:
        return MaterialPageRoute(
            builder: (_) => TransactionDepositDetails(
                  screenType: arguments?['screenType'],
                  transactionData: arguments?['transactionData'],
                ));
      case generateQuery:
        return MaterialPageRoute(builder: (_) => GenerateQuery());
      case userCareerStats:
        return MaterialPageRoute(
            builder: (_) => UserCareerStats(
                  userId: arguments?['userId'],
                  sportList: arguments?['sportList'],
                  fromScreen: arguments?['fromScreen'],
                ));
      case recentCommonMatches:
        return MaterialPageRoute(
            builder: (_) => RecentCommonMatches(
                winnersCompareDetailsModel: arguments?['data'],
                compareId: arguments?['compareId']));
      case winnerProfile:
        return MaterialPageRoute(
            builder: (_) => WinnerProfile(
                userId: arguments?['userId'],
                sportList: arguments?['sportList']));
      case skillScore:
        return MaterialPageRoute(
            builder: (_) => SkillScore(
                  userId: arguments?['userId'],
                  isFromProfile: arguments?['isFromProfile'],
                ));
      case webView:
        return MaterialPageRoute(
            builder: (_) =>
                TermConditionView(screenName: arguments?['screenName']));
      case privateContestShare:
        return MaterialPageRoute(
            builder: (_) => PrivateContestDetailView(
                  contestData: arguments?['contestData'],
                  upcomingMatchData: arguments?['upcomingMatchData'],
                  from: arguments?['from'],
                ));
      case addBackup:
        return MaterialPageRoute(
            builder: (_) => CreateTeamAddBackup(
                  upcomingMatchData: arguments?['upcomingMatchData'],
                  teamId: arguments?['teamId'],
                ));
      case sportSkillScore:
        return MaterialPageRoute(
            builder: (_) => SportSkillScore(
                  sportId: arguments?['sportId'],
                  sportName: arguments?['sportName'],
                  imageLink: arguments?['imageLink'],
                ));
      case deleteAccount:
        return MaterialPageRoute(builder: (_) => DeleteAccount());
      case reportProfile:
        return MaterialPageRoute(
            builder: (_) => ReportProfile(
                  reportUserId: arguments?['reportUserId'],
                ));
      case compareTeam:
        return MaterialPageRoute(
            builder: (_) => CompareTeam(
                from: arguments?['from'],
                matchId: arguments?['matchId'],
                compareId: arguments?['compareId'],
                userName: arguments?['userTeamName'],
                compareUserName: arguments?['compareTeamName'],
                userTeamId: arguments?['userTeamId'],
                compareTeamId: arguments?['compareTeamId'],
                compareSelectedTeam: arguments?['compareSelectedTeam'],
                userSelectedTeam: arguments?['userSelectedTeam'],
                sportId: arguments?['sportName']));
      case levelScreen:
        return MaterialPageRoute(builder: (_) => const LevelScreen());
      case reportProfileDetail:
        return MaterialPageRoute(
            builder: (_) => ReportProfileDetail(
                  screenType: arguments?['screenType'],
                  userId: arguments?['userId'],
                ));
      case winnerChallenge:
        return MaterialPageRoute(
            builder: (_) => WinnerChallenge(
                userId: arguments?['userId'],
                groupChatId: arguments?['groupChatId']));
      case withDrawAmount:
        return MaterialPageRoute(
            builder: (_) => WithdrawalAmount(
                  verifyDetailData: arguments?['verifyDetailData'],
                ));
      case withDrawAmountDetails:
        return MaterialPageRoute(
            builder: (_) => WithdrawDetails(
                  screenType: arguments?['screenType'],
                  transactionData: arguments?['transactionData'],
                  accountDetails: arguments?['accountDetails'],
                ));
      case verifyPanCard:
        return MaterialPageRoute(
            builder: (_) => VerifyPancard(
                  isVerify: arguments?['isVerify'],
                ));
      case challengeChat:
        return MaterialPageRoute(
            builder: (_) => ChallengeChatScreen(
                  challengeJoinedUser: arguments?['challengeJoinedUser'],
                ));
      case challengeChatGroupDetails:
        return MaterialPageRoute(
            builder: (_) => ChallengeChatGroupDetailsView(
                  challengeJoinedUser: arguments?['challengeJoinedUser'],
                ));
        case discountPointsAwarded:
        return MaterialPageRoute(
            builder: (_) => DiscountPointsAwarded(
                   transactionData: arguments?['transactionData'],
                ));
      case paymentOffer:
        return MaterialPageRoute(builder: (_) => const PaymentOffer());
      case businessInquiry:
        return MaterialPageRoute(builder: (_) => const BusinessInquiryView());
      case suggestPeople:
        return MaterialPageRoute(builder: (_) => SuggestedPeopleView());
      case switchTeam:
        return MaterialPageRoute(builder: (_) => SwitchTeamView(upcomingMatchData: arguments?['upcomingMatchData'], contestId: arguments?['contestId'], currentTeamData: arguments?['currentTeamData']));
        case aadharVerifySucess:
        return MaterialPageRoute(builder: (_) => const AadharVerifySucess());
        case pendingProfile:
        return MaterialPageRoute(builder: (_) =>  ProfilePendingView());
      case cameraScreen:
        return MaterialPageRoute(builder: (_) =>  DocumentScannerScreen());
      case challengeCreateChat:
        return MaterialPageRoute(
            builder: (_) => ChallengeCreateChat(
                from: arguments?['from'], chatId: arguments?['chatId']));
      case challengeCreateGroup:
        return MaterialPageRoute(
            builder: (_) => ChallengeCreateGroup(
                  selectMemberIds: arguments?['selectMemberIds'],
                  selectMembers: arguments?['selectMembers'],
                  chatId: arguments?['chatId'],
                ));
      case cancelContest:
        return MaterialPageRoute(
            builder: (_) => MyCancelContestView(
                  mySubscribeContestModel:
                      arguments?['mySubscribeContestModel'],
                  count: arguments?['count'],
                ));
      case deepLinkTeamPreview:
          return MaterialPageRoute(
            builder: (_) => UserTeamPreview(teamId: arguments?['teamId']),
          );
          case digitalLockerWebView:
          return MaterialPageRoute(
            builder: (_) => DigitalLockerWebView(webUri: arguments?['webUri'], type: arguments?['type'],),
          );
          case deepLinkContestDetails:
          return MaterialPageRoute(
            builder: (_) => DeepLinkContestDetails(contestCode: arguments?['contestCode'], matchId: arguments?['matchId'], contestId: arguments?['contestId'],),
          );
      default:
        return MaterialPageRoute(builder: (_) => const LicenseVerify());
    }
  }
  static const String initialPage = "/";
  static const String splashPage = "/splashPage";
  static const String noInternet = "/noInternet";
  static const String licensePage = "/licensePage";
  static const String loginWidgetPage = "/login";
  static const String languagePage = "/language";
  static const String officialPartnerPage = "/officialPartner";
  static const String guruProfilePage = "/guruProfile";
  static const String megaContestDetailsWinnerPage =
      "/megaContestDetailsWinner";
  static const String supportChatScreenPage = "/supportChatScreen";
  static const String chatScreen = "/chatScreen";
  static const String myRewardsListPage = "/myRewardsList";
  static const String myProfilePage = "/myProfile";
  static const String myBalancePage = "/myBalance";
  static const String inviteFriendsPage = "/inviteFriends";
  static const String settingPage = "/setting";
  static const String helpSupportPage = "/helpSupport";
  static const String contestDetailPage = "/contestDetailView";
  static const String createTeamTabPage = "/createTeamTabView";
  static const String myMatchDetailsView2Page = "/myMatchDetailsView2";
  static const String myMatchDetailsView1Page = "/myMatchDetailsView1";
  static const String pastTicketViewPage = "/pastTicketView";
  static const String ticketDetailPage = "/ticketDetailPage";
  static const String linkWalletOtpPage = "/LinkWalletOtp";
  static const String linkWalletPage = "/linkWallet";
  static const String myBalanceSecondPage = "/myBalanceSecond";
  static const String myTransactionsPage = "/myTransactions";
  static const String managePaymentsPage = "/managePayments";
  static const String verifyBankDetailsPage = "/verifyBankDetails";
  static const String statementDetailsPage = "/statementDetails";
  static const String earnMorePage = "/earnMore";
  static const String permissionsSettingPage = "/permissionsSetting";
  static const String offDiscountDetailsPage = "/offDiscountDetails";
  static const String registerPage = "/registerView";
  static const String passwordResetPage = "/passwordResetView";
  static const String otpVerificationPage = "/otpVerificationView";
  static const String newPasswordViewPage = "/newPasswordView";
  static const String dashBoardViewPage = "/dashBoardView";
  static const String addCashViewPage = "/addCashView";
  static const String createContestViewPage = "/createContestView";
  static const String contestInviteCodeViewPage = "/contestInviteCodeView";
  static const String contestTabViewPage = "/contestTabView";
  static const String notificationViewPage = "/notificationView";
  static const String selectCaptainViewPage = "/selectCaptainView";
  static const String verifyDetails = "/verifyDetails";
  static const String lineUp = "/lineUp";
  static const String selectTeam = "/selectTeam";
  static const String addNumber = "/addNumber";
  static const String entryPaid = "/entryPaid";
  static const String playerInfo = "/playerInfo";
  static const String generateQuery = "/generateQuery";
  static const String userCareerStats = "/userCareerStats";
  static const String skillScore = "/skillScore";
  static const String sportSkillScore = "/sportSkillScore";
  static const String addBackup = "/addBackup";
  static const String webView = "/webView";
  static const String winnerProfile = "/winnerProfile";
  static const String deleteAccount = "/deleteAccount";
  static const String recentCommonMatches = "/recentCommonMatches";
  static const String reportProfile = "/reportProfile";
  static const String reportProfileDetail = "/reportProfileDetail";
  static const String compareTeam = "/compareTeam";
  static const String privateContestShare = "/privateContestShare";
  static const String levelScreen = "/levelScreen";
  static const String transactionDepositDetails = "/transactionDepositDetails";
  static const String winnerChallenge = "/winnerChallenge";
  static const String cancelContest = "/cancelContest";
  static const String withDrawAmount = "/withDrawAmount";
  static const String withDrawAmountDetails = "/withDrawAmountDetails";
  static const String verifyPanCard = "/verifyPanCard";
  static const String challengeChat = "/challengeChat";
  static const String paymentOffer = "/paymentOffer";
  static const String suggestPeople = "/suggestPeople";
  static const String challengeCreateChat = "/challengeCreateChat";
  static const String challengeCreateGroup = "/challengeCreateGroup";
  static const String challengeChatGroupDetails = "/challengeChatGroupDetails";
  static const String businessInquiry = "/businessInquiry";
  static const String setTeamName = "/setTeamName";
  static const String switchTeam = "/switchTeam";
  static const String deepLinkTeamPreview = "/deepLinkTeamPreview";
  static const String deepLinkContestDetails = "/deepLinkContestDetails";
  static const String digitalLockerWebView = "/digitalLockerWebView";
  static const String aadharVerifySucess = "/aadharVerifySucess";
  static const String discountPointsAwarded = "/discountPointsAwarded";
  static const String pendingProfile = "/pendingProfile";
  static const String cameraScreen = "/cameraScreen";

  //7903838056
}
