abstract class FormFieldModel<T> {
  final String keyName;
  final String label;
  bool required;
  bool visible;
  T? value;
  String? error;

  FormFieldModel({
    required this.keyName,
    required this.label,
    this.required = false,
    this.visible = true,
    this.value,
    this.error,
  });
}

class NumberFieldModel extends FormFieldModel<num> {
  NumberFieldModel({
    required super.keyName,
    required super.label,
    super.required,
    super.visible,
    super.value,
  });
}

class BoolFieldModel extends FormFieldModel<bool> {
  BoolFieldModel({
    required super.keyName,
    required super.label,
    super.required,
    super.visible,
    super.value,
  });
}

class TextFieldModel extends FormFieldModel<String> {
  TextFieldModel({
    required super.keyName,
    required super.label,
    super.required,
    super.visible,
    super.value,
  });
}
