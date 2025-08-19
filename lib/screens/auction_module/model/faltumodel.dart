class ApiResponse {
  final bool success;
  final String message;
  final Data? data;

  ApiResponse({required this.success, required this.message, this.data});

  // Factory constructor to create an instance from JSON
  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }
}

class Data {
  final String id;
  final String useAuctionOrderId;
  final String userId;
  final String auctionId;
  final String updatedAt;

  Data({
    required this.id,
    required this.useAuctionOrderId,
    required this.userId,
    required this.auctionId,
    required this.updatedAt,
  });

  // Factory constructor to create an instance from JSON
  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['_id'],
      useAuctionOrderId: json['useauctionorder_id'],
      userId: json['user_id'],
      auctionId: json['auctionId'],
      updatedAt: json['updatedAt'],
    );
  }
}
