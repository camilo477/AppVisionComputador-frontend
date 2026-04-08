class ModelOption {
  final String name;
  final String type;

  ModelOption({required this.name, required this.type});

  factory ModelOption.fromJson(Map<String, dynamic> json) {
    return ModelOption(name: json['name'], type: json['type']);
  }
}
