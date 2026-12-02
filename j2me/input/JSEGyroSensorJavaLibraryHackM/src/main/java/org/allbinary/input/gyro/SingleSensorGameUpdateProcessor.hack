// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class SingleSensorGameUpdateProcessor extends \org\allbinary\input\gyro\SensorGameUpdateProcessor {
    public dynamic $accelerometerSensorUpdateProcessor = null;
    public dynamic $gyroSensorUpdateProcessor = null;
    public static bool $jci_SingleSensorGameUpdateProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SingleSensorGameUpdateProcessor) {
            return;
        }
        self::$jci_SingleSensorGameUpdateProcessor = true;
    }

    public function initFields_SingleSensorGameUpdateProcessor(): this {
        $this->accelerometerSensorUpdateProcessor = (new \org\allbinary\input\gyro\AccelerometerSensorUpdateProcessor())->jinit_AccelerometerSensorUpdateProcessor_0();
        $this->gyroSensorUpdateProcessor = (new \org\allbinary\input\gyro\GyroSensorUpdateProcessor())->jinit_GyroSensorUpdateProcessor_0();
        return $this;
    }

    public function jinit_SingleSensorGameUpdateProcessor_0(): this {
        $this->jinit_SensorGameUpdateProcessor_0();
        $this->initFields_SingleSensorGameUpdateProcessor();
        return $this;
    }
    public function process_1(dynamic $anyType): void {
        $this->setNoSensors_0();
    }
    public function sendNotifications_1(dynamic $anyType): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SingleSensorGameUpdateProcessor(): void {
    \org\allbinary\input\gyro\SingleSensorGameUpdateProcessor::jclinit();
}

