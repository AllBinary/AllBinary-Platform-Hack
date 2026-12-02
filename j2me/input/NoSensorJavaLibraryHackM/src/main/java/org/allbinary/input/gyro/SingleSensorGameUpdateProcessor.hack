// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class SingleSensorGameUpdateProcessor extends \org\allbinary\input\gyro\SensorGameUpdateProcessor {
    public static bool $jci_SingleSensorGameUpdateProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SingleSensorGameUpdateProcessor) {
            return;
        }
        self::$jci_SingleSensorGameUpdateProcessor = true;
    }

    public function initFields_SingleSensorGameUpdateProcessor(): this {
        return $this;
    }

    public function jinit_SingleSensorGameUpdateProcessor_0(): this {
        $this->jinit_SensorGameUpdateProcessor_0();
        $this->initFields_SingleSensorGameUpdateProcessor();
        return $this;
    }
    public function process_1(dynamic $anyType): void {
    }
    public function sendNotifications_1(dynamic $anyType): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SingleSensorGameUpdateProcessor(): void {
    \org\allbinary\input\gyro\SingleSensorGameUpdateProcessor::jclinit();
}

