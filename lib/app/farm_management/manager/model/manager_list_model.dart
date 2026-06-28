class ManagerResponse {
  final bool status;
  final String message;
  final List<Manager> data;

  ManagerResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ManagerResponse.fromJson(Map<String, dynamic> json) {
    return ManagerResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<Manager>.from(json['data'].map((x) => Manager.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": data.map((e) => e.toJson()).toList(),
    };
  }
}

class Manager {
  final int id;
  final bool isPartner;
  final String name;
  final String phone;
  final bool readAccess;
  final bool viewAccess;
  final bool editAccess;
  final bool deleteAccess;
  final bool createAccess;
  final String createdAt;
  final String updatedAt;

  Manager({
    required this.id,
    required this.isPartner,
    required this.name,
    required this.phone,
    required this.readAccess,
    required this.viewAccess,
    required this.editAccess,
    required this.deleteAccess,
    required this.createAccess,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Manager.fromJson(Map<String, dynamic> json) {
    bool toBool(dynamic value) {
      if (value is bool) return value;
      if (value is int) return value == 1;
      if (value is String) return value == "1" || value.toLowerCase() == "true";
      return false;
    }

    return Manager(
      id: json['id'] ?? 0,
      isPartner: toBool(json['is_partner']),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      readAccess: toBool(json['read_access']),
      viewAccess: toBool(json['view_access']),
      editAccess: toBool(json['edit_access']),
      deleteAccess: toBool(json['delete_access']),
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "", createAccess: toBool(json['create_access']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "is_partner": isPartner ? 1 : 0,
      "name": name,
      "phone": phone,
      "read_access": readAccess ? 1 : 0,
      "view_access": viewAccess ? 1 : 0,
      "edit_access": editAccess ? 1 : 0,
      "delete_access": deleteAccess ? 1 : 0,
      "create_access": createAccess ? 1 : 0,
      "created_at": createdAt,
      "updated_at": updatedAt,
    };
  }
}
