class Urls {
  static const String baseUrl = "https://doctor-server-ashen.vercel.app/user/";
  static const String labBaseUrl = "https://lab-server-eta.vercel.app/";

  /* --------AUTH-------- */
  static const String sendOtp = "${baseUrl}send-otp";
  static const String verifyOtp = "${baseUrl}verify-otp";

  /* -------- Wallet -------- */
  static const String getWallet = "${baseUrl}get-wallet-history";

  /* --------AUTH-------- */
  static const String login = "${baseUrl}login";
  static const String register = "${baseUrl}register";
  static const String resendOtp = "${baseUrl}resend-otp";
  static const String setNewPassword = "${baseUrl}set-password";
  static const String getRoles = "${baseUrl}get-roles";
  static const String getCompany = "${baseUrl}get-companies";

  /* --------HOME-------- */
  static const String getHomeData = "${baseUrl}get-home-page?";

  /* --------Doctor-------- */
  static const String getDoctorList = "${baseUrl}get-doctors";
  static const String getDoctorCategories = "${baseUrl}get-categories";
  static const String getDoctorBanners = "${baseUrl}get-banners";
  static const String getDoctorDetails = "${baseUrl}get-doctor-details?id=";
  static const String getDoctoReviews = "${baseUrl}get-reviews";
  static const String getDoctorAppointment = "${baseUrl}get-doctor-appointments";
  static const String getDoctorslot = "${baseUrl}get-slots";
  static const String doctorBookSlot = "${baseUrl}book-slot";
  static const String rescheduleDoctorAppoinment = '${baseUrl}reschedule-appointment';

  /* EARN */
  static const String getEarnData = "${baseUrl}get-earnings";

  /* COUPON */
  static const String getCouponData = "${baseUrl}get-coupon";
  static const String addCoupon = "${baseUrl}add-coupon";
  static const String updateCoupon = "${baseUrl}update-coupon";
  static const String deleteCoupon = "${baseUrl}delete-coupon?couponId=";

  /* SESSION */
  static const String getSessionData = "${baseUrl}get-sessions?";
  static const String addLiveSession = "${baseUrl}add-live-session";
  static const String joinSession = "${baseUrl}join-session?sessionId=";
  static const String endSession = "${baseUrl}end-session?sessionId=";

  /* REVIEW */
  static const String getReviewData = "${baseUrl}get-review?";

  /* LAB */
  static const String getAllLabsUrl = "${labBaseUrl}user/listLabs?";
  static const String getLabDetailsUrl = "${labBaseUrl}user/lab-details/";
  static const String getAvailableSlotUrl = "${labBaseUrl}user/getAvailableSlots?labId=";
  static const String getAddressUrl = '${labBaseUrl}user/shipping-addresses';
  static const String addAddressUrl = '${labBaseUrl}user/shipping-address';
  static const String updateAddressUrl = '${labBaseUrl}user/shipping-address/';
  static const String deleteAddressUrl = '${labBaseUrl}user/shipping-address/';
  static const String createBookingUrl = '${labBaseUrl}user/createBooking';
  static const String getLabBannersUrl = '${labBaseUrl}user/get-banners';
  static const String getLabReviewsUrl = '${labBaseUrl}user/get-reviews?labId=';
  static const String labCancelAppoinment = '${labBaseUrl}user/cancel-appointment';

  /* PACKAGES */
  static const String getPackagesUrl = '${labBaseUrl}user/getPackages';
  static const String getPackageDetailsUrl = '${labBaseUrl}user/package-details/';

  /* APPOINTMENTS */
  static const String getAppointmentsUrl = '${baseUrl}get-appointments?status=';
  static const String joinZoomMeetingUrl = '${baseUrl}join-meeting';
  static const String medicineCancelAppoinment = '${baseUrl}cancel-appointment';
  /* PROFILE */
  static const String updateProfileData = "${baseUrl}update-profile";
  static const String getProfileData = "${baseUrl}get-profile";
  static const String submitLabReview = '${labBaseUrl}user/add-review';
  static const String submitMedicineReview = '${baseUrl}add-review';
  static const String rescheduleLabAppoinment = '${labBaseUrl}user/reschedule-appointment';
}
