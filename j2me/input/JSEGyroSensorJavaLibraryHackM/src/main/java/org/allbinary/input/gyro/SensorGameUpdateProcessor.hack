// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class SensorGameUpdateProcessor extends \java\lang\Object_ {
    public dynamic $inputSensor = null;
    public static bool $jci_SensorGameUpdateProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SensorGameUpdateProcessor) {
            return;
        }
        self::$jci_SensorGameUpdateProcessor = true;
    }

    public function initFields_SensorGameUpdateProcessor(): this {
        return $this;
    }

    public function jinit_SensorGameUpdateProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SensorGameUpdateProcessor();
        return $this;
    }
    public function setInputSensor_1(dynamic $inputSensor): void {
        $this->inputSensor = $inputSensor;
    }
    public function getInputSensor_0(): dynamic {
        return $this->inputSensor;
    }
    public function process_1(dynamic $anyType): void {
    }
    public function sendNotifications_1(dynamic $anyType): void {
    }
    public function isAnySensor_0(): bool {
        if ((\JR::same($this->inputSensor, \org\allbinary\input\NoAllBinarySensor::getInstance_0()))) {
            return false;
        } else {
            return true;
        }
    }
    public function setNoSensors_0(): void {
        \org\allbinary\input\gyro\GyroSensorFactory::getInstance_0()->setCompleteMotionGestureInputEventListener_1(\org\allbinary\game\input\motion\action\NoCompleteMotionGestureInputEventListener::getInstance_0());
        \org\allbinary\input\accelerometer\AccelerometerSensorFactory::getInstance_0()->setCompleteMotionGestureInputEventListener_1(\org\allbinary\game\input\motion\action\NoCompleteMotionGestureInputEventListener::getInstance_0());
        $this->setInputSensor_1(\org\allbinary\input\NoAllBinarySensor::getInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SensorGameUpdateProcessor(): void {
    \org\allbinary\input\gyro\SensorGameUpdateProcessor::jclinit();
}

