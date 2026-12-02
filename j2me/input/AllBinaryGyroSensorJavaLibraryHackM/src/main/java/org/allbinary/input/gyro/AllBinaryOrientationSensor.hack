// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class AllBinaryOrientationSensor extends \org\allbinary\input\AllBinarySensor {
    public dynamic $sensorDataFloatArray = null;
    public dynamic $listener = null;
    public static bool $jci_AllBinaryOrientationSensor = false;
    public static dynamic $NULL_ALLBINARY_ORIENTATION_SENSOR = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryOrientationSensor) {
            return;
        }
        self::$jci_AllBinaryOrientationSensor = true;
        self::$NULL_ALLBINARY_ORIENTATION_SENSOR = (new \org\allbinary\input\gyro\AllBinaryOrientationSensor())->jinit_AllBinaryOrientationSensor_0();
    }

    public function initFields_AllBinaryOrientationSensor(): this {
        $this->sensorDataFloatArray = \org\allbinary\logic\math\PrimitiveFloatUtil::getArrayInstance_0();
        $this->listener = \org\allbinary\game\input\motion\action\NoCompleteMotionGestureInputEventListener::getInstance_0();
        return $this;
    }
    public function setCompleteMotionGestureInputEventListener_1(dynamic $completeMotionGestureInputEventListenerInterface): void {
        $this->listener = $completeMotionGestureInputEventListenerInterface;
    }
    public function jinit_AllBinaryOrientationSensor_0(): this {
        $this->jinit_AllBinarySensor_0();
        $this->initFields_AllBinaryOrientationSensor();
        return $this;
    }
    public function getOrientation_0(): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryOrientationSensor(): void {
    \org\allbinary\input\gyro\AllBinaryOrientationSensor::jclinit();
}

