import 'dart:convert';

import 'user.model.dart';

List<Packs> getPacksDataListFromJson(String str) =>
    List<Packs>.from(
        json.decode(str).map((x) => Packs.fromJson(x)));

class RosePackResponse {
  List<Packs>? packs;

  RosePackResponse({this.packs});

  RosePackResponse.fromJson(Map<String, dynamic> json) {
    if (json['packs'] != null) {
      packs = <Packs>[];
      json['packs'].forEach((v) {
        packs!.add(new Packs.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.packs != null) {
      data['packs'] = this.packs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Packs {
  int? numOfRoses;
  int? price;
  bool? popular;

  Packs({this.numOfRoses, this.price, this.popular});

  Packs.fromJson(Map<String, dynamic> json) {
    numOfRoses = json['numOfRoses'];
    price = json['price'];
    popular = json['popular'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['numOfRoses'] = this.numOfRoses;
    data['price'] = this.price;
    data['popular'] = this.popular;
    return data;
  }
}



class GetClaimableGesture {
  ClaimableGestures? claimableGestures;
  String? lastReplenishDate;

  GetClaimableGesture({this.claimableGestures, this.lastReplenishDate});

  GetClaimableGesture.fromJson(Map<String, dynamic> json) {
    claimableGestures = json['claimableGestures'] != null
        ? new ClaimableGestures.fromJson(json['claimableGestures'])
        : null;
    lastReplenishDate = json['lastReplenishDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.claimableGestures != null) {
      data['claimableGestures'] = this.claimableGestures!.toJson();
    }
    data['lastReplenishDate'] = this.lastReplenishDate;
    return data;
  }
}

class ClaimableGestures {
  int? wave;
  int? heart;

  ClaimableGestures({this.wave, this.heart});

  ClaimableGestures.fromJson(Map<String, dynamic> json) {
    wave = json['wave'];
    heart = json['heart'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['wave'] = this.wave;
    data['heart'] = this.heart;
    return data;
  }
}


class ClaimedGestureResponse {
  String? id;
  String? userId;
  Breakdown? breakdown;
  int? total;
  String? lastReplenishDate;
  String? createdAt;
  String? updatedAt;

  ClaimedGestureResponse(
      {this.id,
        this.userId,
        this.breakdown,
        this.total,
        this.lastReplenishDate,
        this.createdAt,
        this.updatedAt});

  ClaimedGestureResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    breakdown = json['breakdown'] != null
        ? new Breakdown.fromJson(json['breakdown'])
        : null;
    total = json['total'];
    lastReplenishDate = json['lastReplenishDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    if (this.breakdown != null) {
      data['breakdown'] = this.breakdown!.toJson();
    }
    data['total'] = this.total;
    data['lastReplenishDate'] = this.lastReplenishDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
