// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class NoGyroSensor extends \org\allbinary\input\gyro\AllBinaryOrientationSensor implements \org\allbinary\input\AllBinarySensorListener {
    public static bool $jci_NoGyroSensor = false;

    public static function jclinit(): void {
        if (self::$jci_NoGyroSensor) {
            return;
        }
        self::$jci_NoGyroSensor = true;
    }

    public function initFields_NoGyroSensor(): this {
        return $this;
    }
    public function jinit_NoGyroSensor_0(): this {
        $this->jinit_AllBinaryOrientationSensor_0();
        $this->initFields_NoGyroSensor();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        return $this;
    }
    public function getOrientation_0(): dynamic {
        return \org\allbinary\logic\math\Orientation::$NONE;
    }
    public function onSensorChange_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoGyroSensor(): void {
    \org\allbinary\input\gyro\NoGyroSensor::jclinit();
}

