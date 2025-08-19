// class AllVehicalDataModelDataModelMultiImages {

//   String? Id;
//   String? img;

//   AllVehicalDataModelDataModelMultiImages({
//     this.Id,
//     this.img,
//   });
//   AllVehicalDataModelDataModelMultiImages.fromJson(Map<String, dynamic> json) {
//     Id = json['_id']?.toString();
//     img = json['img']?.toString();
//   }
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['_id'] = Id;
//     data['img'] = img;
//     return data;
//   }
// }

// class AllVehicalDataModelDataModelName {

//   String? Id;
//   String? modelName;

//   AllVehicalDataModelDataModelName({
//     this.Id,
//     this.modelName,
//   });
//   AllVehicalDataModelDataModelName.fromJson(Map<String, dynamic> json) {
//     Id = json['_id']?.toString();
//     modelName = json['modelName']?.toString();
//   }
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['_id'] = Id;
//     data['modelName'] = modelName;
//     return data;
//   }
// }

// class AllVehicalDataModelDataBrandId {

//   String? Id;
//   String? brandName;
//   bool? isActive;
//   String? createdAt;
//   String? updatedAt;
//   int? V;

//   AllVehicalDataModelDataBrandId({
//     this.Id,
//     this.brandName,
//     this.isActive,
//     this.createdAt,
//     this.updatedAt,
//     this.V,
//   });
//   AllVehicalDataModelDataBrandId.fromJson(Map<String, dynamic> json) {
//     Id = json['_id']?.toString();
//     brandName = json['brandName']?.toString();
//     isActive = json['isActive'];
//     createdAt = json['createdAt']?.toString();
//     updatedAt = json['updatedAt']?.toString();
//     V = json['__v']?.toInt();
//   }
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['_id'] = Id;
//     data['brandName'] = brandName;
//     data['isActive'] = isActive;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = V;
//     return data;
//   }
// }

// class AllVehicalDataModelData {

//   String? Id;
//   AllVehicalDataModelDataBrandId? brandId;
//   AllVehicalDataModelDataModelName? modelName;
//   int? modelYear;
//   String? modelCoverImage;
//   List<AllVehicalDataModelDataModelMultiImages?>? modelMultiImages;
//   String? modelLocation;
//   String? bodyType;
//   String? description;
//   int? mileage;
//   String? fuelType;
//   String? loadingCapacity;
//   int? seatingCapacity;
//   bool? insurance;
//   int? kmsDriven;
//   String? category;
//   String? tyreCondition;
//   bool? fitness;
//   String? createdBy;
//   String? updatedBy;
//   bool? isActive;
//   String? sellStatus;
//   String? createdAt;
//   String? updatedAt;
//   int? V;
//   int? modelPrice;
//   bool? wishlist;

//   AllVehicalDataModelData({
//     this.Id,
//     this.brandId,
//     this.modelName,
//     this.modelYear,
//     this.modelCoverImage,
//     this.bodyType,
//     this.modelMultiImages,
//     this.modelLocation,
//     this.description,
//     this.mileage,
//     this.fuelType,
//     this.loadingCapacity,
//     this.seatingCapacity,
//     this.insurance,
//     this.kmsDriven,
//     this.category,
//     this.tyreCondition,
//     this.fitness,
//     this.createdBy,
//     this.updatedBy,
//     this.isActive,
//     this.sellStatus,
//     this.createdAt,
//     this.updatedAt,
//     this.V,
//     this.modelPrice,
//     this.wishlist,
//   });
//   AllVehicalDataModelData.fromJson(Map<String, dynamic> json) {
//     Id = json['_id']?.toString();
//     brandId = (json['brandId'] != null) ? AllVehicalDataModelDataBrandId.fromJson(json['brandId']) : null;
//     modelName = (json['modelName'] != null) ? AllVehicalDataModelDataModelName.fromJson(json['modelName']) : null;
//     modelYear = json['modelYear']?.toInt();
//     modelCoverImage = json['modelCoverImage']?.toString();
//     if (json['modelMultiImages'] != null) {
//       final v = json['modelMultiImages'];
//       final arr0 = <AllVehicalDataModelDataModelMultiImages>[];
//       v.forEach((v) {
//         arr0.add(AllVehicalDataModelDataModelMultiImages.fromJson(v));
//       });
//       modelMultiImages = arr0;
//     }
//     modelLocation = json['modelLocation']?.toString();
//     description = json['description']?.toString();
//     mileage = json['mileage']?.toInt();
//     fuelType = json['fuelType']?.toString();
//     bodyType = json['bodyType']?.toString();
//     loadingCapacity = json['loadingCapacity']?.toString();
//     seatingCapacity = json['seatingCapacity']?.toInt();
//     insurance = json['insurance'];
//     kmsDriven = json['kmsDriven']?.toInt();
//     category = json['category']?.toString();
//     tyreCondition = json['tyreCondition']?.toString();
//     fitness = json['fitness'];
//     createdBy = json['createdBy']?.toString();
//     updatedBy = json['updatedBy']?.toString();
//     isActive = json['isActive'];
//     sellStatus = json['sellStatus']?.toString();
//     createdAt = json['createdAt']?.toString();
//     updatedAt = json['updatedAt']?.toString();
//     V = json['__v']?.toInt();
//     modelPrice = json['modelPrice']?.toInt();
//     wishlist = json['wishlist'];
//   }
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['_id'] = Id;
//     if (brandId != null) {
//       data['brandId'] = brandId!.toJson();
//     }
//     if (modelName != null) {
//       data['modelName'] = modelName!.toJson();
//     }
//     data['modelYear'] = modelYear;
//     data['modelCoverImage'] = modelCoverImage;
//     if (modelMultiImages != null) {
//       final v = modelMultiImages;
//       final arr0 = [];
//       v!.forEach((v) {
//         arr0.add(v!.toJson());
//       });
//       data['modelMultiImages'] = arr0;
//     }
//     data['modelLocation'] = modelLocation;
//     data['description'] = description;
//     data['bodyType'] = bodyType;
//     data['mileage'] = mileage;
//     data['fuelType'] = fuelType;
//     data['loadingCapacity'] = loadingCapacity;
//     data['seatingCapacity'] = seatingCapacity;
//     data['insurance'] = insurance;
//     data['kmsDriven'] = kmsDriven;
//     data['category'] = category;
//     data['tyreCondition'] = tyreCondition;
//     data['fitness'] = fitness;
//     data['createdBy'] = createdBy;
//     data['updatedBy'] = updatedBy;
//     data['isActive'] = isActive;
//     data['sellStatus'] = sellStatus;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = V;
//     data['modelPrice'] = modelPrice;
//     data['wishlist'] = wishlist;
//     return data;
//   }
// }

// class AllVehicalDataModel {

//   bool? success;
//   String? message;
//   List<AllVehicalDataModelData?>? data;
//   int? totalPages;

//   AllVehicalDataModel({
//     this.success,
//     this.message,
//     this.data,
//     this.totalPages,
//   });
//   AllVehicalDataModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     message = json['message']?.toString();
//     if (json['data'] != null) {
//       final v = json['data'];
//       final arr0 = <AllVehicalDataModelData>[];
//       v.forEach((v) {
//         arr0.add(AllVehicalDataModelData.fromJson(v));
//       });
//       this.data = arr0;
//     }
//     totalPages = json['totalPages']?.toInt();
//   }
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['success'] = success;
//     data['message'] = message;
//     if (this.data != null) {
//       final v = this.data;
//       final arr0 = [];
//       v!.forEach((v) {
//         arr0.add(v!.toJson());
//       });
//       data['data'] = arr0;
//     }
//     data['totalPages'] = totalPages;
//     return data;
//   }
// }

class AllVehicalDataModel {
  bool? success;
  String? message;
  List<AllVehicalDataModelData>? data;
  int? totalPages;

  AllVehicalDataModel({
    this.success,
    this.message,
    this.data,
    this.totalPages,
  });

  /// ✅ From JSON (Map)
  factory AllVehicalDataModel.fromJson(Map<String, dynamic> json) {
    return AllVehicalDataModel(
      success: json['success'],
      message: json['message'],
      data: (json['data'] as List?)
          ?.map((e) => AllVehicalDataModelData.fromJson(e))
          .toList(),
      totalPages: json['totalPages'],
    );
  }

  /// ✅ From List directly (List)
  factory AllVehicalDataModel.fromList(List<dynamic> list) {
    return AllVehicalDataModel(
      success: true,
      message: "Success",
      data: list.map((e) => AllVehicalDataModelData.fromJson(e)).toList(),
      totalPages: 1,
    );
  }
}
class AllVehicalDataModelData {
  String? Id;
  AllVehicalDataModelDataBrandId? brandId;
  AllVehicalDataModelDataModelName? modelName;
  int? modelYear;
  String? modelCoverImage;
  List<AllVehicalDataModelDataModelMultiImages>? modelMultiImages;
  String? modelLocation;
  String? bodyType;
  String? description;
  int? mileage;
  String? fuelType;
  String? loadingCapacity;
  int? seatingCapacity;
  bool? insurance;
  int? kmsDriven;
  String? category;
  String? power;
  String? torque; // Added
  String? engine; // Added
  String? gvw; // Added
  String? payload; // Added
  String? axleConfiguration; // Added
  String? variants; // Added
  String? loadBodyOptions; // Added
  String? bodyLength; // Added
  String? warranty; // Added
  String? price; // Added
  String? location; // Added
  String? date; // Added
  List<dynamic>? images; // Added
  String? modelPricemax; // Added
  String? sourceUrl; // Added
  String? cargoBodyWidth; // Added
  String? cargoBodyLength; // Added
  String? transMission; // Added
  String? gearbox; // Added

  String? tyreCondition;
  bool? fitness;
  String? createdBy;
  String? updatedBy;
  bool? isActive;
  String? sellStatus;
  String? createdAt;
  String? updatedAt;
  int? v;
  int? modelPrice;
  int? modelPricemex;
  int? modelPricemin;
  int? sellingPrice;
  double? rating;
  bool? wishlist;
  String? brand; // Added
  String? brandName; // Added

  AllVehicalDataModelData({
    this.Id,
    this.brandId,
    this.modelName,
    this.modelYear,
    this.modelCoverImage,
    this.modelMultiImages,
    this.modelLocation,
    this.bodyType,
    this.description,
    this.mileage,
    this.fuelType,
    this.loadingCapacity,
    this.seatingCapacity,
    this.insurance,
    this.kmsDriven,
    this.category,
    this.power,
    this.tyreCondition,
    this.fitness,
    this.createdBy,
    this.updatedBy,
    this.isActive,
    this.sellStatus,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.modelPrice,
    this.modelPricemex,
    this.modelPricemin,
    this.sellingPrice,
    this.rating,
    this.wishlist,
    this.torque,
    this.engine,
    this.gvw,
    this.payload,
    this.axleConfiguration,
    this.variants,
    this.loadBodyOptions,
    this.bodyLength,
    this.warranty,
    this.price,
    this.location,
    this.date,
    this.images,
    this.modelPricemax,
    this.sourceUrl,
    this.cargoBodyWidth,
    this.cargoBodyLength,
    this.transMission,
    this.gearbox,
    this.brand,
    this.brandName,
  });

  AllVehicalDataModelData.fromJson(Map<String, dynamic> json) {
    Id = json['_id']?.toString();

    brandId = json['brandId'] is Map<String, dynamic>
        ? AllVehicalDataModelDataBrandId.fromJson(json['brandId'])
        : null;

    modelName = json['modelName'] is Map<String, dynamic>
        ? AllVehicalDataModelDataModelName.fromJson(json['modelName'])
        : null;

    modelYear = json['modelYear'] is num ? json['modelYear'].toInt() : null;
    modelCoverImage = json['modelCoverImage']?.toString();

    if (json['modelMultiImages'] is List) {
      modelMultiImages = (json['modelMultiImages'] as List)
          .map((x) => x is Map<String, dynamic>
              ? AllVehicalDataModelDataModelMultiImages.fromJson(x)
              : AllVehicalDataModelDataModelMultiImages())
          .toList();
    } else {
      modelMultiImages = [];
    }

    modelLocation = json['modelLocation']?.toString();
    bodyType = json['bodyType']?.toString();
    description = json['description']?.toString();
    mileage = json['mileage'] is num ? json['mileage'].toInt() : null;
    fuelType = json['fuelType']?.toString();
    loadingCapacity = json['loadingCapacity']?.toString();
    seatingCapacity =
        json['seatingCapacity'] is num ? json['seatingCapacity'].toInt() : null;
    insurance = json['insurance'] ?? false;
    kmsDriven = json['kmsDriven'] is num ? json['kmsDriven'].toInt() : null;
    category = json['category']?.toString();
    tyreCondition = json['tyreCondition']?.toString();
    fitness = json['fitness'] ?? false;
    createdBy = json['createdBy']?.toString();
    updatedBy = json['updatedBy']?.toString();
    isActive = json['isActive'] ?? false;
    sellStatus = json['sellStatus']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    v = json['__v'] is num ? json['__v'].toInt() : null;
    modelPrice = json['modelPrice'] is num
        ? json['modelPrice'].toInt()
        : int.tryParse(json['modelPrice']?.toString() ?? '');
    modelPricemex = json['modelPricemex'] is num
        ? json['modelPricemex'].toInt()
        : int.tryParse(json['modelPricemex']?.toString() ?? '');
    modelPricemin = json['modelPricemin'] is num
        ? json['modelPricemin'].toInt()
        : int.tryParse(json['modelPricemin']?.toString() ?? '');
    sellingPrice = json['sellingPrice'] is num
        ? json['sellingPrice'].toInt()
        : int.tryParse(json['sellingPrice']?.toString() ?? '');
    rating = json['rating'] != null
        ? double.tryParse(json['rating'].toString())
        : null;
    wishlist = json['wishlist'] ?? false;

    // Extra fields
    torque = json['torque']?.toString();
    engine = json['engine']?.toString();
    gvw = json['gvw']?.toString();
    payload = json['payload']?.toString();
    axleConfiguration = json['axleConfiguration']?.toString();
    variants = json['variants']?.toString();
    loadBodyOptions = json['loadBodyOptions']?.toString();
    bodyLength = json['bodyLength']?.toString();
    warranty = json['warranty']?.toString();
    price = json['price']?.toString();
    location = json['location']?.toString();
    date = json['date']?.toString();
    images = json['images'] is List ? json['images'] : [];
    modelPricemax = json['modelPricemax']?.toString();
    sourceUrl = json['sourceUrl']?.toString();
    cargoBodyWidth = json['cargoBodyWidth']?.toString();
    cargoBodyLength = json['cargoBodyLength']?.toString();
    transMission = json['transMission']?.toString();
    gearbox = json['gearbox']?.toString();
    brand = json['brand']?.toString();
    brandName = json['brandName']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': Id,
      'brandId': brandId?.toJson(),
      'modelName': modelName?.toJson(),
      'modelYear': modelYear,
      'modelCoverImage': modelCoverImage,
      'modelMultiImages': modelMultiImages?.map((x) => x.toJson()).toList(),
      'modelLocation': modelLocation,
      'bodyType': bodyType,
      'description': description,
      'mileage': mileage,
      'fuelType': fuelType,
      'loadingCapacity': loadingCapacity,
      'seatingCapacity': seatingCapacity,
      'insurance': insurance,
      'kmsDriven': kmsDriven,
      'category': category,
      'tyreCondition': tyreCondition,
      'fitness': fitness,
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'isActive': isActive,
      'sellStatus': sellStatus,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
      'modelPrice': modelPrice,
      'modelPricemex': modelPricemex,
      'modelPricemin': modelPricemin,
      'sellingPrice': sellingPrice,
      'rating': rating,
      'wishlist': wishlist,
      'torque': torque,
      'engine': engine,
      'gvw': gvw,
      'payload': payload,
      'axleConfiguration': axleConfiguration,
      'variants': variants,
      'loadBodyOptions': loadBodyOptions,
      'bodyLength': bodyLength,
      'warranty': warranty,
      'price': price,
      'location': location,
      'date': date,
      'images': images,
      'modelPricemax': modelPricemax,
      'sourceUrl': sourceUrl,
      'cargoBodyWidth': cargoBodyWidth,
      'cargoBodyLength': cargoBodyLength,
      'transMission': transMission,
      'gearbox': gearbox,
      'brand': brand,
      'brandName': brandName,
    };
  }
}

class AllVehicalDataModelDataBrandId {
  String? id;
  String? brandLogo;
  String? brandName;
  int? brandNumber;
  bool? isActive;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? v;

  AllVehicalDataModelDataBrandId({
    this.id,
    this.brandLogo,
    this.brandName,
    this.brandNumber,
    this.isActive,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  AllVehicalDataModelDataBrandId.fromJson(Map<String, dynamic> json) {
    id = json['_id']?.toString();
    brandLogo = json['brandLogo']?.toString();
    brandName = json['brandName']?.toString();
    brandNumber = json['brandNumber']?.toInt();
    isActive = json['isActive'] ?? false;
    description = json['description']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    v = json['__v']?.toInt();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'brandLogo': brandLogo,
      'brandName': brandName,
      'brandNumber': brandNumber,
      'isActive': isActive,
      'description': description,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class AllVehicalDataModelDataModelName {
  String? id;
  String? modelName;

  AllVehicalDataModelDataModelName({this.id, this.modelName});

  AllVehicalDataModelDataModelName.fromJson(Map<String, dynamic> json) {
    id = json['_id']?.toString();
    modelName = json['modelName']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'modelName': modelName,
    };
  }
}

class AllVehicalDataModelDataModelMultiImages {
  String? id;
  String? img;

  AllVehicalDataModelDataModelMultiImages({this.id, this.img});

  AllVehicalDataModelDataModelMultiImages.fromJson(Map<String, dynamic> json) {
    id = json['_id']?.toString();
    img = json['img']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'img': img,
    };
  }
}
