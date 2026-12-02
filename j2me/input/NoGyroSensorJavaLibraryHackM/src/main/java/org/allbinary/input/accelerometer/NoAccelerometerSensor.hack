// Generated Code Do Not Modify
namespace org\allbinary\input\accelerometer;

class NoAccelerometerSensor extends \org\allbinary\input\gyro\AllBinaryOrientationSensor {
    public static bool $jci_NoAccelerometerSensor = false;

    public static function jclinit(): void {
        if (self::$jci_NoAccelerometerSensor) {
            return;
        }
        self::$jci_NoAccelerometerSensor = true;
    }

    public function initFields_NoAccelerometerSensor(): this {
        return $this;
    }
    public function jinit_NoAccelerometerSensor_0(): this {
        $this->jinit_AllBinaryOrientationSensor_0();
        $this->initFields_NoAccelerometerSensor();
        return $this;
    }
    public function getOrientation_0(): dynamic {
        return \org\allbinary\logic\math\Orientation::$NONE;
    }
    public function onSensorChange_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoAccelerometerSensor(): void {
    \org\allbinary\input\accelerometer\NoAccelerometerSensor::jclinit();
}

