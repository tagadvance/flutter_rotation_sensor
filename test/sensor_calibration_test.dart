import 'package:flutter_rotation_sensor/flutter_rotation_sensor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SensorCalibration.fromCode', () {
    test('maps each code to the level at that index', () {
      expect(SensorCalibration.fromCode(0), SensorCalibration.unreliable);
      expect(SensorCalibration.fromCode(1), SensorCalibration.low);
      expect(SensorCalibration.fromCode(2), SensorCalibration.medium);
      expect(SensorCalibration.fromCode(3), SensorCalibration.high);
    });

    test('is null for a code on either side of the known levels', () {
      expect(SensorCalibration.fromCode(-1), isNull);
      expect(SensorCalibration.fromCode(4), isNull);
    });

    test('is null for an absent code', () {
      expect(SensorCalibration.fromCode(null), isNull);
    });

    test('is null for anything that is not an integer', () {
      expect(SensorCalibration.fromCode(1.5), isNull);
      expect(SensorCalibration.fromCode('2'), isNull);
    });

    test(
      'is null for a whole double',
      () => expect(SensorCalibration.fromCode(2.0), isNull),
      // Compiled to JavaScript, a whole double is an int and reads as a code.
      testOn: 'vm',
    );
  });
}
