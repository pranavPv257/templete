// ignore_for_file: depend_on_referenced_packages

import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:micons/micons.dart';
import 'dart:async';

mixin ImageUploadFile on GetxController {
  clearAll() {
    files = {};
    uploadedUrls = {};
    imageUrlForUpload = '';
    // videoUrl = '';
  }

  Map<String, File> files = {};
  Map<String, String> uploadedUrls = {};
  String imageUrlForUpload = '';
  imagePicker() async {
    File? tempImage = await pickFromGallery(isFromVideo: false);
    files["image"] = File(tempImage?.path ?? '');

    MIconsUploader.uploadFiles(
      files: files,
      apiKey: "517537169588441",
      folder: "onefreezone",
    ).listen(
      (progress) {
        log("Progress for ${progress.fileKey} is ${progress.progress * 100}%");
        if (progress.url != null) {
          uploadedUrls[progress.fileKey] = progress.url!;
        }
        if (progress.urls != null) {
          uploadedUrls = progress.urls!;
        }
      },
      onDone: () {
        log("All files uploaded. URLs:");
        uploadedUrls.forEach((key, url) {
          log("File key: $key, URL: $url");
        });

        imageUrlForUpload = uploadedUrls["image"] ?? '';
        update();
      },
      onError: (error) {
        log('Error in upload stream: $error');
      },
    );
  }

  // image picker
  File? thumbnailImage;
  String? imageTitle;
  Future<File?> pickFromGallery({bool? isFromVideo = false}) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: isFromVideo == false
            ? ['jpg', 'png', 'jpeg']
            : ['mp4', 'mov', 'avi', 'mkv', 'flv'],
      );
      var image = result?.files[0];
      if (image == null) return null;
      final imageTemporaryData = File(image.path!);
      thumbnailImage = imageTemporaryData;
      imageTitle = thumbnailImage?.path.split('/').last ?? "";
      return imageTemporaryData;
    } finally {
      update();
    }
  }

  // final StreamController<double> _progressController =
  //     StreamController<double>.broadcast();

  // Stream<double> get progressStream => _progressController.stream;

  // String fileExtension = '';
  // String videoUrl = '';
  // uploadToCloudinary(void showUploadProgress) async {
  //   final dio = Dio();
  //   File? tempFile = await pickFromGallery(isFromVideo: true);
  //   final file = File(tempFile?.path ?? '');

  //   // Cloudinary configuration
  //   const cloudName = 'fouvtycloud';
  //   const apiKey = '656869722812167';
  //   const uploadPreset = 'qw7jz8y5';

  //   const url = 'https://api.cloudinary.com/v1_1/$cloudName/auto/upload';

  //   try {
  //     // Get file extension
  //     fileExtension = path.extension(file.path).toLowerCase();

  //     // Create FormData
  //     final formData = FormData.fromMap({
  //       'file': await MultipartFile.fromFile(file.path,
  //           filename: 'viddeo$fileExtension'),
  //       'upload_preset': uploadPreset,
  //       'api_key': apiKey,
  //       'resource_type': 'auto',
  //     });

  //     // Send the request
  //     final response = await dio.post(
  //       url,
  //       data: formData,
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'multipart/form-data',
  //         },
  //         validateStatus: (status) {
  //           return status! < 500;
  //         },
  //       ),
  //       onSendProgress: (int sent, int total) {
  //         // Calculate the percentage
  //         double progress = (sent / total) * 100;
  //         log("Progress: $progress%");

  //         // Emit the percentage to the stream
  //         _progressController.sink.add(progress);
  //         showUploadProgress;
  //       },
  //     );

  //     if (response.statusCode == 200) {
  //       log(response.data['secure_url']);

  //       videoUrl = response.data['secure_url'];
  //       update();
  //     } else {
  //       return null;
  //     }
  //   } on DioException {
  //     return null;
  //   } catch (e) {
  //     return null;
  //   }
  // }
}
