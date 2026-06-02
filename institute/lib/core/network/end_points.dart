class EndPoints {
  static const getConversation = "chat/get-conversations";

  static propertyDetailsById({required int id}) =>
      'property/get-property-by-id/$id';

  // Create Collection
  static const createCollection = '/organization/collection';
  static const createChildCollection = '/organization/child-collection';
  static updatCollection({required int updateId}) =>
      '/organization/$updateId/collection';
  static const updatChildCollection = '/organization/child-collection';
  static collectionUpdatePhotos({required int updateId}) =>
      '/organization/collection/$updateId/add-photos';

  // Delete Set-of-Items Photo
  static deleteSetOfItemsPhoto({required int collectionId, required int photoId}) =>
      '/organization/collectionitem/$collectionId/delete-photo/$photoId';

// Collection-Barcode
  static const getBarcodeCollection = "/organization/collection/barcode";
// get audio
  static const fetchOrgAudio = "/organization/fetch-org-audio";
  static updateAudioName({required int updateId}) =>
      '/organization/audio/$updateId';
  // Collection-Source
  static const getSourceCollection = "/organization/sources";
  static const createSourceCollection = "/organization/source";
  static updateSourceCollection({required int updateId}) =>
      '/organization/source/$updateId';
  static deleteSourceCollection({required int deleteId}) =>
      '/organization/source/$deleteId';

  // Collection-Source-Contact-Type
  static const getSourceContactTypeCollection = "/organization/contactType";
  static const createSourceContactTypeCollection = "/organization/contactType";
  static updateSourceContactTypeCollection({required int updateId}) =>
      '/organization/contactType/$updateId';
  static deleteSourceContactTypeCollection({required int deleteId}) =>
      '/organization/contactType/$deleteId';

  // Collection-Source-Entity-Type
  static const getSourceEntityTypeCollection = "/organization/entityType";
  static const createSourceEntityTypeCollection = "/organization/entityType";
  static updateSourceEntityTypeCollection({required int updateId}) =>
      '/organization/entityType/$updateId';
  static deleteSourceEntityTypeCollection({required int deleteId}) =>
      '/organization/entityType/$deleteId';

  // Collection-Owner
  static const getOwnerCollection = "/organization/owner";
  static const createOwnerCollection = "/organization/owner";
  static updateOwnerCollection({required int updateId}) =>
      '/organization/$updateId/owner';
  static deleteOwnerCollection({required int deleteId}) =>
      '/organization/$deleteId/owner';

  // Collection-acquisition
  static const getAcquisitionCollection = "/organization/acquisition";
  static const createAcquisitionCollection = "/organization/acquisition";
  static updateAcquisitionCollection({required int updateId}) =>
      '/organization/acquisition/$updateId';
  static deleteAcquisitionCollection({required int deleteId}) =>
      '/organization/acquisition/$deleteId';

  // Collection-Category
  static const getCategoryCollection = "/organization/collection-category";
  static const createCategoryCollection = "/organization/collection-category";
  static updateCategoryCollection({required int updateId}) =>
      '/organization/$updateId/collection-category';
  static deleteCategoryCollection({required int deleteId}) =>
      '/organization/$deleteId/collection-category';

  // Collection-SubCollection
  static const getSubCollectionCollection = "/organization/subcollection";
  static const createSubCollectionCollection = "/organization/subcollection";
  static updateSubCollectionCollection({required int updateId}) =>
      '/organization/$updateId/subcollection';
  static deleteSubCollectionCollection({required int deleteId}) =>
      '/organization/$deleteId/subcollection';

  // Collection-Condition
  static const getConditionCollection = "/organization/condition";
  static const createConditionCollection = "/organization/condition";
  static updateConditionCollection({required int updateId}) =>
      '/organization/$updateId/condition';
  static deleteConditionCollection({required int deleteId}) =>
      '/organization/$deleteId/condition';

  // Collection-Location
  static const getLocationCollection = "/organization/location";
  static const createLocationCollection = "/organization/location";
  static updateLocationCollection({required int updateId}) =>
      '/organization/$updateId/location';
  static deleteLocationCollection({required int deleteId}) =>
      '/organization/$deleteId/location';

  // Collection-Move-item
  static const getMoveItem = "/organization/item-status";
  static const AddMoveItem = "/organization/item-status";
  static  editMoveItem(int updateId) => "/organization/item-status/$updateId";
  static const getMoveHistory = "/organization/collection-history";

  //Activity
  static const getActivity = '/organization/organization-collection-history';
  static  const getActivityHistoryDetail = '/organization/activity-details';

  // Organization-permissionSet
  static const getOrganizationPermission = "/permission-set";
  static const createOrganizationPermission = "/permission-set";
  static const getOrganizationPermissionAdminModules =
      "/organization/admin-modules";

  static updateOrganizationPermission({required int updateId}) =>
      '/permission-set/$updateId';
  static deleteOrganizationPermission({required int deleteId}) =>
      '/permission-set/$deleteId';

  // Organization-user
  static const getOrganizationUser = "/organization/staff";
  static const createOrganizationUser = "/organization/staff-create";
  // static const UpdateOrganizationUser = '/organization/staff-create/$updateId';
  static UpdateOrganizationUser({required int updateId}) =>
      '/organization/staff-create/$updateId';
  static GetOrganizationUserDetail({required int updateId}) =>
      '/organization/staff/$updateId';
  static const getOrganizationUserAdminModules = "/organization/admin-modules";

  static updateOrganizationUser({required int updateId}) =>
      '/organization/user/$updateId';

  static resendOrgUserEmail({required int staffId})=>'/organization/resend-invite-mail/$staffId';
  static deleteOrganizationUser({required int deleteId}) =>
      '/organization/$deleteId/user';

  // Organization-role
  static const getOrganizationRole = "/organization/admin-role";
  static const createOrganizationRole = "/organization/user-role";
  static updateOrganizationRole({required int updateId}) =>
      '/organization/user-role/$updateId';
  static deleteOrganizationRole({required int deleteId}) =>
      '/organization/$deleteId/user-role';

  // Organization-settings
  static const createNewUserEmailBody = "/organization/newUserEmail";
  static const uploadHomeImageLogo="/organization/logo-home";
  static const deleteNewUserEmailBody="/organization/newUserEmail";
  static const removeHomeImageLogo="/organization/remove-image";
  static const createOrgDescription= '/organization/description';
  static const updateCityCountryOrg= '/organization/update-organization-details';


  // Organization-PlanAndUsage
  static const getOrganizationPlanAndUsage = "/organization/user-plans";
  static const createOrganizationPlanAndUsage = "/organization/PlanAndUsage";
  static const detailOrganizationPlanAndUsage = '/organization/plans';
  static const getOrganizationDataUsageDetail = '/organization/data-usage';
  static updateOrganizationPlanAndUsage({required int updateId}) =>
      '/organization/PlanAndUsage/$updateId';
  static deleteOrganizationPlanAndUsage({required int deleteId}) =>
      '/organization/$deleteId/role';

  // Collection-Licenses
  static const getLicenses = "/licenses/user-licences";
  static const createLicenses = "/licenses/user-licences";
  static deleteLicenses({required int deleteId}) =>
      '/licenses/user-licences/$deleteId';
  static const getLicensesSubscriptionList = "/licenses/subscription-list";

  // TMO-Site-Create
  static const createTmoSite = "/organization/tmo-sites";
  static updateTmoSiteById(int id) => '/organization/tmo-site/$id';
  static const createDuplicateTmoSite = "/organization/tmo-site-duplicate";

  // TMO-Site-Images
  static const getImagesTmoSite = "/organization/collection/images";
  static const getVideosTmoSite  = "/organization/collection/videos";
  static const getObjectsTmoSite = "/organization/collection/objects";
  static const getGenerateImageTmoSite = "/organization/generate-image";
  static const getGenerateImageVideoTmoSite =
      "/organization/convert-image-to-video";

  // TMO-Site-Voice
  static const getVoiceTmoSite = "/organization/voices";
  static const uploadAudioTmoSite = "/organization/tmo-site/upload-audio";

  // TMO-Site-Convert-text
  static const generateAudioConvertTextVoiceTmoSite =
      "/organization/convert-text";

  static const regenrateToken = '/organization/regenerate-token';

  //TMO-Site
  static getTmoSiteById(int id) => '/organization/tmo-site/$id';
  static deleteTmoSitePhoto(int id) => '/organization/tmo-site/photo/$id';

  static const specificUser = "/organization/user/search";
  static const checkSiteNameAvailable = "/organization/site/check";

  // Languages
  static const languages = "/language";
  static const siteVisitor="/organization/site-vistors";
  static const regionLevel="/region-level";
  static String logout= "/common/signout";
  static String deleteProfile= "/common/profile";
  static String langauge_translation="/language/translation";
  static String  verifyReceipt="/in-app-purchase/verify-subscription";
  static String  licensesVerifyReceipt="/in-app-purchase/verify-license";
  static String subscriptionPlansPurchase="/storage-subscription-plans/payment-intent";
  static String licensePaymentIntent="/licenses/payment-intent";
  static String purchaseHistory= "/storage-subscription-plans/subscription-history";
}
