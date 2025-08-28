/* 

öncelikle material .dart'ı import ediyoruz
class açıyoruz imagepicker adında ve burada bir future oluşturuyoruz. Future'in türü File olmalı.UploadImageToGallery adında bir fonksiyon oluşturuyoruz. Bu fonksiyon, image picker kullanarak galeriye yükleme yapacak.
bu koyduğumuz ismin parantez içerisine  String inputSource olacak ve async ile await kullanarak image picker'ı başlatıyoruz. 
final picker yapıyoruz ve ImagePicker() ile image picker'ı başlatıyoruz.

final XFile? pickerimage = await picker.pickImage(source: inputSource == 'camera' ? ImageSource.camera : ImageSource.gallery); yapıyoruz. 
Burada yaptığımız işlem şu: pickerimage'yi başlatıyoruz ve kaynak olarak camerayı da alabilir ya da galeriyi de alabiliriz. 

File imageFile = File (pickerimage!.path); yapıyoruz. Bunu da şu yüzden yapıyoruz : pickerimage'yi file'a çeviriyoruz.
ve imageFile adında bir değişken oluşturuyoruz. Bunu da return imageFile şeklinde döndürüyoruz. 


signup.dart'a gidip koyduğumuz avatar widgetini ınkwell yapıyoruz. Inkwell burada ontap fonksıyonu verecektır bize. 

File _imagefilee = await ImagePickerr().UploadImageToGallery('gallery'); yapıyoruz. 
Burada await ile imagepicker'ı çağırıyoruz.
imagepicker'ı çağırdıktan sonra file'ı alıyoruz. 
 hemen altına setstate atıyoruz çünkü değişim olması gerekiyor. setstate içerisinde de _imagefilee'yi = _imagefile yapıyoruz. 

circle avatar widgetini tekrar bir circleavatar ile sarmalıyoruz. radius veriyoruz. bggroundcolor'u colors.grey yapıyoruz. 
sonrasında eğer ki circleavatar boş ise aktif olarak duran'ı eğer değilse de galeriden seçiliyorsa da backgroundımage kısmında Image.file(_imagefile) yapıyoruz. )


 */

import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImagePickerr {
  Future<File> UploadImageToGallery(String inputSource) async {
    final picker = ImagePicker();
    final XFile? pickerimage = await picker.pickImage(
      source:
          inputSource == 'camera' ? ImageSource.camera : ImageSource.gallery,
    );
    File imageFile = File(pickerimage!.path);
    return imageFile; // Return the file
  }
}
