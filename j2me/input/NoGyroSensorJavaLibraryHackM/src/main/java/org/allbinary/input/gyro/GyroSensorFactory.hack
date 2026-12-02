// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class GyroSensorFactory extends \java\lang\Object_ {
    public static bool $jci_GyroSensorFactory = false;
    public static dynamic $allBinaryGyroSensor = null;

    public static function jclinit(): void {
        if (self::$jci_GyroSensorFactory) {
            return;
        }
        self::$jci_GyroSensorFactory = true;
        self::$allBinaryGyroSensor = \org\allbinary\input\gyro\AllBinaryOrientationSensor::$NULL_ALLBINARY_ORIENTATION_SENSOR;
    }

    public function initFields_GyroSensorFactory(): this {
        return $this;
    }

    public function jinit_GyroSensorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GyroSensorFactory();
        return $this;
    }
    public static function init_0(): void {
        self::$allBinaryGyroSensor = (new \org\allbinary\input\gyro\NoGyroSensor())->jinit_NoGyroSensor_0();
    }
    public static function getInstance_0(): dynamic {
        return self::$allBinaryGyroSensor;
    }
}

<<__DynamicallyCallable>>
function jclinit_GyroSensorFactory(): void {
    \org\allbinary\input\gyro\GyroSensorFactory::jclinit();
}

