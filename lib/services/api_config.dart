class ApiConfig {
  // static const String baseUrl = "http://16.171.255.97:5000/api";
  static const String baseUrl = "https://api.karobaarkart.com";
  static const String login = "$baseUrl/api/user/login";
  static const String otpVerification = "$baseUrl/api/user/verification";
  static const String register = "$baseUrl/api/user/register";
  static const String updateProfile = "$baseUrl/api/user/update-profile";
  static const String allVehicleBrand = "$baseUrl/admin/all-brands";
  static const String getAllUserData = "$baseUrl/user/get-one-user?userId=";
  static const String getAllWishListVehicle = "$baseUrl/vehicle/all-wishlist";
  static const String retrieveVehicles = "$baseUrl/vehicle/retrive-vehicles";
  static const String scrapingAPi = "$baseUrl/scraping/scraped-vehicles";
  static const String searchBudgetVehicle =
      "$baseUrl/search/filter-price-range";
  static const String searchBrandVehicle = "$baseUrl/search/filter-brand";
  static const String dependentFilter = "$baseUrl/search/dependent-filter";
  static const String addAndSellVehicles = "$baseUrl/vehicle/add-vehicle";
  static const String removeWishListVehicle =
      "$baseUrl/vehicle/remove-wishlist";
  static const String addWishlistWishListVehicle =
      "$baseUrl/vehicle/add-wishlist";
  static const String addVehicleInquiry = "$baseUrl/vehicle/add-inquiry";
  static const String allVehicleInquiry = "$baseUrl/vehicle/all-inquires";
  static const String allVehicleNameByBrand =
      "$baseUrl/vehicle/models-related-brands?brandId=";
  static const String allListedVehicles =
      "$baseUrl/vehicle/all-vehicle-listing";
  static const String priceLowAndHigh = "$baseUrl/vehicle/sort-by-price";
  static const String allAuction = "$baseUrl/auction/all-auctions";
  static const String oneAuction = "$baseUrl/auction/one-auction?auctionId=";
  static const String placeABid = "$baseUrl/auction/place-bid?auctionId=";
  static const String bidHistory = "$baseUrl/auction/user-based-bids";
  static const String orderCreation = "$baseUrl/auction/auctions-entry-Payment";
  static const String paymentVerify =
      "$baseUrl/auction/auctions-entry-Payment-verify";

  static const String methodPOST = "post";
  static const String methodGET = "get";
  static const String methodPUT = "put";
  static const String methodDELETE = "delete";
  static const String error = "Error";
  static const String success = "Success";
  static const String message = "Message";
  static const String loginPref = "loginPref";
  static const String warning = "Warning";
}
