class ApiConstant {
 // static const String mainUrl = "http://192.168.0.129:4000";

  static const String banner = "/banner/upcoming";
  static const String loginApi = "/user/login";
  static const String loginApiGoogle = "/user/google";
  static const String loginApiApple = "/user/apple";
  static const String loginApiFacebook = "/user/facebook";
  static const String forgotPass = "/user/forgot_password";
  static const String userProfile = "/user/details/";
  static const String uploadProfilePhoto = "/user/uploadProfilePhoto/";
  static const String updateUserDetails = "/user/updateprofile/";
  static const String userStats = "/user/user_career/";
  static const String userSkillScore = "/user/skill_score/";
  static const String uploadAadhaarCardImage = "/user/aadhar_image_upload";
  static const String uploadBankDetails = "/user/bankAcVerify";
  static const String getBankDetailsThroughIFSC = "/user/fetchDataUsingIFSC/";
  static const String verificationStatus = "/user/verification_data";
  static const String verificationOptions = "/metadata/get/kyc_options";
  static const String userLevel = "/user/user_level";
  static const String getAadhaarOtp = "/user/get_aadhar_otp/";
  static const String submitAadhaarOtp = "/user/submit_aadhar_otp/";
  static const String uploadPanCardDetails = "/user/verify_pan";
  static const String sendEmailOtp = "/user/send_email_otp";
  static const String verifyEmailOtp = "/user/verify_email_otp";
  static const String getDigitalLockerWebView = "/kyc/authorize";
  static const String getDigitalLockerVerify = "/kyc/dg_locker_token?code=";
  static const String manualKycDocs = "/user/manual_kyc_docs";

  static const String registerApi = "/user/register";
  static const String otpVerify = "/user/verifyOtp";
  static const String generateOtp = "/user/get_mobile_otp/";
  static const String newPassReset = "/user/reset_password";
  static const String deleteRequest = "/user/deleteRequest";
  static const String userChallengeNotify = "/user/challenge_notify/";
  static const String notifyGroupChallengeContest ="/user/challenge_group_notify/";
  static const String userSetting ="/user/settings/";

  //login with number only
  static const String sendMobileOtp ="/user/get_mobile_otp/";
  static const String teamNameExist ="/user/teamname_exist/";
  static const String teamNameSet ="/user/set_team_name/";

  /*Match*/
  static const String upcomingMatch = "/matches/upcoming/";
  static const String joinedUpcomingMatch = "/matches/user_joined/";
  static const String featuredUpcomingMatch = "/matches/featured";
  static const String getMatchDetailsById = "/matches/admin/";

  /*Player*/
  static const String playerStats = "/team/player_stat/";
  static const String teamPlayerStats = "/team/user_player_stat/";

  /*Team*/
  static const String playerList = "/team/current_squads/";
  static const String createTeam = "/team/user_team/";
  static const String getTeamByMatchId = "/team/user_team/";
  static const String getTeamByTeamId = "/team/user_team_by_id/";
  static const String updateTeamByTeamId = "/team/update_user_team/";
  static const String getGuruTeam = "/team/guru_teams/";
  static const String getTeamDetailsById = "/team/team_details/";

  /*Contest*/
  static const String contestList = "/contest/list_by_match/";
  static const String contestById = "/contest/";
  static const String joinContest = "/contest/join_contest/";
  static const String joinedContestList = "/contest/user_contests_subscribed/";
  static const String privateContestPrizePool = "/contest/private/prizepool";
  static const String createPrivateContest = "/contest/private/create";
  static const String privateContestList = "/contest/private_contest/";
  static const String switchTeamInContest = "/contest/user_team/switch_team?";
  static const String calculateContestDiscount = "/contest/joining_fee_breakup/";

  /*ScoreBoard*/
  static const String leaderboard = "/scoreboard/leaderboard/";
  static const String scoreBoard = "/scoreboard/players_score/";
  static const String teamPdf = "/wallet/leaderBoard/pdf_list/";

  //payment
  static const String walletCreateOrder = "/wallet/create_order";
  static const String walletPayment = "/wallet/payment";
  static const String walletFailedPayment = "/wallet/failed_payment_order_data";
  static const String walletPaymentEntry = "/wallet/payment_entry";
  static const String walletBalance = "/wallet/virtual_balance";
  static const String withdrawAmount = "/wallet/withdraw_amount";
  static const String paymentMode = "/metadata/meta/payment_mode_app";
  static const String walletAmountTaxation = "/wallet/taxation_breakup?amount=";
  static const String withdrawAmountTaxation = "/wallet/withdraw_taxation_breakup?amount=";

  //reward
  static const String legendCoinHistory = "/wallet/user_legendcoin_history";
  static const String allRewards = "/reward/all_reward";
  static const String claimRewards = "/reward/claim_reward";
  static const String myRewards = "/reward/my_reward";

  //transaction
  static const String depositTransaction = "/wallet/user_deposit_histroy";
  static const String contestTransaction = "/wallet/user_contest_history";
  static const String withdrawTransaction = "/wallet/user_withdraw_history";
  static const String pdfDownload = "/wallet/transaction_history/user_pdf";
  static const String depositInvoiceDowanload = "/wallet/deposit_transaction_pdf/";
  static const String withdrawalInvoiceDowanload = "/wallet/withdrawl_transaction_pdf/";
  static const String transactionStatementType = "/metadata/view/statement_list";

  //score
  static const String liveScore = "/score/all_live";
  static const String matchLiveScore = "/score/live_overs/";

  //support
  static const String tickets = "/tickets";
  static const String ticketsWithId = "/tickets/";
  static const String ticketCommentsWithId = "/comments";
  static const String getUserAllTicket = "/tickets/user/";
  static const String reopenTicket = "/tickets/re_open_ticket";
  static const String supportRating = "/tickets/support_rating";

  static const String faqsSupport = "/tickets/faqs";

  //referal code
  static const String referalCode = "/user/user_referal";
  static const String referalDetails = "/user/referalDetails";

  //winner
  static const String winner = "/matches/match_winners";
  static const String winnerMatchDetails = "/matches/contest_match_winners/";
  static const String compareCareerDetailsWithUser = "/user/compareCareerDetails/";
  static const String compareMaxTeam = "/team/compare_max_teams/";
  static const String compareParticularTeam = "/team/compare_particular_teams/";

  //vpn
  static const String vpnDetect = "/user/verify_vpn/";
  static const String verifyLicense = "/user/verify_license/";
  static const String dynamicUrls = "/user/dynamicUrl";
  static const String sportView = "/metadata/sportsList/views";

  //notify
  static const String notificationApi = "/user/notification/";
  static const String notificationListApi = "/user/notifications";
  static const String notificationRead = "/user/notification_opened/";
  static const String saveNotification = "/user/save_match_for_notification";

  //Report User
  static const String reportUser ="/report/report_user";

  //challenge
  static const String challengeSuggestUser ="/challenge/suggested_users";
  static const String challengeJoinedUser ="/challenge/joined_users";
  static const String sendChallengeRequest ="/challenge/send_request/";
  static const String makeAGroupAdmin ="/challenge/make_group_admin/";
  static const String removeUserFromTheGroup ="/challenge/remove_group_member/";
  static const String acceptChallengeRequest ="/challenge/accept_request/";
  static const String acceptChallengeGroupRequest ="/challenge/accept_group_request/";
  static const String userChatDetails ="/challenge/user_chat_details/";
  static const String searchUser ="/challenge/search_users/";
  static const String ignoreRequest ="/challenge/ignore_request/";
  static const String uploadContact ="/challenge/users_in_contact/";
  static const String exitChat ="/challenge/exit_chat/";
  static const String createGroupChat ="/challenge/create_group";
  static const String addGroupMember ="/challenge/add_group_member/";
  static const String editChallengeChatGroupInfo ="/challenge/edit_group/";
  static const String muteUnMuteChat ="/challenge/mute_unmute/";
  static const String blockChallengeChatUser ="/challenge/block_user/";
  static const String unBlockChallengeChatUser ="/challenge/unblock_user/";
  static const String onlyAdminCanSendMessage ="/challenge/only_admin_can/";
  static const String challengeReadMessage ="/challenge/chat_read_by/";

  /*Socket keyWord*/
  static const String challengeChatDetailsSocket ="chatDetails";
  static const String challengeChatListSocket ="chatList";
  static const String leaderBoardScoreSocket ="updateleaderboard";
  static const String supportChatAddCommentSocket ="addComment";
  static const String liveScoreSocket ="liveScore";
  static const String liveMatchSocket ="liveMatch";
  static const String updateScoreBoardSocket ="updateScoreboard";
  static const String updateSubscribeContestSocket ="updateSubscribeContest";
  static const String updateUserTeamsSocket ="updateUserTeams";

  /*Business Inquiry*/
  static const String createBusinessInquiry ="/enquiry/create";

  /*DeepLink urls*/
  static const String teamShareDeepLink = "https://mylegend11.com/team/";
  static const String privateContestShareDeepLink = "https://mylegend11.com/contest/";
  static const String profileShareDeepLink = "https://mylegend11.com/profile/";
  static const String referShareDeepLink = "https://mylegend11.com/refer/";

  /*Status code constant*/
  static const int sucess1 = 200;
  static const int sucess2 = 201;
  static const int validation = 404;
  static const int duplicate = 409;
}
