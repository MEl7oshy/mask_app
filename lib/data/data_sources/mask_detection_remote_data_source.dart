import 'package:dio/dio.dart';

import '../../core/network/api_endpoints.dart';
import '../../domain/entities/mask_detection_result.dart';

class MaskDetectionRemoteDataSource {
  final Dio _dio;

  const MaskDetectionRemoteDataSource(this._dio);

  Future<MaskDetectionResult> detectMask(String imagePath) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imagePath, filename: 'image.jpg'),
      });

      final response = await _dio.post<dynamic>(
        ApiEndpoints.detectMask,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          headers: const {'Accept': 'application/json'},
        ),
      );

      final data = response.data;
      if (data is! Map) {
        throw Exception('Unexpected response format: ${response.data}');
      }

      final detections = data['detections'];
      if (detections is List && detections.isNotEmpty) {
        return _parseFromDetections(detections);
      }

      final wearingMask = _readBool(data, const [
        'mask',
        'wearing_mask',
        'wear_mask',
      ]);
      final confidence = _readConfidencePercent(data, const [
        'confidence',
        'score',
        'probability',
      ]);

      if (wearingMask != null) {
        return MaskDetectionResult(
          wearingMask: wearingMask,
          confidence: confidence ?? 0,
        );
      }

      final prediction = _readString(data, const [
        'prediction',
        'label',
        'result',
      ]);
      if (prediction != null) {
        return MaskDetectionResult(
          wearingMask: _isMaskClass(prediction),
          confidence: confidence ?? 0,
        );
      }

      throw Exception('Missing prediction fields in response: $data');
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final body = e.response?.data;
      final message = e.message;
      throw Exception(
        'API error'
        '${status == null ? '' : ' ($status)'}'
        '${message == null ? '' : ': $message'}'
        '${body == null ? '' : '\nResponse: $body'}',
      );
    }
  }

  MaskDetectionResult _parseFromDetections(List detections) {
    final first = detections.first;
    if (first is! Map) {
      throw Exception('Unexpected detection format: $first');
    }

    final cls = (first['class'] as String? ?? '').trim();
    final confidence = (first['confidence'] as num?)?.toDouble() ?? 0.0;

    return MaskDetectionResult(
      wearingMask: _isMaskClass(cls),
      confidence: confidence <= 1 ? confidence * 100 : confidence,
    );
  }

  bool _isMaskClass(String value) {
    final v = value.toLowerCase();
    return v.contains('with_mask') ||
        (v.contains('mask') &&
            !v.contains('without') &&
            !v.contains('no_mask'));
  }

  bool? _readBool(Map data, List<String> keys) {
    for (final k in keys) {
      final v = data[k];
      if (v is bool) return v;
      if (v is num) return v != 0;
      if (v is String) {
        final s = v.toLowerCase().trim();
        if (s == 'true' || s == '1' || s == 'yes') return true;
        if (s == 'false' || s == '0' || s == 'no') return false;
      }
    }
    return null;
  }

  String? _readString(Map data, List<String> keys) {
    for (final k in keys) {
      final v = data[k];
      if (v is String && v.trim().isNotEmpty) return v.trim();
    }
    return null;
  }

  double? _readConfidencePercent(Map data, List<String> keys) {
    for (final k in keys) {
      final v = data[k];
      if (v is num) {
        final d = v.toDouble();
        return d <= 1 ? d * 100 : d;
      }
      if (v is String) {
        final parsed = double.tryParse(v);
        if (parsed != null) return parsed <= 1 ? parsed * 100 : parsed;
      }
    }
    return null;
  }
}
