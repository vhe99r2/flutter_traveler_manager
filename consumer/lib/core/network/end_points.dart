class EndPoints {
  static const getConversation = "chat/get-conversations";

  static propertyDetailsById({required int id}) =>
      'property/get-property-by-id/$id';

  static const regenrateToken = '/user/regenerate-token';

  //TMO-Site
  static getTmoSiteById(int id) => '/user/tmo-site/$id';

  static String getFavourites = '/user/tmo/favourite';
  static String getVisited = '/user/tmo/visited-list';
  static String getSavePhoto = '/user/tmo/fetch-saved-photo';
  static String addTravelerConnection="/user/connect-user/request";
  static String getTravelerConnections="/user/user-connections";
  static String getOrganizationConnections="/user/organization-connections";
  static String searchOrganizations="/user/organizations";
  static String purchaseHistory= "/user/purchase-history";
  static String logout= "/common/signout";
  static String deleteProfile= "/common/profile";
  static String  generatePaymentIntent({required int siteId})=>'/user/organizations/$siteId/generate-payment-intent';
  static String  checkPaymentStatus({required int siteId})=>'/user/organizations/$siteId/purchase-history';
  static String  getAvailablePurchaseOptions({required int siteId,required int adult ,required int children})=>'/user/organizations/$siteId/fetchAvailablePurchaseOptions';
  static String  getAvailableSiteOptions({required int siteId})=>'/user/organizations/$siteId/availableSiteOptions';
  static String  verifyReceipt="/in-app-purchase/verify";
  static String  verifyReceiptAndroid="/google-in-app-purchase/verify";
  static String profileSummary="/user/profile-summary";
  static String updateProfileSummary="/user/update-profile-summary";
  static String deleteProfileSummary="/user/remove-profile-summary";
  static String langauge_translation="/language/translation";
  static String defaultLocation="/common/default-location";
  static String smsNotification ="/common/sms-notification";
  static String getEncriptedSite="/common/encoded-site-id";

}


