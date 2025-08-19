import 'package:fluttertoast/fluttertoast.dart';
import 'package:karobarkart/utils/utils.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../screens/auction_module/model/one_auction_model.dart';

int maxTryToConnect = 3;
int currentTryToConnect = 0;

class SocketService {
  IO.Socket? socket;

  static final SocketService _instance = SocketService.internal();

  SocketService.internal();

  factory SocketService() {
    return _instance;
  }

  static SocketService getInstance() {
    return _instance;
  }

  @pragma('vm:entry-point')
  Future socketConnect({bool isRequiredToConnect = false, bool fromLocationEvent = false, Function()? callBack}) async {
    socket = IO.io(ApiConfig.baseUrl, IO.OptionBuilder().setTransports(['websocket']).disableAutoConnect().enableReconnection().disableForceNew().build());
    socket?.connect();
    socket?.onConnect((_) {
      print("Socket Connected : <><><><><><><><>");
      currentTryToConnect = 1;
      kHomeController.isSocketConnected.value = true;
      if (callBack != null) {
        callBack();
      }
    });
    socket?.onDisconnect((_) {
      print("Socket Disconnected : <><><><><><><><>");
      Future.delayed(const Duration(seconds: 2), () {
        socketConnect();
      });
      kHomeController.isSocketConnected.value = false;
    });
    socket?.onConnectError((err) => showLog(err));
    socket?.onError((err) {
      return showLog(err);
    });
  }

  @pragma('vm:entry-point')
  disconnect() {
    socket?.clearListeners();
    socket?.close();
    socket?.destroy();
    socket?.disconnect();
  }

  /// send data to socket.
  @pragma('vm:entry-point')
  sendDataToSocket({required String event, required String data}) {
    if (getIsLogin()) {
      showLog("event---> $event \ndata---> $data");

      if (socket != null && socket!.connected == true) {
        socket!.emit(event, data);
      }
    }
  }

  /// Common socket event listener.
  @pragma('vm:entry-point')
  socketEventListener(String eventName, {Function? callBack}) async {
    showLog("texttexttexttexttexttexttexttexttexttexttexttext:::::");
    try {
      socket?.on(eventName, (data) {
        showLog("event name :::: $eventName  :::: $data");
        if (eventName == "error") {}

        if (eventName == "newHighestBid") {
          abc(data);
        }
      });
    } catch (e) {
      e.toString();
    }
  }
}

abc(data) {
  // showLog("data data ${data}");
  kAuctionController.oneActionVehicleModel.value = OneAuctionModel.fromJson({
    "success": true,
    "message": "Auction fetched successfully",
    "data": {
      "_id": kAuctionController.oneActionVehicleModel.value.data?.Id,
      "vehicleId": {
        "_id": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.Id,
        "brandId": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.brandId?.toJson(),
        "modelName": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelName?.toJson(),
        "modelYear": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelYear,
        "modelCoverImage": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelCoverImage,
        "modelMultiImages": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelMultiImages?.map((e) => e?.toJson()).toList(),
        "modelLocation": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelLocation,
        "description": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.description,
        "mileage": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.mileage,
        "fuelType": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.fuelType,
        "loadingCapacity": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.loadingCapacity,
        "seatingCapacity": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.seatingCapacity,
        "insurance": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.insurance,
        "kmsDriven": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.kmsDriven,
        "category": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.category,
        "fitness": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.fitness,
        "createdBy": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.createdBy,
        "updatedBy": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.updatedBy,
        "isActive": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.isActive,
        "sellStatus": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.sellStatus,
        "createdAt": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.createdAt,
        "updatedAt": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.updatedAt,
        "__v": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.V,
        "modelPrice": kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelPrice,
      },
      "startTime": kAuctionController.oneActionVehicleModel.value.data?.startTime,
      "endTime": kAuctionController.oneActionVehicleModel.value.data?.endTime,
      "startingBid": kAuctionController.oneActionVehicleModel.value.data?.startingBid,
      "auctionStatus": kAuctionController.oneActionVehicleModel.value.data?.auctionStatus,
      "createdBy": kAuctionController.oneActionVehicleModel.value.data?.createdBy,
      "isActive": kAuctionController.oneActionVehicleModel.value.data?.isActive,
      "createdAt": kAuctionController.oneActionVehicleModel.value.data?.createdAt,
      "updatedAt": kAuctionController.oneActionVehicleModel.value.data?.updatedAt,
      "__v": kAuctionController.oneActionVehicleModel.value.data?.V,
      "currentBid": int.tryParse(data['currentBid'].toString() ?? '0'),
      "highestBidder": data['highestBidder'],
      "totalBids": int.tryParse(data['totalBids'].toString() ?? "0"),
      "sortedBids": data['sortedBids'],
    }
  });

  kAuctionController.initialAmount.value = int.tryParse(data['currentBid'].toString() ?? '0') ?? 0;
  kAuctionController.showAnimation.value = true;
  Fluttertoast.showToast(
      msg:
          "New bid by '${transformString(kAuctionController.oneActionVehicleModel.value.data?.highestBidder?.userName ?? '')}' from ${kAuctionController.oneActionVehicleModel.value.data?.vehicleId?.modelLocation ?? ''}   \n₹ ${formatNumber(kAuctionController.oneActionVehicleModel.value.data?.currentBid ?? 0)}",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 1,
      webShowClose: true,
      backgroundColor: const Color(0xffFFF1E9),
      textColor: Colors.black,
      fontSize: 14.0);

  Future.delayed(const Duration(seconds: 3), () {
    kAuctionController.showAnimation.value = false;
  });
}
/*

"data": {
      "currentBid": data['currentBid'],
      "highestBidder": data['highestBidder'],
      "totalBids": data['totalBids'],
      "sortedBids": data['sortedBids']
    }

 */
