import 'orientation_event.dart';
import 'reference_frame.dart';

/// How well calibrated the sensor behind an [OrientationEvent] reports itself
/// to be.
///
/// A coarse level rather than an angle: neither platform states what heading
/// error each level stands for, so none is implied here. Use
/// `OrientationEvent.accuracy` for an estimate in radians where the platform
/// gives one.
///
/// On Android, no level is reported and `OrientationEvent.calibration` is
/// always null. The
/// [`SensorEvent.accuracy`](https://developer.android.com/reference/android/hardware/SensorEvent#accuracy)
/// status says nothing for the rotation vector sensors: the framework reports
/// it as high whatever the state of the magnetometer.
///
/// On iOS, this is the
/// [calibration accuracy](https://developer.apple.com/documentation/coremotion/cmmagneticfieldcalibrationaccuracy)
/// of the magnetic field Core Motion fuses into the north-referenced frames.
/// It is reported only for [ReferenceFrame.magneticNorth] and
/// [ReferenceFrame.trueNorth].
///
/// The order is significant: a later value is better calibrated, so values
/// can be compared by [index].
enum SensorCalibration {
  /// The readings cannot be trusted: calibration is needed, or the
  /// environment does not allow a reading. On iOS, the magnetic field is
  /// uncalibrated, which is also what a device without a magnetometer
  /// reports.
  unreliable,

  /// Low calibration accuracy.
  low,

  /// Medium calibration accuracy.
  medium,

  /// High calibration accuracy.
  high;

  /// The level a platform channel sends as [code], its [index], or null when
  /// [code] is absent or not a known level. A code is an [int], which is how
  /// the channel delivers a platform integer, so a double is never one.
  static SensorCalibration? fromCode(Object? code) =>
      code is int && code >= 0 && code < values.length ? values[code] : null;
}
