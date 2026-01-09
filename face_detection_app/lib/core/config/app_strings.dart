class AppStrings {
  AppStrings._();

  static const String appTitle = 'Face management';

  // Face manager
  static const String faceManagerTitle = 'Face management';
  static const String loading = 'Loading ...'; //'جاري التحميل...';
  static const String emptyFacesTitle = 'No faces saved';
  static const String emptyFacesSubtitle =
      'Press the button below to add your first face';
  static const String addFaceButton = 'add faces'; //'إضافة وجه';
  static const String processing = 'Processing'; //'جاري المعالجة';
  static const String processingButton = 'Processing ..'; //'جاري المعالجة...';
  static const String retry = 'try again'; //'إعادة المحاولة';
  static const String refreshTooltip = 'refresh';

  static const String enterPersonName =
      'enter person name'; //'إدخال اسم الشخص';
  static const String nameExample = 'sana'; //'مثال: أحمد محمد';
  static const String pleaseEnterName =
      'please enter the name'; //'الرجاء إدخال الاسم';
  static const String nameTooShort =
      'the name is too short'; //'الاسم قصير جداً';
  static const String cancel = 'cancel'; //'إلغاء';
  static const String save = 'save'; //'حفظ';
  static const String confirmDeleteTitle = 'Delete face';
  static String confirmDeleteMessage(String name) =>
      'Are you sure you want to permanently delete "$name"?\nThis action cannot be undone.';

  static const String delete = 'delete';
}
