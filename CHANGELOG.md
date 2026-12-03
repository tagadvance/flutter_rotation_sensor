## [Unreleased]

**Features**

* Added `RotationSensor.orientationStreamIn`, which serves a stream measured from a given `ReferenceFrame` whatever `referenceFrame` is set to, so more than one frame can be observed at a time. An application driving its display from `arbitrary`, which no magnetic disturbance can affect, can observe an absolute heading alongside it (Android, iOS, and web)
* Added `OrientationEvent.calibration`, a nullable `SensorCalibration` (`unreliable`, `low`, `medium`, `high`) giving the sensor's own calibration level. On iOS it is the calibration accuracy of Core Motion's magnetic field, reported for the `magneticNorth` and `trueNorth` frames only. Null means the platform does not say, which is always the case on Android: the framework reports a rotation vector's `SensorEvent.accuracy` status as high whatever the state of the magnetometer, so it is not passed on. `accuracy` keeps its meaning, an estimated error in radians or -1, and is still -1 on iOS

**Bug Fixes**

* Android no longer unregisters and re-registers every sensor when a stream starts or stops listening. Only the sensor whose listeners changed is touched, so a stream already listening keeps its registration. Some devices reset the game rotation vector's heading when it is re-enabled.
* Android now reports `UNAVAILABLE` on a stream whose sensor could not be enabled, instead of staying silent. A sensor that fails is retried when the sampling period changes, or once every stream needing it has stopped listening, and each stream is told once. A stream told `UNAVAILABLE` starts delivering events if a retry succeeds.
* iOS now reports `UNAVAILABLE` as an error on an `orientationStreamIn` stream whose reference frame or device motion is unavailable. It was the reply to the listen call, which no listener of the stream ever sees.

## [0.4.0] (2026-08-27)

**Features**

* Added web platform support.
* Migrated to the new logging package.
* Added a diagnostic mode.
* Changed `double` inputs to `num`.
* Extended the multiply operator for math objects to support additional types.
* Added support for calculations involving non-normalized AxisAngle, Matrix3 or Quaternion values.
* Improved example app.

## [0.3.1] (2026-08-13)

**Bug Fixes**

* Corrected the orientation event values for the iOS north reference frame. (#100)
* Fixed the azimuth value for the west direction in the README.
## [0.3.0] (2026-06-28)

**Features**

* Added configurable reference frame. (#12, #95, #96)
* Added Swift Package Manager support. (#93)
* Migrated to AGP 9 with built-in Kotlin support. (#99)

**Bug Fixes**

* Fixed a potential `ArrayIndexOutOfBoundsException` in Android orientation handling.

Thanks to [camilleRiquet](https://github.com/camilleRiquet).

## [0.2.0] (2025-10-21)

**Features**

* Added an indicator for platform support.

**Bug Fixes**

* Fixed the README. (#62)

## [0.1.1] (2024-10-22)

**Bug Fixes**

* Fixed an issue during the iOS build process.

## [0.1.0] (2024-07-25)

**Features**

* Initial release.
