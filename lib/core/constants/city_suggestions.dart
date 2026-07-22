/// تم استخدام هذه الطريقة المحلية بدلاً من الـ API لتوفير عدد الطلبات (API Requests Quota)،
/// واستُبدلت باقتراحات محلية لأشهر المدن باللغتين العربية والإنجليزية.
/// تساعد هذه القائمة المستخدم في إكمال واقتراح اسم المدينة تلقائياً بمجرد كتابة أول حرف
/// بدلاً من الحاجة لكتابة اسم المدينة بالكامل.
class CitySuggestions {
  /// English cities list
  static const List<String> englishCities = [
    // Egyptian Cities - English
    '6th of October', '10th of Ramadan', 'Alexandria', 'Arish', 'Aswan', 'Asyut',
    'Banha', 'Beni Suef', 'Bilbeis', 'Cairo', 'Dahab', 'Damanhour', 'Damietta',
    'Desouk', 'El Mahalla El Kubra', 'Fayoum', 'Giza', 'Girga', 'Hurghada', 'Idfu',
    'Ismailia', 'Kafr El Dawwar', 'Kafr El Sheikh', 'Luxor', 'Mallawi', 'Mansoura',
    'Marsa Alam', 'Marsa Matruh', 'Minya', 'Mit Ghamr', 'Port Said', 'Qalyub',
    'Qena', 'Safaga', 'Sharm El-Sheikh', 'Shibin El Kom', 'Siwa', 'Sohag', 'Suez',
    'Tanta', 'Zagazig',

    // Global Cities - English
    'Abu Dhabi', 'Algiers', 'Amman', 'Amsterdam', 'Athens', 'Baghdad', 'Bahrain',
    'Bangkok', 'Barcelona', 'Beijing', 'Beirut', 'Berlin', 'Brussels', 'Budapest',
    'Buenos Aires', 'Casablanca', 'Chicago', 'Damascus', 'Doha', 'Dubai',
    'Dublin', 'Frankfurt', 'Geneva', 'Hanoi', 'Helsinki', 'Hong Kong', 'Istanbul',
    'Jakarta', 'Jeddah', 'Jerusalem', 'Kuala Lumpur', 'Kuwait City', 'Lisbon',
    'London', 'Los Angeles', 'Luxembourg', 'Madrid', 'Manama', 'Manila', 'Mecca',
    'Medina', 'Melbourne', 'Mexico City', 'Miami', 'Milan', 'Montreal', 'Moscow',
    'Mumbai', 'Muscat', 'New Delhi', 'New York', 'Oslo', 'Ottawa', 'Paris', 'Prague',
    'Riyadh', 'Rome', 'San Francisco', 'Santiago', 'Seoul', 'Shanghai', 'Singapore',
    'Sofia', 'Stockholm', 'Sydney', 'Tehran', 'Tokyo', 'Toronto', 'Tunis', 'Vienna',
    'Warsaw', 'Washington', 'Zurich',
  ];

  /// Arabic cities list
  static const List<String> arabicCities = [
    // Egyptian Cities - Arabic
    '6 أكتوبر', '10 رمضان', 'أسوان', 'أسيوط', 'الأقصر', 'الإسكندرية', 'الإسماعيلية',
    'العريش', 'الغردقة', 'الفيوم', 'القاهرة', 'المحلة الكبرى', 'المنصورة', 'المنيا',
    'الزقازيق', 'إدفو', 'بنها', 'بني سويف', 'بورسعيد', 'بلبيس', 'تطوان', 'جوجر',
    'جيزة', 'الجيزة', 'دمنهور', 'دمياط', 'دهب', 'دسوق', 'رأس غارب', 'سهاج', 'سوهاج',
    'سوسة', 'السويس', 'شبين الكوم', 'شبرا الخيمة', 'شرم الشيخ', 'صفاجا', 'سيوة',
    'طنطا', 'عبور', 'قليوب', 'قنا', 'كفر الدوار', 'كفر الشيخ', 'مرسى علم', 'مرسى مطروح',
    'ملوي', 'ميت غمر',

    // Global Cities - Arabic
    'أبو ظبي', 'أثينا', 'أمستردام', 'أنقرة', 'أوسلو', 'إسطنبول', 'الجزائر', 'الخرطوم',
    'الدار البيضاء', 'الدوحة', 'الرباط', 'الرياض', 'القدس', 'فيينا', 'الكويت',
    'المنامة', 'بغداد', 'برلين', 'بروكسل', 'بكين', 'بيروت', 'باريس', 'بانكوك',
    'بوينس آيرس', 'تونس', 'جنيف', 'جدة', 'دمشق', 'دبي', 'روما', 'سيدني',
    'سيول', 'طوكيو', 'عمان', 'فرانکفورت', 'كوالالمبور', 'لندن', 'لوس أنجلوس',
    'مدريد', 'مسقط', 'مكة المكرمة', 'المدينة المنورة', 'موسكو', 'مونتريال', 'ميلانو',
    'نيويورك', 'واشنطن'
  ];

  /// Returns locale-specific city suggestions list based on language code.
  static List<String> getSuggestions(String languageCode) {
    if (languageCode == 'ar') {
      return arabicCities;
    }
    return englishCities;
  }

  /// Backward compatibility getter
  static List<String> get popularCities => englishCities;
}
